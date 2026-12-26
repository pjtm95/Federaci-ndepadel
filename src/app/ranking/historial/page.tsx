import Link from "next/link";
import { FederadoBadge } from "@/components/FederadoBadge";
import { federatedNameMap } from "@/lib/players";
import { listPointEntries } from "@/lib/ranking";

export const dynamic = "force-dynamic";

export default async function RankingHistoryPage({
  searchParams,
}: {
  searchParams: Promise<{ jugador?: string; categoria?: string }>;
}) {
  const params = await searchParams;
  const jugador = params.jugador?.trim() ?? "";
  const categoria = params.categoria?.trim() ?? "";
  const entries = jugador ? await listPointEntries(jugador, categoria || undefined) : [];
  const total = entries.reduce((sum, entry) => sum + entry.points_delta, 0);
  const federated = await federatedNameMap();
  const badge = federated.get(
    jugador.normalize("NFD").replace(/\p{Diacritic}/gu, "").trim().replace(/\s+/g, " ").toLowerCase(),
  );
  return (
    <main className="page">
      <div className="wrap">
        <Link href="/ranking" className="muted">← Ranking FNPH</Link>
        <div className="kicker" style={{ marginTop: 12 }}>Historial de puntos</div>
        <h1>{jugador || "Jugador"}</h1>
        <p>
          <FederadoBadge show={Boolean(badge)} /> {categoria} · <strong>{total} pts</strong>
        </p>
        <div className="grid" style={{ marginTop: 16 }}>
          {entries.length === 0 ? <p className="muted">No hay movimientos de puntos para este jugador.</p> : null}
          {entries.map((entry) => (
            <article key={entry.id} className="person">
              <div className="row" style={{ justifyContent: "space-between" }}>
                <strong>{entry.result}</strong>
                <span className={entry.points_delta < 0 ? "error" : "ok"}>
                  {entry.points_delta > 0 ? "+" : ""}
                  {entry.points_delta}
                </span>
              </div>
              <div className="muted">{entry.tournament_name || "Ajuste independiente"} · {entry.category}</div>
              <div>Pareja: {entry.partner_name || "—"}</div>
              <div>Rivales: {entry.opponents || "—"}</div>
              <div>Resultado: {entry.result}</div>
              {entry.reason ? <div className="muted">{entry.reason}</div> : null}
            </article>
          ))}
        </div>
      </div>
    </main>
  );
}
