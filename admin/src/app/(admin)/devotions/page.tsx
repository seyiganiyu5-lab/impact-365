"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import {
  BookOpen,
  Plus,
} from "lucide-react";
import { supabase } from "@/lib/supabase/client";
import { CONTENT_LANGS, SLOTS, useI18n, type Slot } from "@/lib/i18n";
import { Chip, Empty, Loading, PageHeader } from "@/components/ui";
import { yearOneCoverage } from "@/lib/devotions";

type Row = {
  id: string;
  day_number: number;
  slot: Slot;
  is_published: boolean;
  devotion_translations: { lang: string; verse_reference: string }[];
};


export default function DevotionsPage() {
  const { t } = useI18n();
  const [from, setFrom] = useState(1);
  const [to, setTo] = useState(30);
  const [rows, setRows] = useState<Row[] | null>(null);
  const [coverage, setCoverage] = useState<Record<Slot, number> | null>(null);

  useEffect(() => {
    yearOneCoverage().then(setCoverage);
  }, []);

  useEffect(() => {
    supabase()
      .from("devotions")
      .select("id, day_number, slot, is_published, devotion_translations(lang, verse_reference)")
      .gte("day_number", from)
      .lte("day_number", to)
      .then(({ data }) => setRows((data as Row[]) ?? []));
  }, [from, to]);

  // Every day of the range, so empty days show where content is missing.
  const byDay = new Map<number, Partial<Record<Slot, Row>>>();
  for (const r of rows ?? []) {
    byDay.set(r.day_number, { ...(byDay.get(r.day_number) ?? {}), [r.slot]: r });
  }
  const days = to >= from ? Array.from({ length: Math.min(to - from + 1, 100) }, (_, i) => from + i) : [];

  return (
    <>
      <PageHeader
        title={t.devotions.title}
        subtitle={t.devotions.subtitle}
        action={
          <Link href="/devotions/new" className="btn-primary">
            <Plus className="h-4 w-4" /> {t.devotions.newDevotion}
          </Link>
        }
      />
      <div className="mb-4 flex flex-wrap gap-x-6 gap-y-1 text-sm text-muted">
        {SLOTS.map((slot) => (
          <span key={slot}>
            <span className="font-semibold text-ink">{t.slots[slot]}</span>{" "}
            {coverage ? t.devotions.coverage.replace("{n}", String(coverage[slot])) : "…"}
          </span>
        ))}
      </div>
      <div className="mb-5 flex flex-wrap items-center gap-2 rounded-2xl border border-line bg-white p-2 text-sm">
        <span className="px-2 font-semibold text-muted">{t.devotions.day} {t.devotions.from.toLowerCase()}</span>
        <input
          type="number"
          min={1}
          max={1464}
          className="input w-24 py-1.5"
          value={from || ""}
          onChange={(e) => setFrom(Number(e.target.value))}
        />
        <span className="px-1 font-semibold text-muted">{t.devotions.to}</span>
        <input
          type="number"
          min={1}
          max={1464}
          className="input w-24 py-1.5"
          value={to || ""}
          onChange={(e) => setTo(Number(e.target.value))}
        />
      </div>

      {rows === null ? (
        <Loading />
      ) : days.length === 0 ? (
        <Empty icon={BookOpen} />
      ) : (
        <div className="space-y-4">
          {days.map((day) => (
            <section key={day} className="card p-5">
              <div className="mb-3 flex items-center gap-2">
                <h2 className="font-semibold text-ink">
                  {t.devotions.day} {day}
                </h2>
              </div>
              <div className="grid grid-cols-1 gap-3 md:grid-cols-3">
                {SLOTS.map((slot) => {
                  const d = byDay.get(day)?.[slot];
                  if (!d) {
                    return (
                      <Link
                        key={slot}
                        href={`/devotions/new?day=${day}&slot=${slot}`}
                        className="flex min-h-[104px] flex-col items-center justify-center gap-1 rounded-2xl border-2 border-dashed border-line p-4 text-sm text-muted transition hover:border-purple hover:text-purple"
                      >
                        <span className="flex items-center gap-1 font-semibold">
                          <Plus className="h-4 w-4" /> {t.slots[slot]}
                        </span>
                      </Link>
                    );
                  }
                  const ref = d.devotion_translations.find((x) => x.lang === "fr")?.verse_reference
                    ?? d.devotion_translations[0]?.verse_reference;
                  return (
                    <Link
                      key={slot}
                      href={`/devotions/${d.id}`}
                      className="flex min-h-[104px] flex-col gap-1.5 rounded-2xl bg-cream p-4 transition hover:bg-lavender"
                    >
                      <div className="flex items-center justify-between gap-2">
                        <span className="text-xs font-semibold text-[#9a7a17]">
                          {t.slots[slot]}
                        </span>
                        <Chip tone={d.is_published ? "green" : "muted"}>
                          {d.is_published ? t.common.published : t.common.draft}
                        </Chip>
                      </div>
                      <div className="font-semibold text-ink">{ref ?? "—"}</div>
                      <div className="mt-auto flex gap-1.5">
                        {CONTENT_LANGS.map((l) => {
                          const has = d.devotion_translations.some((x) => x.lang === l);
                          return (
                            <span
                              key={l}
                              title={t.langs[l]}
                              className={`rounded-md px-1.5 py-0.5 text-xs font-medium ${
                                has ? "bg-purple text-white" : "bg-white text-muted/60 ring-1 ring-line"
                              }`}
                            >
                              {l.toUpperCase()}
                            </span>
                          );
                        })}
                      </div>
                    </Link>
                  );
                })}
              </div>
            </section>
          ))}
        </div>
      )}
    </>
  );
}
