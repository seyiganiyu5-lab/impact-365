// Supabase Edge Function `push`.
// The database knocks on it whenever an alert is waiting (see the migration
// 20261126000000_push_notifications.sql). A knock carries nothing: the
// function only sends what is already waiting in the outbox, so anyone
// knocking can at worst make it send waiting alerts a little sooner.
//
// Secrets (Supabase → Edge Functions → Secrets):
//   FCM_SERVICE_ACCOUNT  the whole JSON file of the Firebase service account
//   ADMIN_URL            optional, default https://admin.impact365jours.com
// SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are provided by Supabase.


// ================================================================ texts
// Alert texts in the three app languages.
// Private content (message text, SOS details) is never put in an alert:
// it would show on the lock screen.

export type Lang = "fr" | "en" | "yo";
export type Slot = "morning" | "afternoon" | "night";

type Text = { title: string; body: string };

const SLOT: Record<Lang, Record<Slot, string>> = {
  fr: { morning: "Matin", afternoon: "Après-midi", night: "Soir" },
  en: { morning: "Morning", afternoon: "Afternoon", night: "Night" },
  yo: { morning: "Òwúrọ̀", afternoon: "Ọ̀sán", night: "Alẹ́" },
};

const CATEGORY: Record<Lang, Record<string, string>> = {
  fr: {
    prayer: "Prière", financial: "Financier", health: "Santé",
    emotional: "Émotionnel", studies_work: "Études / Travail", other: "Autre",
  },
  en: {
    prayer: "Prayer", financial: "Financial", health: "Health",
    emotional: "Emotional", studies_work: "Studies / Work", other: "Other",
  },
  yo: {
    prayer: "Àdúrà", financial: "Owó", health: "Ìlera",
    emotional: "Ìmọ̀lára", studies_work: "Ẹ̀kọ́ / Iṣẹ́", other: "Òmíràn",
  },
};

export function lang(value: unknown): Lang {
  return value === "en" || value === "yo" ? value : "fr";
}

export function devotionText(l: Lang, slot: Slot, verseReference?: string | null): Text {
  const title = {
    fr: `5 minutes avec Dieu · ${SLOT.fr[slot]}`,
    en: `5 minutes with God · ${SLOT.en[slot]}`,
    yo: `Ìṣẹ́jú 5 pẹ̀lú Ọlọ́run · ${SLOT.yo[slot]}`,
  }[l];
  const ready = {
    fr: "Ta méditation est prête.",
    en: "Your devotion is ready.",
    yo: "Ìfọkànsìn rẹ ti ṣetán.",
  }[l];
  return { title, body: verseReference ? `${verseReference} · ${ready}` : ready };
}

export function messageToMemberText(l: Lang): Text {
  return {
    fr: { title: "Nouveau message", body: "Un responsable t'a répondu. Touche pour lire." },
    en: { title: "New message", body: "A leader has replied to you. Tap to read." },
    yo: { title: "Ìfiránṣẹ́ tuntun", body: "Olùdarí kan ti fèsì sí ọ. Tẹ̀ láti kà á." },
  }[l];
}

export function messageToStaffText(l: Lang): Text {
  return {
    fr: { title: "Nouveau message", body: "Un membre t'a écrit dans Messages." },
    en: { title: "New message", body: "A member has written to you in Messages." },
    yo: { title: "Ìfiránṣẹ́ tuntun", body: "Ọmọ ìjọ kan ti kọ̀wé sí ọ nínú Ìfiránṣẹ́." },
  }[l];
}

export function sosNewText(l: Lang, category: string): Text {
  const c = CATEGORY[l][category] ?? CATEGORY[l].other;
  return {
    fr: { title: "Nouvelle demande Holy SOS", body: `Catégorie : ${c}. Ouvre l'espace admin pour répondre.` },
    en: { title: "New Holy SOS request", body: `Category: ${c}. Open the admin website to respond.` },
    yo: { title: "Ìbéèrè Holy SOS tuntun", body: `Ẹ̀ka: ${c}. Ṣí ojú-ìwé alákòóso láti fèsì.` },
  }[l];
}

