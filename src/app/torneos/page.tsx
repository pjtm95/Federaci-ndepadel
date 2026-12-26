import { HomeHub } from "@/components/HomeHub";
import { listTournaments, prizeByTournament } from "@/lib/queries";

export const dynamic = "force-dynamic";

export default async function TournamentsPage() {
  const tournaments = await listTournaments();
  const purses = await prizeByTournament();
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">FNPH</div>
        <h1>Torneos</h1>
        <HomeHub tournaments={tournaments} purses={purses} />
      </div>
    </main>
  );
}
