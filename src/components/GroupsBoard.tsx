"use client";

import { useState } from "react";
import { MatchCard } from "./MatchCard";
import { FederadoBadge } from "./FederadoBadge";
import { computeStandings } from "@/lib/standings";
import type { CategoryRow, CourtRow, GroupRow, MatchRow, PairRow } from "@/lib/types";

export function GroupsBoard({
  categories,
  groups,
  pairs,
  matches,
  courts,
  federatedNames,
}: {
  categories: CategoryRow[];
  groups: GroupRow[];
  pairs: PairRow[];
  matches: MatchRow[];
  courts: CourtRow[];
  federatedNames: string[];
}) {
  const [categoryId, setCategoryId] = useState(categories[0]?.id);
  const federated = new Set(federatedNames);
  const categoryGroups = groups.filter((g) => g.category_id === categoryId);
  return (
    <div className="grid">
      <div className="row">
        {categories.map((c) => (
          <button key={c.id} className={`tab ${categoryId === c.id ? "active" : ""}`} onClick={() => setCategoryId(c.id)}>
            {c.name}
          </button>
        ))}
      </div>
      {categoryGroups.length === 0 ? <p className="muted">Aún no hay grupos en esta categoría.</p> : null}
      {categoryGroups.map((group) => {
        const members = pairs.filter((p) => p.group_id === group.id);
        const groupMatches = matches.filter((m) => m.group_id === group.id);
        const standings = computeStandings(members, groupMatches, 2);
        return (
          <section key={group.id} className="card" style={{ padding: 16 }}>
            <h2>{group.name}</h2>
            <p className="muted">Los 2 primeros clasifican como cabezas de serie. En cuadros de 8, las 4 parejas de cada grupo pasan a cuartos.</p>
            <div className="table-wrap">
              <table>
                <thead>
                  <tr>
                    <th>Pos</th><th>Pareja</th><th>PJ</th><th>PG</th><th>PP</th><th>Sets</th><th>Dif. Games</th><th>Pts</th>
                  </tr>
                </thead>
                <tbody>
                  {standings.map((row) => (
                    <tr key={row.pairId} className={row.qualified ? "qualified" : ""}>
                      <td>{row.pos}</td>
                      <td>
                        {row.name} {row.qualified ? "· Clasifica" : ""}{" "}
                        <FederadoBadge show={federated.has(row.player1) || federated.has(row.player2)} />
                      </td>
                      <td>{row.pj}</td>
                      <td>{row.pg}</td>
                      <td>{row.pp}</td>
                      <td>{row.setsWon}-{row.setsLost}</td>
                      <td>{row.gameDiff}</td>
                      <td>{row.pts}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            <div className="grid" style={{ marginTop: 12 }}>
              {groupMatches.map((match) => (
                <MatchCard key={match.id} match={match} pairs={pairs} courts={courts} federated={federated} />
              ))}
            </div>
          </section>
        );
      })}
    </div>
  );
}