export function sosOfferText(l: Lang): Text {
  return {
    fr: { title: "Quelqu'un veut t'aider", body: "Une personne a répondu à ta demande Holy SOS." },
    en: { title: "Someone wants to help you", body: "Someone has answered your Holy SOS request." },
    yo: { title: "Ẹnìkan fẹ́ ràn ọ́ lọ́wọ́", body: "Ẹnìkan ti dáhùn ìbéèrè Holy SOS rẹ." },
  }[l];
}

export function sosNoteText(l: Lang): Text {
  return {
    fr: { title: "Un responsable t'a répondu", body: "Ouvre ta demande Holy SOS pour lire sa réponse." },
    en: { title: "A leader answered you", body: "Open your Holy SOS request to read the answer." },
    yo: { title: "Olùdarí kan ti dá ọ lóhùn", body: "Ṣí ìbéèrè Holy SOS rẹ láti ka ìdáhùn náà." },
  }[l];
}

/** Announcements are written by the church, in one language or for all. */
export function announcementText(title: string, body: string): Text {
  const cut = (s: string, n: number) => (s.length > n ? s.slice(0, n - 1).trimEnd() + "…" : s);
  return { title: cut(title, 80), body: cut(body, 180) };
}

// ================================================================ sending
// Sends the alerts waiting in public.push_outbox through Firebase Cloud
// Messaging (HTTP v1). No outside libraries: plain fetch + Web Crypto, so it
// runs the same in Supabase Edge Functions (Deno) and in the Node tests.

export type ServiceAccount = {
  project_id: string;
  client_email: string;
  private_key: string;
};

export type Config = {
  supabaseUrl: string;
  serviceKey: string; // service role key (stays on the server)
  account: ServiceAccount;
  adminUrl: string; // e.g. https://admin.impact365jours.com
  fetch?: typeof fetch;
  now?: () => number;
};

type Outbox = {
  id: number;
  kind: string;
  ref_id: string | null;
  payload: Record<string, unknown>;
};

type Device = { token: string; lang: string; user_id: string };
type Alert = { title: string; body: string };
type Link = { route: string } | { url: string };

export type Report = { items: number; sent: number; removed: number; failed: number };

const STAFF = "leader,pastor,admin";

export class Pusher {
  private f: typeof fetch;
  private now: () => number;
  private token?: { value: string; until: number };
  private cfg: Config;

  constructor(cfg: Config) {
    this.cfg = cfg;
    this.f = cfg.fetch ?? fetch;
    this.now = cfg.now ?? Date.now;
  }

  // ---------------------------------------------------------------- database

  private async rest(path: string, init: RequestInit = {}): Promise<unknown> {
    const res = await this.f(`${this.cfg.supabaseUrl}/rest/v1/${path}`, {
      ...init,
      headers: {
        apikey: this.cfg.serviceKey,
        Authorization: `Bearer ${this.cfg.serviceKey}`,
        "Content-Type": "application/json",
        ...(init.headers ?? {}),
      },
    });
    if (!res.ok) throw new Error(`database ${res.status}: ${await res.text()}`);
    const text = await res.text();
    return text ? JSON.parse(text) : null;
  }

  private rpc(name: string, args: Record<string, unknown>) {
    return this.rest(`rpc/${name}`, { method: "POST", body: JSON.stringify(args) });
  }

  private async one<T>(path: string): Promise<T | null> {
    const rows = (await this.rest(path)) as T[];
    return rows[0] ?? null;
  }

