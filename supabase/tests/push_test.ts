// Tests the `push` function with a fake Firebase and a fake database.
// Run: node supabase/tests/push_test.ts (Node 22+).
import { generateKeyPairSync, createVerify } from "node:crypto";
import assert from "node:assert/strict";
import { Pusher, devotionText, sosNewText } from "../functions/push/index.ts";

const { privateKey, publicKey } = generateKeyPairSync("rsa", { modulusLength: 2048 });
const pem = privateKey.export({ type: "pkcs8", format: "pem" }).toString().replace(/\n/g, "\\n"); // as pasted in JSON

const C1 = "11111111-1111-1111-1111-111111111111", MEMBER = "aaaaaaaa-0000-0000-0000-000000000000", PASTOR = "bbbbbbbb-0000-0000-0000-000000000000";
let outbox = [
  { id: 1, kind: "message_to_member", ref_id: "m1", payload: { conversation_id: C1, sender_id: PASTOR } },
  { id: 2, kind: "sos_new", ref_id: "r1", payload: { category: "health", user_id: MEMBER } },
  { id: 3, kind: "devotion", ref_id: "d1", payload: { slot: "morning", user_ids: [MEMBER, "y", "z"] } },
  { id: 4, kind: "announcement", ref_id: "a1", payload: {} },
  { id: 5, kind: "sos_note", ref_id: "r1", payload: { user_id: MEMBER } },
];
const calls: { url: string; body?: any; method: string }[] = [];
const done: any[] = [];
let tokenCalls = 0;
const fake: typeof fetch = async (input: any, init: any = {}) => {
  const url = String(input); const method = init.method ?? "GET";
  const body = init.body && typeof init.body === "string" && init.body.startsWith("{") ? JSON.parse(init.body) : init.body;
  calls.push({ url, body, method });
  const json = (v: any, status = 200) => new Response(JSON.stringify(v), { status });
  if (url === "https://oauth2.googleapis.com/token") {
    tokenCalls++;
    const jwt = new URLSearchParams(init.body).get("assertion")!;
    const [h, p, s] = jwt.split(".");
    const v = createVerify("RSA-SHA256"); v.update(`${h}.${p}`);
    assert.ok(v.verify(publicKey, Buffer.from(s, "base64url")), "JWT signature valid");
    const claims = JSON.parse(Buffer.from(p, "base64url").toString());
    assert.equal(claims.iss, "push@proj.iam.gserviceaccount.com");
    return json({ access_token: "ya29.x", expires_in: 3600 });
  }
  if (url.includes("/rpc/push_claim")) { const b = outbox; outbox = []; return json(b); }
  if (url.includes("/rpc/push_done")) { done.push(body); return new Response(null, { status: 204 }); }
  if (url.includes("/rest/v1/conversations?")) return json([{ id: C1, user_id: MEMBER }]);
  if (url.includes("/rest/v1/devotions?")) return json([{ id: "d1", slot: "morning", is_published: true, devotion_translations: [{ lang: "fr", verse_reference: "Jean 3:16" }, { lang: "en", verse_reference: "John 3:16" }] }]);
  if (url.includes("/rest/v1/help_requests?")) return json([{ user_id: MEMBER }]);
  if (url.includes("/rest/v1/announcements?")) return json([{ title: "Culte", body: "Dimanche 9h", lang: null, is_published: true }]);
  if (url.includes("/rest/v1/push_devices?") && method === "DELETE") return new Response(null, { status: 204 });
  if (url.includes("/rest/v1/push_devices?")) {
    if (url.includes("notify_messages")) return json([{ token: "tok-member", lang: "en", user_id: MEMBER }]);
    if (url.includes("notify_sos") && url.includes(`user_id=in.(${MEMBER})`)) return json([{ token: "tok-asker", lang: "en", user_id: MEMBER }]);
    if (url.includes("notify_sos")) return json([{ token: "tok-pastor", lang: "fr", user_id: PASTOR }, { token: "tok-pastor", lang: "fr", user_id: PASTOR }]);
    if (url.includes("notify_devotions")) return json([{ token: "tok-member", lang: "en", user_id: MEMBER }, { token: "tok-yo", lang: "yo", user_id: "y" }, { token: "tok-dead", lang: "fr", user_id: "z" }]);
    if (url.includes("notify_announcements")) return json([]);
  }
  if (url.includes("fcm.googleapis.com")) {
    if (body.message.token === "tok-dead") return json({ error: { status: "NOT_FOUND", details: [{ errorCode: "UNREGISTERED" }] } }, 404);
    return json({ name: "projects/proj/messages/1" });
  }
  throw new Error("unexpected " + method + " " + url);
};

