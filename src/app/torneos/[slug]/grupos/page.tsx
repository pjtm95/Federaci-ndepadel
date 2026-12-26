import { notFound } from "next/navigation";
import { GroupsBoard } from "@/components/GroupsBoard";
import { ResultsBoard } from "@/components/ResultsBoard";
import { TournamentNav } from "@/components/TournamentNav";
import { federatedNameSet } from "@/lib/federated-set";
import { getBundle } from "@/lib/queries";

export const dynamic = "force-dynamic";

export default async function GroupsPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const bundle = await getBundle(slug);
  if (!bundle) notFound();
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">Fase de grupos</div>
        <h1>Grupos</h1>
        <TournamentNav slug={slug} current="/grupos" />
        {bundle.groups.length === 0 && bundle.tournament.archive ? (
          <>
            <p className="notice">La fase de grupos no quedó publicada en el archivo. Los resultados verificados están abajo; los marcadores faltantes siguen por confirmar.</p>
            <ResultsBoard results={bundle.results} />
          </>
        ) : (
        <GroupsBoard
          categories={bundle.categories}
          groups={bundle.groups}
          pairs={bundle.pairs}
          matches={bundle.matches}
          courts={bundle.courts}
          federatedNames={[...(await federatedNameSet())]}
        />
        )}
      </div>
    </main>
  );
}
