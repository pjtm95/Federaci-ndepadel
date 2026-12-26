import Link from "next/link";
import { HomeHub } from "@/components/HomeHub";
import { formatDateRange, money } from "@/lib/format";
import { getBundle, listTournaments, prizeByTournament, prizeTotal } from "@/lib/queries";

export const dynamic = "force-dynamic";

export default async function HomePage() {
  const tournaments = await listTournaments();
  const featured = tournaments.find((t) => t.featured) ?? tournaments[0];
  const bundle = featured ? await getBundle(featured.slug) : null;
  const purses = await prizeByTournament();
  return (
    <main className="page">
      <div className="wrap grid" style={{ gap: 22 }}>
        {featured && bundle ? (
          <section className="hero">
            <div className="kicker">Torneo destacado</div>
            <h1>{featured.name}</h1>
            <p className="muted">
              {featured.venue} · {formatDateRange(featured.start_date, featured.end_date)}
            </p>
            <p>{featured.description}</p>
            <div className="grid grid-3" style={{ margin: "16px 0" }}>
              <div className="card stat">
                <span className="muted">Bolsa total</span>
                <b>{money(prizeTotal(bundle.categories, featured.prize_purse_cash), featured.currency)}</b>
              </div>
              <div className="card stat">
                <span className="muted">Parejas</span>
                <b>{bundle.pairs.length}</b>
              </div>
              <div className="card stat">
                <span className="muted">Partidos</span>
                <b>{bundle.matches.length}</b>
              </div>
            </div>
            <div className="prize-bar">
              {bundle.categories.map((c) => (
                <div key={c.id} className={`prize ${c.accent}`}>
                  <strong>{c.name}</strong>
                  <span>
                    1° {money(c.prize_first, featured.currency)} · 2° {money(c.prize_second, featured.currency)}
                  </span>
                </div>
              ))}
            </div>
            <div className="row" style={{ marginTop: 16 }}>
              <Link className="btn" href={`/torneos/${featured.slug}/inscripciones`}>Inscribirse</Link>
              <Link className="btn secondary" href={`/torneos/${featured.slug}/calendario`}>Calendario</Link>
              <Link className="btn secondary" href={`/torneos/${featured.slug}/grupos`}>Grupos</Link>
              <Link className="btn secondary" href={`/torneos/${featured.slug}/llaves`}>Llaves</Link>
              <Link className="btn secondary" href={`/torneos/${featured.slug}/estadisticas`}>Estadísticas</Link>
              <Link className="btn secondary" href="/ranking">Ranking FNPH</Link>
            </div>
          </section>
        ) : null}
        <section>
          <div className="kicker">Hub de torneos</div>
          <h2>Nacionales e internacionales</h2>
          <HomeHub tournaments={tournaments} purses={purses} />
        </section>
      </div>
    </main>
  );
}
