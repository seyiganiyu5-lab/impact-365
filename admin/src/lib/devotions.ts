import { supabase } from "@/lib/supabase/client";
import { SLOTS, type Slot } from "@/lib/i18n";

/** How many published devotions each moment has for Year 1 (days 1-366). */
export async function yearOneCoverage(): Promise<Record<Slot, number>> {
  const counts = await Promise.all(
    SLOTS.map((slot) =>
      supabase()
        .from("devotions")
        .select("id", { count: "exact", head: true })
        .eq("slot", slot)
        .eq("is_published", true)
        .gte("day_number", 1)
        .lte("day_number", 366)
        .then(({ count }) => count ?? 0),
    ),
  );
  return Object.fromEntries(SLOTS.map((s, i) => [s, counts[i]])) as Record<Slot, number>;
}
