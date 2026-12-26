import { notFound } from "next/navigation";
import { FederadoBadge } from "@/components/FederadoBadge";
import { RegisterForm } from "@/components/RegisterForm";
import { TournamentNav } from "@/components/TournamentNav";
import { currentPlayer } from "@/lib/current";
import { federatedNameSet } from "@/lib/federated-set";
import { getBundle } from "@/lib/queries";

export const dynamic = "force-dynamic";

export default async function RegisterPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const bundle = await getBundle(slug);
  if (!bundle) notFound();
  const player = await currentPlayer();
  const federated = await federatedNameSet();
  return (
    <main className="page">
      <div className="wrap grid grid-2">
        <div>
          <div className="kicker">Inscripciones online</div>
          <h1>Inscribir pareja</h1>
          <TournamentNav slug={slug} current="/inscripciones" />
          <RegisterForm
            slug={slug}
            categories={bundle.categories}
            open={bundle.tournament.registration_open}
            federatedRequired={bundle.tournament.federated_required}
            defaults={
              player
                ? {
                    player1_name: player.full_name,
                    phone: player.phone,
                    club: player.club_name,
                    city: player.city,
                    category: player.category,
                  }
                : undefined
            }
          />
        </div>
        <div>
          <h2>Parejas inscritas</h2>
          {bundle.categories.map((category) => {
            const pairs = bundle.pairs.filter((p) => p.category_id === category.id);
            const left = Math.max(category.max_pairs - pairs.length, 0);
            return (
              <section key={category.id} className="card" style={{ padding: 14, marginTop: 12 }}>
                <strong>{category.name}</strong>
                <div className="muted">{pairs.length} inscritas · {left} cupos libres</div>
                {pairs.map((pair) => (
                  <div key={pair.id} className="person" style={{ marginTop: 8 }}>
                    {pair.player1_name} / {pair.player2_name}{" "}
                    <FederadoBadge show={federated.has(pair.player1_name) || federated.has(pair.player2_name)} />
                    <div className="muted">{pair.club} · {pair.city}</div>
                  </div>
                ))}
              </section>
            );
          })}
        </div>
      </div>
    </main>
  );
}
