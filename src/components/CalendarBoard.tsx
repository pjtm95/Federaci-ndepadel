"use client";

import { useMemo, useState } from "react";
import { MatchCard } from "./MatchCard";
import { dayLabel } from "@/lib/format";
import type { CategoryRow, CourtRow, MatchRow, PairRow } from "@/lib/types";

export function CalendarBoard({
  startDate,
  matches,
  pairs,
  courts,
  categories,
  federatedNames,
}: {
  startDate: string;
  matches: MatchRow[];
  pairs: PairRow[];
  courts: CourtRow[];
  categories: CategoryRow[];
  federatedNames: string[];
}) {
  const days = [...new Set(matches.map((m) => m.day_number))].sort((a, b) => a - b);
  const [day, setDay] = useState(days[0] ?? 1);
  const [court, setCourt] = useState<number | "all">("all");
  const [category, setCategory] = useState<number | "all">("all");
  const [q, setQ] = useState("");
  const federated = useMemo(() => new Set(federatedNames), [federatedNames]);
  const filtered = matches.filter((match) => {
    if (match.day_number !== day) return false;
    if (court !== "all" && match.court_id !== court) return false;
    if (category !== "all" && match.category_id !== category) return false;
    if (!q.trim()) return true;
    const text = q.toLowerCase();
    const p1 = pairs.find((p) => p.id === match.pair1_id);
    const p2 = pairs.find((p) => p.id === match.pair2_id);
    const hay = `${p1?.player1_name} ${p1?.player2_name} ${p2?.player1_name} ${p2?.player2_name}`.toLowerCase();
    return hay.includes(text);
  });
  return (
    <div className="grid">
      <div className="row">
        {days.map((d) => (
          <button key={d} className={`tab ${day === d ? "active" : ""}`} onClick={() => setDay(d)}>
            Día {d} · {dayLabel(startDate, d)}
          </button>
        ))}
      </div>
      <div className="row">
        <button className={`chip ${court === "all" ? "active" : ""}`} onClick={() => setCourt("all")}>Todas las canchas</button>
        {courts.map((c) => (
          <button key={c.id} className={`chip ${court === c.id ? "active" : ""}`} onClick={() => setCourt(c.id)}>
            {c.name}
          </button>
        ))}
      </div>
      <div className="row">
        <button className={`chip ${category === "all" ? "active" : ""}`} onClick={() => setCategory("all")}>Todas</button>
        {categories.map((c) => (
          <button key={c.id} className={`chip ${category === c.id ? "active" : ""}`} onClick={() => setCategory(c.id)}>
            {c.name}
          </button>
        ))}
      </div>
      <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="Buscar jugador o pareja" />
      {filtered.length === 0 ? <p className="muted">No hay partidos con esos filtros.</p> : null}
      {filtered.map((match) => (
        <MatchCard key={match.id} match={match} pairs={pairs} courts={courts} federated={federated} />
      ))}
    </div>
  );
}
