import { notFound } from "next/navigation";
import { TournamentNav } from "@/components/TournamentNav";
import { money } from "@/lib/format";
import { getBundle, prizeTotal } from "@/lib/queries";

export const dynamic = "force-dynamic";

export default async function PrizesPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const bundle = await getBundle(slug);
  if (!bundle) notFound();
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">Bolsa de premios</div>
        <h1>
          {prizeTotal(bundle.categories, bundle.tournament.prize_purse_cash) > 0
            ? money(prizeTotal(bundle.categories, bundle.tournament.prize_purse_cash), bundle.tournament.currency)
            : "Bolsa por confirmar"}
        </h1>
        {bundle.tournament.prize_notes ? <p className="muted">{bundle.tournament.prize_notes}</p> : null}
        <TournamentNav slug={slug} current="/premios" />
        <div className="prize-bar">
          {bundle.categories.map((c) => (
            <div key={c.id} className={`prize ${c.accent}`}>
              <strong>{c.name}</strong>
              <span>
                1er lugar {money(c.prize_first, bundle.tournament.currency)} · 2do lugar {money(c.prize_second, bundle.tournament.currency)}
              </span>
            </div>
          ))}
        </div>
        <h2 style={{ marginTop: 24 }}>Patrocinadores</h2>
        <div className="grid grid-3" style={{ marginTop: 12 }}>
          {bundle.sponsors.map((s) => (
            <div key={s.id} className="card" style={{ padding: 16 }}>
              <strong>{s.name}</strong>
              <div className="muted">{s.tier}</div>
            </div>
          ))}
        </div>
      </div>
    </main>
  );
}
