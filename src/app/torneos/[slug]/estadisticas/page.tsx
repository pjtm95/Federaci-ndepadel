import { notFound } from "next/navigation";
import { FederadoBadge } from "@/components/FederadoBadge";
import { TournamentNav } from "@/components/TournamentNav";
import { federatedNameSet } from "@/lib/federated-set";
import { getBundle } from "@/lib/queries";
import { tournamentStats } from "@/lib/stats";

export const dynamic = "force-dynamic";

export default async function StatsPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const bundle = await getBundle(slug);
  if (!bundle) notFound();
  const stats = tournamentStats(bundle.pairs, bundle.matches);
  const federated = await federatedNameSet();
  const undefeated = stats.filter((s) => s.undefeated);
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">Estadísticas del torneo</div>
        <h1>Rendimiento de parejas</h1>
        <TournamentNav slug={slug} current="/estadisticas" />
        <div className="grid grid-3">
          <div className="card stat"><span className="muted">Invictas</span><b>{undefeated.length}</b></div>
          <div className="card stat"><span className="muted">Super tie-breaks</span><b>{stats.reduce((n, s) => n + s.superTbPlayed, 0) / 2}</b></div>
          <div className="card stat"><span className="muted">Parejas</span><b>{stats.length}</b></div>
        </div>
        <div className="table-wrap card" style={{ marginTop: 16, padding: 12 }}>
          <table>
            <thead>
              <tr>
                <th>Pareja</th><th>PJ</th><th>% vict.</th><th>Games</th><th>Dif.</th><th>STB</th>
              </tr>
            </thead>
            <tbody>
              {stats.map((row) => {
                const pair = bundle.pairs.find((p) => p.id === row.pairId);
                return (
                  <tr key={row.pairId}>
                    <td>
                      {row.name} {row.undefeated ? "· Invicta" : ""}{" "}
                      <FederadoBadge show={Boolean(pair && (federated.has(pair.player1_name) || federated.has(pair.player2_name)))} />
                    </td>
                    <td>{row.played}</td>
                    <td>{row.winRate}%</td>
                    <td>{row.gamesWon}-{row.gamesLost}</td>
                    <td>{row.gameDiff}</td>
                    <td>{row.superTbWon}/{row.superTbPlayed}</td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
      </div>
    </main>
  );
}