const p = new Pusher({ supabaseUrl: "https://ref.supabase.co", serviceKey: "svc", adminUrl: "https://admin.impact365jours.com",
  account: { project_id: "proj", client_email: "push@proj.iam.gserviceaccount.com", private_key: pem }, fetch: fake });
const report = await p.flush(5000);
console.log(report);
assert.deepEqual(report, { items: 5, sent: 5, removed: 1, failed: 0 });
assert.equal(tokenCalls, 1, "access token cached");
const fcm = calls.filter((c) => c.url.includes("fcm.googleapis.com")).map((c) => c.body.message);
const byToken = (t: string) => fcm.filter((m) => m.token === t);
// member reply: English text, opens chat
assert.equal(byToken("tok-member")[0].notification.title, "New message");
assert.deepEqual(byToken("tok-member")[0].data, { route: `/inbox/${C1}` });
// SOS to pastor once (duplicate token removed), French, opens admin website
assert.equal(byToken("tok-pastor").length, 1);
assert.equal(byToken("tok-pastor")[0].notification.body, "Catégorie : Santé. Ouvre l'espace admin pour répondre.");
assert.deepEqual(byToken("tok-pastor")[0].data, { url: "https://admin.impact365jours.com/sos" });
// devotion: per-language reference, yo falls back to French reference
assert.ok(calls.some((c) => c.url.includes("notify_devotions") && c.url.includes(`user_id=in.(${MEMBER},y,z)`)),
  "devotion alert only for the members on that day");
assert.equal(byToken("tok-member")[1].notification.body, "John 3:16 · Your devotion is ready.");
assert.match(byToken("tok-yo")[0].notification.body, /^Jean 3:16 · /);
assert.deepEqual(byToken("tok-yo")[0].data, { route: "/devotion/d1" });
assert.equal(fcm[0].android.notification.icon, "ic_notification");
// a leader's SOS answer alerts the member who asked, opens "Mes demandes"
assert.equal(byToken("tok-asker")[0].notification.title, "A leader answered you");
assert.deepEqual(byToken("tok-asker")[0].data, { route: "/sos/mine" });
// dead token deleted
const del = calls.find((c) => c.method === "DELETE")!;
assert.ok(decodeURIComponent(del.url).includes('token=in.("tok-dead")'));
// staff query asks for role filter and excludes the requester
const sosQ = decodeURIComponent(calls.find((c) => c.url.includes("notify_sos"))!.url);
assert.ok(sosQ.includes("profiles!inner(role,notify_sos)") && sosQ.includes("profiles.role=in.(leader,pastor,admin)") && sosQ.includes(`user_id=neq.${MEMBER}`), sosQ);
const msgQ = decodeURIComponent(calls.find((c) => c.url.includes("notify_messages"))!.url);
assert.ok(msgQ.includes(`user_id=in.(${MEMBER})`) && msgQ.includes(`user_id=neq.${PASTOR}`), msgQ);
assert.deepEqual(done.map((d) => d.p_error), [null, null, null, null, null]);

// Firebase down: line marked failed so it is retried
outbox = [{ id: 9, kind: "sos_new", ref_id: "r", payload: { category: "x" } }];
const down: typeof fetch = async (u: any, i: any) => String(u).includes("fcm.googleapis") ? new Response("oops", { status: 503 }) : fake(u, i);
const r2 = await new Pusher({ supabaseUrl: "https://ref.supabase.co", serviceKey: "svc", adminUrl: "x", account: { project_id: "proj", client_email: "push@proj.iam.gserviceaccount.com", private_key: pem }, fetch: down }).flush(5000);
assert.equal(r2.failed, 1); assert.equal(done.at(-1).p_error, "1 failed");
assert.equal(sosNewText("en", "unknown").body, "Category: Other. Open the admin website to respond.");
assert.equal(devotionText("fr", "night", null).title, "5 minutes avec Dieu · Soir");
// Removing dead phones fails: the alert was sent, so it must not be retried.
outbox = [{ id: 10, kind: "devotion", ref_id: "d1", payload: { slot: "morning" } }];
const deleteFails: typeof fetch = async (u: any, i: any = {}) =>
  i.method === "DELETE" ? new Response("db down", { status: 500 }) : fake(u, i);
const r3 = await new Pusher({ supabaseUrl: "https://ref.supabase.co", serviceKey: "svc", adminUrl: "x", account: { project_id: "proj", client_email: "push@proj.iam.gserviceaccount.com", private_key: pem }, fetch: deleteFails }).flush(5000);
assert.equal(r3.failed, 0);
assert.equal(done.at(-1).p_error, null, "a sent alert is not marked for retry");
console.log("all push function tests passed");
