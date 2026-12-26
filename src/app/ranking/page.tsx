import Link from "next/link";
import { FederadoBadge } from "@/components/FederadoBadge";
import { federatedNameMap } from "@/lib/players";
import { annualRanking } from "@/lib/ranking";

export const dynamic = "force-dynamic";

export default async function RankingPage({
  searchParams,
}: {
  searchParams: Promise<{ year?: string; categoria?: string }>;
}) {
  const params = await searchParams;
  const year = params.year ? Number(params.year) : undefined;
  const { year: selected, years, rows } = await annualRanking(year);
  const category = params.categoria;
  const filtered = category ? rows.filter((r) => r.category === category) : rows;
  const federated = await federatedNameMap();
  const categories = [...new Set(rows.map((r) => r.category))];
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">Ranking oficial</div>
        <h1>Ranking FNPH {selected}</h1>
        <p className="muted">
          El total sale del libro de puntos FNPH. Los resultados de cancha se mantienen aparte; el organizador asigna, ajusta o resta puntos a cada jugador.
          Los puntos iniciales del archivo histórico son editables en Administración → Puntos FNPH.
        </p>
        <div className="row" style={{ margin: "14px 0" }}>
          {years.map((item) => (
            <Link key={item} className={`tab ${selected === item ? "active" : ""}`} href={`/ranking?year=${item}${category ? `&categoria=${encodeURIComponent(category)}` : ""}`}>
              {item}
            </Link>
          ))}
        </div>
        <div className="row" style={{ margin: "14px 0" }}>
          <Link className={`tab ${!category ? "active" : ""}`} href={`/ranking?year=${selected}`}>Todas</Link>
          {categories.map((c) => (
            <Link key={c} className={`tab ${category === c ? "active" : ""}`} href={`/ranking?year=${selected}&categoria=${encodeURIComponent(c)}`}>
              {c}
            </Link>
          ))}
        </div>
        <div className="table-wrap card" style={{ padding: 12 }}>
          <table>
            <thead>
              <tr><th>#</th><th>Jugador</th><th>Cat.</th><th>Pts</th><th>Torneos</th><th>Victorias</th></tr>
            </thead>
            <tbody>
              {filtered.map((row, index) => {
                const player = federated.get(
                  row.player.normalize("NFD").replace(/\p{Diacritic}/gu, "").trim().replace(/\s+/g, " ").toLowerCase(),
                );
                const history = `/ranking/historial?jugador=${encodeURIComponent(row.player)}&categoria=${encodeURIComponent(row.category)}`;
                return (
                  <tr key={`${row.player}-${row.category}`}>
                    <td>{index + 1}</td>
                    <td>
                      <Link href={history}>{row.player}</Link>{" "}
                      <FederadoBadge show={Boolean(player)} />
                    </td>
                    <td>{row.category}</td>
                    <td>{row.points}</td>
                    <td>{row.tournaments}</td>
                    <td>{row.wins}</td>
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
