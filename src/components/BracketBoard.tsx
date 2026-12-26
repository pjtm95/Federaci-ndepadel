"use client";

import { useState } from "react";
import { pairName } from "@/lib/format";
import { scoreLine } from "@/lib/scoring";
import type { CategoryRow, MatchRow, PairRow } from "@/lib/types";

export function BracketBoard({
  categories,
  pairs,
  matches,
}: {
  categories: CategoryRow[];
  pairs: PairRow[];
  matches: MatchRow[];
}) {
  const [categoryId, setCategoryId] = useState(categories[0]?.id);
  const catMatches = matches.filter((m) => m.category_id === categoryId);
  const final = catMatches.find((m) => m.phase === "final");
  const champion = pairs.find((p) => p.id === final?.winner_pair_id);
  const columns = [
    ["qf", "Cuartos de final"],
    ["sf", "Semifinales"],
    ["final", "Final"],
  ] as const;
  return (
    <div className="grid">
      <div className="row">
        {categories.map((c) => (
          <button key={c.id} className={`tab ${categoryId === c.id ? "active" : ""}`} onClick={() => setCategoryId(c.id)}>
            {c.name}
          </button>
        ))}
      </div>
      {champion ? (
        <div className="champion">
          <div className="kicker">Campeón</div>
          <h2>{pairName(champion.player1_name, champion.player2_name)}</h2>
        </div>
      ) : null}
      <div className="bracket">
        {columns.map(([phase, label]) => {
          const list = catMatches.filter((m) => m.phase === phase).sort((a, b) => a.match_order - b.match_order);
          if (list.length === 0) return null;
          return (
            <div key={phase} className="bracket-col">
              <strong>{label}</strong>
              {list.map((match) => (
                <BracketMatch key={match.id} match={match} pairs={pairs} />
              ))}
            </div>
          );
        })}
        <div className="bracket-col">
          <strong>3er lugar</strong>
          {catMatches.filter((m) => m.phase === "third").map((match) => (
            <BracketMatch key={match.id} match={match} pairs={pairs} />
          ))}
        </div>
      </div>
    </div>
  );
}

function BracketMatch({ match, pairs }: { match: MatchRow; pairs: PairRow[] }) {
  const p1 = pairs.find((p) => p.id === match.pair1_id);
  const p2 = pairs.find((p) => p.id === match.pair2_id);
  return (
    <article className="match">
      <div className="row" style={{ justifyContent: "space-between" }}>
        <span>{p1 ? pairName(p1.player1_name, p1.player2_name) : match.pair1_label || "Por definir"}</span>
        <span className="score">{scoreLine({ ...match, side: 1 })}</span>
      </div>
      <div className="row" style={{ justifyContent: "space-between" }}>
        <span>{p2 ? pairName(p2.player1_name, p2.player2_name) : match.pair2_label || "Por definir"}</span>
        <span className="score">{scoreLine({ ...match, side: 2 })}</span>
      </div>
    </article>
  );
}
