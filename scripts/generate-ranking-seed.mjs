import { writeFile } from "node:fs/promises";
import { PGlite } from "@electric-sql/pglite";
import { readdir, readFile } from "node:fs/promises";

const db = new PGlite();
const files = (await readdir("migrations")).filter((f) => f.endsWith(".sql") && f < "008").sort();
for (const file of files) {
  await db.exec(await readFile(`migrations/${file}`, "utf8"));
}

const tournaments = (await db.query("select * from tournaments")).rows;
const categories = (await db.query("select * from categories")).rows;
const pairs = (await db.query("select * from pairs")).rows;
const matches = (await db.query("select * from matches")).rows;
const players = (await db.query("select id, full_name from players")).rows;
const catById = new Map(categories.map((c) => [c.id, c]));
const pairById = new Map(pairs.map((p) => [p.id, p]));
const playerByName = new Map(players.map((p) => [String(p.full_name).toLowerCase(), p.id]));

const q = (value) => {
  if (value === null || value === undefined) return "null";
  if (typeof value === "number") return String(value);
  return `'${String(value).replaceAll("'", "''")}'`;
};

const lines = ["-- Suggested starting ledger. Organizer can edit or delete any row."];
let id = 1;

function add(entry) {
  lines.push(
    `insert into ranking_point_entries (id, player_id, player_name, category, tournament_id, match_id, partner_name, opponents, result, points_delta, reason, source) values (${id}, ${q(entry.player_id)}, ${q(entry.player_name)}, ${q(entry.category)}, ${q(entry.tournament_id)}, ${q(entry.match_id)}, ${q(entry.partner_name)}, ${q(entry.opponents)}, ${q(entry.result)}, ${entry.points_delta}, ${q(entry.reason)}, 'suggested');`,
  );
  id += 1;
}

function pairLabel(pair) {
  return `${pair.player1_name} / ${pair.player2_name}`;
}

for (const tournament of tournaments) {
  if (tournament.status === "upcoming") continue;
  const tMatches = matches.filter((m) => m.tournament_id === tournament.id && m.status === "completed");
  for (const match of tMatches) {
    const p1 = pairById.get(match.pair1_id);
    const p2 = pairById.get(match.pair2_id);
    if (!p1 || !p2 || !match.winner_pair_id) continue;
    const category = catById.get(match.category_id)?.name ?? "General";
    const sides = [
      { pair: p1, other: p2, won: match.winner_pair_id === p1.id },
      { pair: p2, other: p1, won: match.winner_pair_id === p2.id },
    ];
    for (const side of sides) {
      const base = side.won ? 20 : 5;
      const phaseBonus =
        match.phase === "final" ? (side.won ? 100 : 40) : match.phase === "sf" ? 15 : match.phase === "qf" ? 10 : 0;
      for (const [player, partner] of [
        [side.pair.player1_name, side.pair.player2_name],
        [side.pair.player2_name, side.pair.player1_name],
      ]) {
        add({
          player_id: playerByName.get(String(player).toLowerCase()) ?? null,
          player_name: player,
          category,
          tournament_id: tournament.id,
          match_id: match.id,
          partner_name: partner,
          opponents: pairLabel(side.other),
          result: side.won ? "Victoria" : "Derrota",
          points_delta: base + phaseBonus,
          reason: `${match.round_label || match.phase} · ${tournament.name}`,
        });
      }
    }
  }
}

lines.push(`select setval('ranking_point_entries_id_seq', (select max(id) from ranking_point_entries));`);
await writeFile("migrations/008_seed_ranking_points.sql", lines.join("\n") + "\n");
console.log(`wrote ${id - 1} ranking entries`);
await db.close();
