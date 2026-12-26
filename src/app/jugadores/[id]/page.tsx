import { notFound } from "next/navigation";
import { FederadoBadge } from "@/components/FederadoBadge";
import { sqlOne } from "@/lib/db";

export const dynamic = "force-dynamic";

export default async function PublicPlayerPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const player = await sqlOne<{
    id: number;
    full_name: string;
    city: string;
    club_name: string;
    category: string;
    status: string;
    carnet_number: string | null;
  }>("select id, full_name, city, club_name, category, status, carnet_number from players where id = $1", [Number(id)]);
  if (!player) notFound();
  return (
    <main className="page">
      <div className="wrap">
        <div className="carnet">
          <div className="kicker">Perfil de jugador</div>
          <h1>{player.full_name}</h1>
          <FederadoBadge show={player.status === "federado"} />
          <p className="muted">{player.city} · {player.club_name} · {player.category}</p>
          {player.status === "federado" ? <p>{player.carnet_number}</p> : <p>Jugador Normal</p>}
        </div>
      </div>
    </main>
  );
}
