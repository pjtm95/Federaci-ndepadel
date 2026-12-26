import { pairName, phaseLabel } from "@/lib/format";
import { scoreLine } from "@/lib/scoring";
import type { CourtRow, MatchRow, PairRow } from "@/lib/types";
import { FederadoBadge } from "./FederadoBadge";

export function MatchCard({
  match,
  pairs,
  courts,
  federated,
}: {
  match: MatchRow;
  pairs: PairRow[];
  courts: CourtRow[];
  federated: Set<string>;
}) {
  const p1 = pairs.find((p) => p.id === match.pair1_id);
  const p2 = pairs.find((p) => p.id === match.pair2_id);
  const court = courts.find((c) => c.id === match.court_id);
  const name1 = p1 ? pairName(p1.player1_name, p1.player2_name) : match.pair1_label || "Por definir";
  const name2 = p2 ? pairName(p2.player1_name, p2.player2_name) : match.pair2_label || "Por definir";
  const fed1 = p1 && (federated.has(p1.player1_name) || federated.has(p1.player2_name));
  const fed2 = p2 && (federated.has(p2.player1_name) || federated.has(p2.player2_name));
  return (
    <article className="match">
      <div className="row" style={{ justifyContent: "space-between" }}>
        <span className="muted">
          {match.scheduled_time || "—"} · {court?.name || "Cancha"} · Día {match.day_number}
        </span>
        <span className={`badge ${match.status === "completed" ? "fed" : match.status === "live" ? "live" : "warn"}`}>
          {match.status === "completed" ? "Jugado" : match.status === "live" ? "En vivo" : "Programado"}
        </span>
      </div>
      <div className="muted" style={{ margin: "6px 0" }}>
        {phaseLabel(match.phase, match.round_label)}
      </div>
      <div className="row" style={{ justifyContent: "space-between" }}>
        <strong>
          {name1} <FederadoBadge show={Boolean(fed1)} />
        </strong>
        <span className="score">{scoreLine({ ...match, side: 1 })}</span>
      </div>
      <div className="row" style={{ justifyContent: "space-between" }}>
        <strong>
          {name2} <FederadoBadge show={Boolean(fed2)} />
        </strong>
        <span className="score">{scoreLine({ ...match, side: 2 })}</span>
      </div>
    </article>
  );
}
