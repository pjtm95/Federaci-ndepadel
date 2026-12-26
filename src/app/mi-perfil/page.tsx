import Link from "next/link";
import { redirect } from "next/navigation";
import { LogoutButton } from "@/components/AccountForms";
import { currentPlayer } from "@/lib/current";
import { sql } from "@/lib/db";
import { pairName } from "@/lib/format";
import { annualRanking } from "@/lib/ranking";
import { tournamentStats } from "@/lib/stats";
import type { MatchRow, PairRow, TournamentRow } from "@/lib/types";

export const dynamic = "force-dynamic";

export default async function ProfilePage() {
  const player = await currentPlayer();
  if (!player) redirect("/cuenta");
  const pairs = await sql<PairRow>(
    `select * from pairs where player1_account_id = $1 or player2_account_id = $1
     or lower(player1_name) = lower($2) or lower(player2_name) = lower($2)`,
    [player.id, player.full_name],
  );
  const tournaments = await sql<TournamentRow>("select * from tournaments");
  const pairIds = pairs.map((p) => p.id);
  const allMatches = await sql<MatchRow>("select * from matches order by id desc");
  const matches = allMatches.filter(
    (match) =>
      (match.pair1_id != null && pairIds.includes(match.pair1_id)) ||
      (match.pair2_id != null && pairIds.includes(match.pair2_id)),
  );
  const stats = tournamentStats(pairs, matches)[0];
  const ranking = await annualRanking();
  const mine = ranking.rows.filter((r) => r.player.toLowerCase() === player.full_name.toLowerCase());
  return (
    <main className="page">
      <div className="wrap grid" style={{ gap: 16 }}>
        <section className="carnet">
          <div className="kicker">Carnet FNPH</div>
          <h1>{player.full_name}</h1>
          <p>
            <span className={`badge ${player.status === "federado" ? "fed" : "warn"}`}>
              {player.status === "federado" ? "Jugador Federado" : "Jugador Normal"}
            </span>
          </p>
          {player.status === "federado" ? (
            <p>
              {player.carnet_number} · {player.club_name}
              {player.federated_at ? ` · desde ${String(player.federated_at).slice(0, 10)}` : ""}
            </p>
          ) : (
            <p className="muted">Tu club afiliado puede federarte desde el portal de clubes.</p>
          )}
          <p className="muted">{player.city} · {player.category} · {player.phone}</p>
          <LogoutButton />
        </section>
        <section className="card" style={{ padding: 16 }}>
          <h2>Mis inscripciones</h2>
          {pairs.length === 0 ? <p className="muted">Todavía no tienes parejas inscritas.</p> : null}
          {pairs.map((pair) => {
            const tournament = tournaments.find((t) => t.id === pair.tournament_id);
            return (
              <div key={pair.id} className="person" style={{ marginTop: 8 }}>
                <Link href={`/torneos/${tournament?.slug}`}>{tournament?.name}</Link>
                <div>{pairName(pair.player1_name, pair.player2_name)}</div>
              </div>
            );
          })}
        </section>
        <section className="card" style={{ padding: 16 }}>
          <h2>Historial y stats</h2>
          {stats ? (
            <p>
              {stats.played} partidos · {stats.winRate}% victorias · dif. games {stats.gameDiff} · STB {stats.superTbWon}
            </p>
          ) : (
            <p className="muted">Sin partidos registrados a tu nombre.</p>
          )}
          {matches.slice(0, 8).map((match) => (
            <div key={match.id} className="muted">
              {match.round_label || match.phase} · {match.status}
            </div>
          ))}
        </section>
        <section className="card" style={{ padding: 16 }}>
          <h2>Ranking FNPH</h2>
          {mine.length === 0 ? <p className="muted">Aún no sumas puntos este año.</p> : null}
          {mine.map((row) => (
            <p key={row.category}>{row.category}: {row.points} pts · {row.wins} victorias</p>
          ))}
        </section>
      </div>
    </main>
  );
}
