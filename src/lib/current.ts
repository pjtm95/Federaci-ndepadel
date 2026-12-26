import { readSession } from "./auth";
import { getClubById, getPlayerById, type ClubRow, type PlayerRow } from "./players";

export async function currentPlayer(): Promise<PlayerRow | null> {
  const id = await readSession("player");
  if (!id) return null;
  return getPlayerById(id);
}

export async function currentClub(): Promise<ClubRow | null> {
  const id = await readSession("club");
  if (!id) return null;
  return getClubById(id);
}

export async function isAdmin(): Promise<boolean> {
  return (await readSession("admin")) !== null;
}
