import { notFound } from "next/navigation";
import { BracketBoard } from "@/components/BracketBoard";
import { ResultsBoard } from "@/components/ResultsBoard";
import { TournamentNav } from "@/components/TournamentNav";
import { getBundle } from "@/lib/queries";

export const dynamic = "force-dynamic";

export default async function BracketPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const bundle = await getBundle(slug);
  if (!bundle) notFound();
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">Eliminatorias</div>
        <h1>Llaves</h1>
        <TournamentNav slug={slug} current="/llaves" />
        {bundle.matches.length === 0 && bundle.tournament.archive ? (
          <>
            <p className="notice">No se inventaron llaves ni marcadores. Se muestran solo finalistas, podios y cruces verificados.</p>
            <ResultsBoard results={bundle.results} />
          </>
        ) : (
          <BracketBoard categories={bundle.categories} pairs={bundle.pairs} matches={bundle.matches} />
        )}
      </div>
    </main>
  );
}