  /** Phones to alert, keeping only members who said yes to `pref`. */
  async devices(opts: {
    pref: string;
    userIds?: string[];
    staff?: boolean;
    exclude?: unknown;
    lang?: string | null;
  }): Promise<Device[]> {
    if (opts.userIds && opts.userIds.length === 0) return [];
    let q = `push_devices?select=token,lang,user_id,profiles!inner(${opts.pref})` +
      `&profiles.${opts.pref}=eq.true`;
    if (opts.userIds) q += `&user_id=in.(${opts.userIds.join(",")})`;
    if (opts.staff) q = q.replace(`profiles!inner(${opts.pref})`, `profiles!inner(role,${opts.pref})`) +
      `&profiles.role=in.(${STAFF})`;
    if (typeof opts.exclude === "string") q += `&user_id=neq.${opts.exclude}`;
    if (opts.lang) q += `&lang=eq.${opts.lang}`;
    q += "&order=token";
    const out: Device[] = [];
    for (let offset = 0; ; offset += 1000) {
      const page = (await this.rest(`${q}&limit=1000&offset=${offset}`)) as Device[];
      out.push(...page);
      if (page.length < 1000) return out;
    }
  }

  // ---------------------------------------------------------------- what to send

  /** Who gets which alert for one outbox line. */
  async plan(item: Outbox): Promise<{ devices: Device[]; alert: (l: Lang) => Alert; link: Link }> {
    const p = item.payload ?? {};
    const none = { devices: [], alert: () => ({ title: "", body: "" }), link: { route: "/home" } };
    switch (item.kind) {
      case "message_to_member": {
        const c = await this.one<{ id: string; user_id: string }>(
          `conversations?id=eq.${item.payload.conversation_id}&select=id,user_id`,
        );
        if (!c) return none;
        return {
          devices: await this.devices({ pref: "notify_messages", userIds: [c.user_id], exclude: p.sender_id }),
          alert: messageToMemberText,
          link: { route: `/inbox/${c.id}` },
        };
      }
      case "message_to_staff": {
        const c = await this.one<{ assigned_to: string | null }>(
          `conversations?id=eq.${item.payload.conversation_id}&select=assigned_to`,
        );
        if (!c) return none;
        return {
          devices: await this.devices({
            pref: "notify_messages",
            staff: true,
            userIds: c.assigned_to ? [c.assigned_to] : undefined,
            exclude: p.sender_id,
          }),
          alert: messageToStaffText,
          link: { url: `${this.cfg.adminUrl}/concerns` },
        };
      }
      case "sos_new":
        return {
          devices: await this.devices({ pref: "notify_sos", staff: true, exclude: p.user_id }),
          alert: (l) => sosNewText(l, String(p.category ?? "other")),
          link: { url: `${this.cfg.adminUrl}/sos` },
        };
      case "sos_offer": {
        const r = await this.one<{ user_id: string }>(`help_requests?id=eq.${item.ref_id}&select=user_id`);
        if (!r) return none;
        return {
          devices: await this.devices({ pref: "notify_sos", userIds: [r.user_id], exclude: p.helper_id }),
          alert: sosOfferText,
          link: { route: "/sos/mine" },
        };
      }
      case "sos_note": {
        const r = await this.one<{ user_id: string }>(`help_requests?id=eq.${item.ref_id}&select=user_id`);
        if (!r) return none;
        return {
          devices: await this.devices({ pref: "notify_sos", userIds: [r.user_id] }),
          alert: sosNoteText,
          link: { route: "/sos/mine" },
        };
      }
      case "announcement": {
        const a = await this.one<{ title: string; body: string; lang: string | null; is_published: boolean }>(
          `announcements?id=eq.${item.ref_id}&select=title,body,lang,is_published`,
        );
        if (!a || !a.is_published) return none;
        return {
          devices: await this.devices({ pref: "notify_announcements", lang: a.lang }),
          alert: () => announcementText(a.title, a.body),
          link: { route: "/inbox?tab=1" },
        };
      }
      case "devotion": {
        const d = await this.one<{
          id: string;
          slot: Slot;
          is_published: boolean;
          devotion_translations: { lang: string; verse_reference: string }[];
        }>(`devotions?id=eq.${item.ref_id}&select=id,slot,is_published,devotion_translations(lang,verse_reference)`);
        if (!d || !d.is_published) return none;
        const ref = (l: Lang) =>
          d.devotion_translations.find((t) => t.lang === l)?.verse_reference ??
            d.devotion_translations.find((t) => t.lang === "fr")?.verse_reference ??
            d.devotion_translations[0]?.verse_reference;
        return {
          // Each member is on their own day: only those listed get this devotion.
          devices: await this.devices({
            pref: "notify_devotions",
            userIds: Array.isArray(p.user_ids) ? (p.user_ids as string[]) : undefined,
          }),
          alert: (l) => devotionText(l, d.slot, ref(l)),
          link: { route: `/devotion/${d.id}` },
        };
      }
      default:
        return none;
    }
  }

