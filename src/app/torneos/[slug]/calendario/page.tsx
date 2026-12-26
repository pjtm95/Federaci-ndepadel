import { notFound } from "next/navigation";
import { CalendarBoard } from "@/components/CalendarBoard";
import { ResultsBoard } from "@/components/ResultsBoard";
import { TournamentNav } from "@/components/TournamentNav";
import { federatedNameSet } from "@/lib/federated-set";
import { getBundle } from "@/lib/queries";

export const dynamic = "force-dynamic";

export default async function CalendarPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const bundle = await getBundle(slug);
  if (!bundle) notFound();
  const federated = [...(await federatedNameSet())];
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">Calendario día a día</div>
        <h1>{bundle.tournament.name}</h1>
        <TournamentNav slug={slug} current="/calendario" />
        {bundle.matches.length === 0 ? (
          bundle.tournament.archive ? (
            <>
              <p className="notice">No hay marcadores publicados partido a partido. Abajo están los cruces y podios verificados.</p>
              <ResultsBoard results={bundle.results} />
            </>
          ) : (
            <p className="muted">Todavía no hay partidos programados.</p>
          )
        ) : (
          <CalendarBoard
            startDate={bundle.tournament.start_date}
            matches={bundle.matches}
            pairs={bundle.pairs}
            courts={bundle.courts}
            categories={bundle.categories}
            federatedNames={federated}
          />
        )}
      </div>
    </main>
  );
}
