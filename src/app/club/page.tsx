import { ClubDesk, ClubLogin } from "@/components/ClubPortal";
import { currentClub } from "@/lib/current";
import { listClubs } from "@/lib/players";

export const dynamic = "force-dynamic";

export default async function ClubPage() {
  const club = await currentClub();
  const clubs = await listClubs();
  return (
    <main className="page">
      <div className="wrap" style={{ maxWidth: 720 }}>
        <div className="kicker">Clubes afiliados</div>
        <h1>Portal de club</h1>
        <p className="muted">Los encargados federan o revocan el estatus de Jugador Federado FNPH.</p>
        <div style={{ marginTop: 16 }}>
          {club ? <ClubDesk clubName={club.name} /> : <ClubLogin clubs={clubs.map((c) => ({ slug: c.slug, name: c.name }))} />}
        </div>
      </div>
    </main>
  );
}