  // ---------------------------------------------------------------- Firebase

  private async accessToken(force = false): Promise<string> {
    if (!force && this.token && this.token.until > this.now()) return this.token.value;
    const iat = Math.floor(this.now() / 1000);
    const jwt = await signJwt(
      {
        iss: this.cfg.account.client_email,
        scope: "https://www.googleapis.com/auth/firebase.messaging",
        aud: "https://oauth2.googleapis.com/token",
        iat,
        exp: iat + 3600,
      },
      this.cfg.account.private_key,
    );
    const res = await this.f("https://oauth2.googleapis.com/token", {
      method: "POST",
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
      body: new URLSearchParams({
        grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
        assertion: jwt,
      }).toString(),
    });
    if (!res.ok) throw new Error(`Google sign-in for Firebase failed (${res.status}): ${await res.text()}`);
    const json = (await res.json()) as { access_token: string; expires_in: number };
    this.token = { value: json.access_token, until: this.now() + (json.expires_in - 300) * 1000 };
    return json.access_token;
  }

  /** "ok", "dead" (phone uninstalled the app / token expired) or "error". */
  async send(token: string, alert: Alert, link: Link, retried = false): Promise<"ok" | "dead" | "error"> {
    const data: Record<string, string> = "route" in link ? { route: link.route } : { url: link.url };
    const res = await this.f(
      `https://fcm.googleapis.com/v1/projects/${this.cfg.account.project_id}/messages:send`,
      {
        method: "POST",
        headers: {
          Authorization: `Bearer ${await this.accessToken(retried)}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          message: {
            token,
            notification: alert,
            data,
            android: {
              priority: "HIGH",
              notification: {
                channel_id: "impact365",
                icon: "ic_notification",
                color: "#3B1E7B",
                // Sound, vibration and a pop-up even on older phones and
                // on the lock screen.
                default_sound: true,
                default_vibrate_timings: true,
                notification_priority: "PRIORITY_HIGH",
                visibility: "PUBLIC",
              },
            },
            apns: { payload: { aps: { sound: "default" } } },
          },
        }),
      },
    );
    if (res.ok) return "ok";
    const text = await res.text();
    if (res.status === 401 && !retried) return this.send(token, alert, link, true);
    if (res.status === 404 || text.includes("UNREGISTERED")) return "dead";
    if (res.status === 400 && /registration token/i.test(text)) return "dead";
    console.warn(`FCM ${res.status}: ${text.slice(0, 300)}`);
    return "error";
  }

  // ---------------------------------------------------------------- run

  /** Sends everything waiting, up to `budgetMs`. */
  async flush(budgetMs = 50_000): Promise<Report> {
    const start = this.now();
    const report: Report = { items: 0, sent: 0, removed: 0, failed: 0 };
    while (this.now() - start < budgetMs) {
      const batch = (await this.rpc("push_claim", { p_limit: 20 })) as Outbox[];
      if (!batch.length) break;
      for (const item of batch) {
        report.items++;
        try {
          const r = await this.deliver(item);
          report.sent += r.sent;
          report.removed += r.removed;
          // Nothing went through and some failed (Firebase down, wrong key):
          // try this line again later.
          const err = r.sent === 0 && r.failed > 0 ? `${r.failed} failed` : null;
          if (err) report.failed++;
          await this.rpc("push_done", { p_id: item.id, p_error: err });
        } catch (e) {
          report.failed++;
          console.error(`push item ${item.id} (${item.kind}):`, e);
          await this.rpc("push_done", { p_id: item.id, p_error: String(e).slice(0, 500) })
            .catch(() => {});
        }
      }
    }
    return report;
  }

  async deliver(item: Outbox): Promise<{ sent: number; removed: number; failed: number }> {
    const { devices, alert, link } = await this.plan(item);
    const seen = new Set<string>();
    const unique = devices.filter((d) => !seen.has(d.token) && seen.add(d.token));
    let sent = 0, failed = 0;
    const dead: string[] = [];
    await pool(unique, 10, async (d) => {
      const r = await this.send(d.token, alert(lang(d.lang)), link);
      if (r === "ok") sent++;
      else if (r === "dead") dead.push(d.token);
      else failed++;
    });
    // Best effort: the alerts are already sent, so a failure here must not
    // mark the line as failed (it would be retried and sent again).
    for (let i = 0; i < dead.length; i += 50) {
      const list = dead.slice(i, i + 50).map((t) => `"${t.replace(/"/g, "")}"`).join(",");
      await this.rest(`push_devices?token=in.(${encodeURIComponent(list)})`, { method: "DELETE" })
        .catch((e) => console.warn("could not remove dead phones", e));
    }
    return { sent, removed: dead.length, failed };
  }
}

