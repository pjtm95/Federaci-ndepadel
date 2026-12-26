import Link from "next/link";
import { notFound } from "next/navigation";
import { ResultsBoard } from "@/components/ResultsBoard";
import { TournamentNav } from "@/components/TournamentNav";
import { formatDateRange, money, scopeLabel, statusLabel } from "@/lib/format";
import { getBundle, prizeTotal } from "@/lib/queries";

export const dynamic = "force-dynamic";

export default async function TournamentPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const bundle = await getBundle(slug);
  if (!bundle) notFound();
  const { tournament, categories, sponsors, links, results } = bundle;
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">{scopeLabel(tournament.scope)} · {tournament.country}</div>
        <h1>{tournament.name}</h1>
        <p className="muted">
          {tournament.venue} · {tournament.dates_text || formatDateRange(tournament.start_date, tournament.end_date)} · {statusLabel(tournament.status)}
        </p>
        {tournament.organizer ? <p className="muted">Organiza: {tournament.organizer}</p> : null}
        {tournament.federated_required ? <p className="notice">Este torneo requiere o prioriza Jugador Federado FNPH.</p> : null}
        {tournament.format_text ? <p>{tournament.format_text}</p> : null}
        <TournamentNav slug={slug} current="" />
        <p>{tournament.description}</p>
        <div className="card stat" style={{ margin: "16px 0" }}>
          <span className="muted">Bolsa de premios</span>
          <b>
            {prizeTotal(categories, tournament.prize_purse_cash) > 0
              ? money(prizeTotal(categories, tournament.prize_purse_cash), tournament.currency)
              : "Por confirmar"}
          </b>
        </div>
        {tournament.prize_notes ? <p className="muted">{tournament.prize_notes}</p> : null}
        <div className="prize-bar">
          {categories.map((c) => (
            <div key={c.id} className={`prize ${c.accent}`}>
              <strong>{c.name}</strong>
              <span>
                {c.prize_first || c.prize_second
                  ? `1° ${money(c.prize_first, tournament.currency)} · 2° ${money(c.prize_second, tournament.currency)}`
                  : "Premio por confirmar"}
              </span>
            </div>
          ))}
        </div>
        {links.length > 0 ? (
          <>
            <h2 style={{ marginTop: 24 }}>Enlaces oficiales</h2>
            <div className="row" style={{ marginTop: 12 }}>
              {links.map((link) => (
                <a key={link.id} className="btn secondary" href={link.url} target="_blank" rel="noreferrer">
                  {link.label}
                </a>
              ))}
            </div>
          </>
        ) : tournament.external_url ? (
          <p>
            <a className="btn secondary" href={tournament.external_url} target="_blank" rel="noreferrer">
              Sitio oficial
            </a>
          </p>
        ) : null}
        {results.length > 0 || tournament.archive ? (
          <>
            <h2 style={{ marginTop: 24 }}>Podio y finales</h2>
            <div style={{ marginTop: 12 }}>
              <ResultsBoard results={results} />
            </div>
          </>
        ) : null}
        <h2 style={{ marginTop: 24 }}>Patrocinadores</h2>
        <div className="grid grid-3" style={{ marginTop: 12 }}>
          {sponsors.map((s) => (
            <div key={s.id} className="card" style={{ padding: 16, borderColor: s.accent }}>
              <strong>{s.name}</strong>
              <div className="muted">{s.tier}</div>
            </div>
          ))}
        </div>
        <div className="row" style={{ marginTop: 18 }}>
          <Link className="btn" href={`/torneos/${slug}/calendario`}>Ver calendario</Link>
        </div>
      </div>
    </main>
  );
}
