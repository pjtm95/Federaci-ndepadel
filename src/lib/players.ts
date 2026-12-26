import { sql, sqlOne } from "./db";

export type PlayerRow = {
  id: number;
  email: string | null;
  password_hash: string | null;
  full_name: string;
  phone: string;
  city: string;
  club_name: string;
  category: string;
  status: string;
  carnet_number: string | null;
  club_id: number | null;
  federated_at: string | null;
};

export type ClubRow = {
  id: number;
  name: string;
  slug: string;
  city: string;
  affiliated: boolean;
  access_code_hash: string | null;
};

export type PublicPlayer = {
  id: number;
  full_name: string;
  city: string;
  club_name: string;
  category: string;
  status: string;
  carnet_number: string | null;
  federated_at: string | null;
  club_affiliated_name: string | null;
};

function normalizeName(name: string) {
  return name
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .trim()
    .replace(/\s+/g, " ")
    .toLowerCase();
}

export async function getPlayerById(id: number) {
  return sqlOne<PlayerRow>("select * from players where id = $1", [id]);
}

export async function getPlayerByEmail(email: string) {
  return sqlOne<PlayerRow>("select * from players where lower(email) = lower($1)", [email]);
}

export async function listClubs() {
  return sql<ClubRow>("select id, name, slug, city, affiliated, access_code_hash from clubs order by name");
}

export async function getClubById(id: number) {
  return sqlOne<ClubRow>(
    "select id, name, slug, city, affiliated, access_code_hash from clubs where id = $1",
    [id],
  );
}

export async function federatedNameMap(): Promise<Map<string, PublicPlayer>> {
  const rows = await sql<PublicPlayer & { club_affiliated_name: string | null }>(
    `select p.id, p.full_name, p.city, p.club_name, p.category, p.status, p.carnet_number, p.federated_at,
            c.name as club_affiliated_name
     from players p
     left join clubs c on c.id = p.club_id
     where p.status = 'federado'`,
  );
  const map = new Map<string, PublicPlayer>();
  for (const row of rows) map.set(normalizeName(row.full_name), row);
  return map;
}

export function isFederatedName(map: Map<string, PublicPlayer>, name: string) {
  return map.has(normalizeName(name));
}

export function federatedPlayer(map: Map<string, PublicPlayer>, name: string) {
  return map.get(normalizeName(name)) ?? null;
}

export async function nextCarnet(): Promise<string> {
  const year = new Date().getFullYear();
  const row = await sqlOne<{ n: string | null }>(
    "select max(carnet_number) as n from players where carnet_number like $1",
    [`FNPH-${year}-%`],
  );
  const last = row?.n ? Number(row.n.split("-").pop()) : 0;
  const next = Number.isFinite(last) ? last + 1 : 1;
  return `FNPH-${year}-${String(next).padStart(4, "0")}`;
}

export async function grantFederation(playerId: number, clubId: number) {
  const player = await getPlayerById(playerId);
  const club = await getClubById(clubId);
  if (!player || !club) throw new Error("Jugador o club no encontrado.");
  if (!club.affiliated) throw new Error("El club no está afiliado a la FNPH.");
  const carnet = player.carnet_number || (await nextCarnet());
  await sql(
    `update players
     set status = 'federado', club_id = $2, club_name = $3, carnet_number = $4, federated_at = now()
     where id = $1`,
    [playerId, club.id, club.name, carnet],
  );
}

export async function revokeFederation(playerId: number) {
  await sql(
    `update players
     set status = 'normal', club_id = null, federated_at = null
     where id = $1`,
    [playerId],
  );
}

export async function searchPlayers(query: string, clubId?: number) {
  const q = `%${query.trim()}%`;
  if (clubId) {
    return sql<PlayerRow>(
      `select * from players
       where (full_name ilike $1 or coalesce(email, '') ilike $1 or phone ilike $1 or coalesce(carnet_number, '') ilike $1)
         and (club_id = $2 or club_id is null or status = 'normal')
       order by full_name
       limit 40`,
      [q, clubId],
    );
  }
  return sql<PlayerRow>(
    `select * from players
     where full_name ilike $1 or coalesce(email, '') ilike $1 or phone ilike $1 or coalesce(carnet_number, '') ilike $1
     order by full_name
     limit 40`,
    [q],
  );
}

export function slugify(value: string) {
  return value
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "")
    .slice(0, 60);
}