async function pool<T>(items: T[], size: number, work: (item: T) => Promise<void>) {
  let next = 0;
  const runners = Array.from({ length: Math.min(size, items.length) }, async () => {
    while (next < items.length) await work(items[next++]);
  });
  await Promise.all(runners);
}

// ------------------------------------------------------------------ JWT (RS256)

function b64url(bytes: Uint8Array | string): string {
  const s = typeof bytes === "string" ? bytes : String.fromCharCode(...bytes);
  const raw = typeof bytes === "string"
    ? btoa(unescape(encodeURIComponent(s)))
    : btoa(s);
  return raw.replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

export async function signJwt(claims: Record<string, unknown>, pem: string): Promise<string> {
  const body = pem
    .replace(/\\n/g, "\n")
    .replace(/-----(BEGIN|END) PRIVATE KEY-----/g, "")
    .replace(/\s+/g, "");
  const der = Uint8Array.from(atob(body), (c) => c.charCodeAt(0));
  const key = await crypto.subtle.importKey(
    "pkcs8",
    der,
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["sign"],
  );
  const unsigned = `${b64url(JSON.stringify({ alg: "RS256", typ: "JWT" }))}.${b64url(JSON.stringify(claims))}`;
  const sig = new Uint8Array(
    await crypto.subtle.sign("RSASSA-PKCS1-v1_5", key, new TextEncoder().encode(unsigned)),
  );
  return `${unsigned}.${b64url(sig)}`;
}

// ================================================================ handler

// Read through globalThis so the file also loads in Node for the tests.
// deno-lint-ignore no-explicit-any
const g = globalThis as any;

let running: Promise<unknown> | null = null;

function pusher(): Pusher | null {
  const raw = g.Deno.env.get("FCM_SERVICE_ACCOUNT");
  const supabaseUrl = g.Deno.env.get("SUPABASE_URL");
  const serviceKey = g.Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!raw || !supabaseUrl || !serviceKey) return null;
  let account: ServiceAccount;
  try {
    account = JSON.parse(raw);
  } catch {
    console.error("FCM_SERVICE_ACCOUNT is not valid JSON: paste the whole downloaded file.");
    return null;
  }
  return new Pusher({
    supabaseUrl,
    serviceKey,
    account,
    adminUrl: (g.Deno.env.get("ADMIN_URL") ?? "https://admin.impact365jours.com").replace(/\/$/, ""),
  });
}

// Not run when the file is loaded by the tests (Node).
if (g.Deno?.serve) g.Deno.serve((req: Request) => {
  if (req.method !== "POST") return new Response("ok");
  const p = pusher();
  if (!p) return new Response("push is not set up", { status: 503 });

  // One run at a time per instance; a knock during a run is already covered.
  if (!running) {
    running = p.flush()
      .then((r) => console.log("push", JSON.stringify(r)))
      .catch((e) => console.error("push failed", e))
      .finally(() => (running = null));
    g.EdgeRuntime?.waitUntil?.(running);
  }
  return new Response("accepted", { status: 202 });
});
