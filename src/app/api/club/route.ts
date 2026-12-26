import { NextResponse } from "next/server";
import { assertSameOrigin } from "@/lib/auth";
import { currentClub } from "@/lib/current";
import { grantFederation, revokeFederation, searchPlayers, getPlayerById } from "@/lib/players";

export async function GET(request: Request) {
  const club = await currentClub();
  if (!club) return NextResponse.json({ error: "No autorizado." }, { status: 401 });
  const q = new URL(request.url).searchParams.get("q") ?? "";
  const players = q.trim() ? await searchPlayers(q, club.id) : [];
  return NextResponse.json({
    club: { id: club.id, name: club.name, slug: club.slug, city: club.city },
    players: players.map((player) => ({
      id: player.id,
      full_name: player.full_name,
      email: player.email,
      city: player.city,
      status: player.status,
      carnet_number: player.carnet_number,
      club_id: player.club_id,
    })),
  });
}

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  const club = await currentClub();
  if (!club) return NextResponse.json({ error: "No autorizado." }, { status: 401 });
  const body = await request.json().catch(() => ({}));
  try {
    if (body.action === "grant") {
      await grantFederation(Number(body.player_id), club.id);
    } else if (body.action === "revoke") {
      const player = await getPlayerById(Number(body.player_id));
      if (!player || player.club_id !== club.id) {
        return NextResponse.json({ error: "Solo puedes revocar jugadores de tu club." }, { status: 403 });
      }
      await revokeFederation(player.id);
    } else {
      return NextResponse.json({ error: "Acción no reconocida." }, { status: 400 });
    }
    return NextResponse.json({ ok: true });
  } catch (error) {
    return NextResponse.json({ error: error instanceof Error ? error.message : "No se pudo actualizar." }, { status: 400 });
  }
}
