import { readFile, writeFile } from "node:fs/promises";

const source = JSON.parse(await readFile(new URL("../data/torneos_whatsapp_todos.json", import.meta.url), "utf8"));

const kiaChampions = {
  "1era Cat Masculino": ["Raúl Banegas", "José Riso"],
  "2da Cat Masculino": ["Dowal Cedeño", "Mario Cedeño"],
  "3era Cat Masculino": ["Luis Geromini", "Rafael Abadie"],
  "1era Cat Femenino": ["Gloria Cruz", "Sofia Clare"],
  "2da Cat Femenino": ["Sarah Serrano", "Cristine Morales"],
  "3era Cat Femenino": ["Lucia Lobo", "Dixia Mossi"],
  "+40 Cat Masculino": ["Oscar Torlacoff", "Omar Montaldo"],
};

function q(value) {
  if (value == null || value === "") return "''";
  return `'${String(value).replace(/'/g, "''")}'`;
}

function qn(value) {
  if (value == null || value === "") return "null";
  return q(value);
}

function slugify(value) {
  return String(value)
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "")
    .slice(0, 60) || "categoria";
}

function pairLabel(players) {
  if (!Array.isArray(players) || players.length === 0) return "";
  return players.map((name) => String(name).trim()).filter(Boolean).join(" / ");
}

function samePair(players, expected) {
  if (!Array.isArray(players) || players.length !== expected.length) return false;
  const left = players.map(norm).sort().join("|");
  const right = expected.map(norm).sort().join("|");
  return left === right;
}

function norm(name) {
  return String(name)
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .trim()
    .replace(/\s+/g, " ")
    .toLowerCase();
}

function isTeam(label) {
  return /^equipo\b/i.test(label.trim());
}

function peopleFromLabel(label) {
  if (!label || isTeam(label)) return [];
  return label.split("/").map((part) => part.trim()).filter(Boolean);
}

function rankingCategory(tournament, category) {
  const official = tournament.categories || [];
  if (official.includes(category)) return category;
  return official.length === 1 ? official[0] : "General";
}

const accents = ["lime", "teal", "navy"];
const lines = ["-- Generated from data/torneos_whatsapp_todos.json. Do not invent missing scores."];
const ranking = [];
const players = new Map();

function rememberPlayer(name, category, city) {
  const clean = String(name || "").trim();
  if (!clean || isTeam(clean)) return;
  const key = norm(clean);
  if (!players.has(key)) players.set(key, { name: clean, category: category || "General", city: city || "" });
}

function addRanking(player, partner, opponents, category, slug, points, reason) {
  if (!player || isTeam(player)) return;
  ranking.push({ player, partner, opponents, category, slug, points, reason });
}

for (const tournament of source.tournaments) {
  const start = tournament.start_date || tournament.end_date;
  const end = tournament.end_date || tournament.start_date;
  if (!start || !end) throw new Error(`Missing dates for ${tournament.id}`);
  const status = tournament.status === "reprogramado" ? "postponed" : "completed";
  const scope = tournament.scope === "internacional" ? "internacional" : "nacional";
  const links = Array.isArray(tournament.links) ? tournament.links : [];
  const firstUrl = links.find((link) => link?.url)?.url || "";
  const description = [tournament.dates_text, tournament.format, tournament.notes].filter(Boolean).join(" ");
  const purse = Number.isFinite(tournament.prize_purse_total_cash_hnl) ? tournament.prize_purse_total_cash_hnl : null;

  lines.push(`insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  ${q(tournament.id)}, ${q(tournament.name)}, ${q(tournament.city || "Honduras")}, ${q(tournament.club_venue || tournament.organizer || "")},
  ${q(start)}, ${q(end)}, ${q(status)}, false, false, ${q(description)},
  ${q(scope)}, ${q(tournament.country || "Honduras")}, 'HNL', ${q(firstUrl)}, false,
  ${q(tournament.dates_text || "")}, ${q(tournament.prize_purse_notes || "")}, ${purse == null ? "null" : purse},
  ${q(tournament.format || "")}, ${q(tournament.organizer || "")}, true
) on conflict (slug) do nothing;`);

  const categories = [];
  const seen = new Set();
  const pushCategory = (name) => {
    const clean = String(name || "").trim();
    if (!clean || categories.some((category) => category.name === clean)) return;
    let slug = slugify(clean);
    let n = 2;
    while (seen.has(slug)) slug = `${slugify(clean)}-${n++}`;
    seen.add(slug);
    categories.push({ name: clean, slug });
  };
  for (const name of tournament.categories || []) pushCategory(name);
  for (const row of tournament.prizes_by_category || []) pushCategory(row.category);
  for (const row of tournament.podiums || []) pushCategory(row.category);
  for (const row of tournament.finals_matchups || []) pushCategory(row.category);
  for (const row of tournament.other_notable_matchups || []) pushCategory(row.category);

  const prizeByName = new Map((tournament.prizes_by_category || []).map((row) => [row.category, row]));
  categories.forEach((category, index) => {
    const prize = prizeByName.get(category.name) || {};
    const first = Number(prize.first_place_cash_hnl || 0);
    const second = Number(prize.second_place_cash_hnl || 0);
    lines.push(`insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, ${q(category.name)}, ${q(category.slug)}, ${index + 1}, 32, ${first}, ${second}, ${q(accents[index % accents.length])}
from tournaments where slug = ${q(tournament.id)}
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = ${q(tournament.id)} and c.slug = ${q(category.slug)}
  );`);
  });

  for (const sponsor of tournament.sponsors || []) {
    lines.push(`insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, ${q(sponsor)}, 'oficial', '#14b8a6', 1 from tournaments where slug = ${q(tournament.id)}
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = ${q(tournament.id)} and s.name = ${q(sponsor)}
  );`);
  }

  links.forEach((link, index) => {
    if (!link?.url) return;
    lines.push(`insert into tournament_links (tournament_id, label, url, sort_order)
select id, ${q(link.label || "Enlace")}, ${q(link.url)}, ${index + 1}
from tournaments where slug = ${q(tournament.id)}
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = ${q(tournament.id)} and l.url = ${q(link.url)}
  );`);
  });

  let order = 1;
  const resultRows = [];
  const addResult = (row) => {
    resultRows.push({ ...row, sort_order: order++ });
  };

  for (const podium of tournament.podiums || []) {
    const champion = pairLabel(podium.champion);
    const runner = pairLabel(podium.runner_up);
    const third = pairLabel(podium.third_place);
    if (champion) {
      addResult({
        category: podium.category,
        round_label: "Podio",
        place: "campeon",
        pair_label: champion,
        opponent_label: runner,
        score_text: "",
        result_status: "verificado",
        notes: "Campeón verificado. Marcador no publicado en el archivo.",
      });
      for (const player of peopleFromLabel(champion)) {
        rememberPlayer(player, podium.category, tournament.city);
        addRanking(player, peopleFromLabel(champion).find((name) => name !== player) || "", runner, rankingCategory(tournament, podium.category), tournament.id, 100, "Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH");
      }
    } else if (runner || third) {
      addResult({
        category: podium.category,
        round_label: "Podio",
        place: "campeon",
        pair_label: "Por confirmar",
        opponent_label: "",
        score_text: "",
        result_status: "por_confirmar",
        notes: "El campeón no quedó escrito en el archivo verificado.",
      });
    }
    if (runner) {
      addResult({
        category: podium.category,
        round_label: "Podio",
        place: "subcampeon",
        pair_label: runner,
        opponent_label: champion,
        score_text: "",
        result_status: "verificado",
        notes: "Subcampeón verificado. Marcador no publicado en el archivo.",
      });
      for (const player of peopleFromLabel(runner)) {
        rememberPlayer(player, podium.category, tournament.city);
        addRanking(player, peopleFromLabel(runner).find((name) => name !== player) || "", champion, rankingCategory(tournament, podium.category), tournament.id, 60, "Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH");
      }
    }
    if (third) {
      addResult({
        category: podium.category,
        round_label: "Podio",
        place: "tercero",
        pair_label: third,
        opponent_label: "",
        score_text: "",
        result_status: "verificado",
        notes: "Tercer lugar verificado.",
      });
      for (const player of peopleFromLabel(third)) {
        rememberPlayer(player, podium.category, tournament.city);
        addRanking(player, peopleFromLabel(third).find((name) => name !== player) || "", "", rankingCategory(tournament, podium.category), tournament.id, 40, "Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH");
      }
    }
  }

  for (const final of tournament.finals_matchups || []) {
    const a = pairLabel(final.pair_a);
    const b = pairLabel(final.pair_b);
    const championNames = tournament.id === "kia-hybrid-padel-cup-2026" ? kiaChampions[final.category] : null;
    const aWins = championNames && samePair(final.pair_a, championNames);
    const bWins = championNames && samePair(final.pair_b, championNames);
    if (aWins || bWins) {
      const champion = aWins ? a : b;
      const runner = aWins ? b : a;
      addResult({
        category: final.category,
        round_label: final.round || "Final",
        place: "campeon",
        pair_label: champion,
        opponent_label: runner,
        score_text: "",
        result_status: "verificado",
        match_date: final.date,
        court: final.court || "",
        notes: "Campeón verificado. Resultado por confirmar: el marcador no fue publicado.",
      });
      addResult({
        category: final.category,
        round_label: final.round || "Final",
        place: "subcampeon",
        pair_label: runner,
        opponent_label: champion,
        score_text: "",
        result_status: "verificado",
        match_date: final.date,
        court: final.court || "",
        notes: "Finalista verificado. Resultado por confirmar: el marcador no fue publicado.",
      });
      for (const player of peopleFromLabel(champion)) {
        rememberPlayer(player, final.category, tournament.city);
        addRanking(player, peopleFromLabel(champion).find((name) => name !== player) || "", runner, rankingCategory(tournament, final.category), tournament.id, 100, "Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH");
      }
      for (const player of peopleFromLabel(runner)) {
        rememberPlayer(player, final.category, tournament.city);
        addRanking(player, peopleFromLabel(runner).find((name) => name !== player) || "", champion, rankingCategory(tournament, final.category), tournament.id, 60, "Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH");
      }
    } else {
      addResult({
        category: final.category,
        round_label: final.round || "Final",
        place: "finalistas",
        pair_label: a,
        opponent_label: b,
        score_text: "",
        result_status: "por_confirmar",
        match_date: final.date,
        court: [final.court, final.time].filter(Boolean).join(" · "),
        notes: "Finalistas verificados. Resultado por confirmar.",
      });
      for (const player of [...peopleFromLabel(a), ...peopleFromLabel(b)]) {
        rememberPlayer(player, final.category, tournament.city);
        const partnerPool = peopleFromLabel(a).includes(player) ? peopleFromLabel(a) : peopleFromLabel(b);
        const opponents = peopleFromLabel(a).includes(player) ? b : a;
        addRanking(
          player,
          partnerPool.find((name) => name !== player) || "",
          opponents,
          rankingCategory(tournament, final.category),
          tournament.id,
          0,
          "Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH",
        );
      }
    }
  }

  for (const match of tournament.other_notable_matchups || []) {
    addResult({
      category: match.category,
      round_label: match.round || "Partido",
      place: "",
      pair_label: pairLabel(match.pair_a),
      opponent_label: pairLabel(match.pair_b),
      score_text: "",
      result_status: "por_confirmar",
      match_date: match.date,
      court: [match.court, match.time].filter(Boolean).join(" · "),
      notes: "Cruce verificado. Resultado por confirmar.",
    });
    for (const player of [...(match.pair_a || []), ...(match.pair_b || [])]) {
      rememberPlayer(player, match.category, tournament.city);
    }
  }

  for (const row of resultRows) {
    lines.push(`insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, ${q(row.category)}, ${q(row.round_label)}, ${q(row.place)}, ${q(row.pair_label)}, ${q(row.opponent_label)},
  ${q(row.score_text)}, ${q(row.result_status)}, ${qn(row.match_date)}, ${q(row.court || "")}, ${q(row.notes || "")}, ${row.sort_order}
from tournaments where slug = ${q(tournament.id)}
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = ${q(tournament.id)} and r.sort_order = ${row.sort_order}
  );`);
  }

  const pairSeen = new Set();
  const addPair = (categoryName, label) => {
    const names = peopleFromLabel(label);
    if (names.length < 2) return;
    const category = categories.find((item) => item.name === categoryName);
    if (!category) return;
    const key = `${category.slug}|${names.map(norm).sort().join("|")}`;
    if (pairSeen.has(key)) return;
    pairSeen.add(key);
    lines.push(`insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, ${q(names[0])}, ${q(names[1])}, ${q(tournament.club_venue || "")}, ${q(tournament.city || "")}, 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = ${q(category.slug)}
where t.slug = ${q(tournament.id)}
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = ${q(names[0])} and p.player2_name = ${q(names[1])}
  );`);
  };
  for (const podium of tournament.podiums || []) {
    addPair(podium.category, pairLabel(podium.champion));
    addPair(podium.category, pairLabel(podium.runner_up));
    addPair(podium.category, pairLabel(podium.third_place));
  }
  for (const final of tournament.finals_matchups || []) {
    addPair(final.category, pairLabel(final.pair_a));
    addPair(final.category, pairLabel(final.pair_b));
  }
}

for (const player of players.values()) {
  lines.push(`insert into players (full_name, city, category, status)
select ${q(player.name)}, ${q(player.city)}, ${q(player.category)}, 'normal'
where not exists (select 1 from players where lower(full_name) = lower(${q(player.name)}));`);
}

for (const entry of ranking) {
  lines.push(`insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, ${q(entry.player)}, ${q(entry.category)}, t.id, ${q(entry.partner)}, ${q(entry.opponents)}, 'Ajuste', ${entry.points}, ${q(entry.reason)}, 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower(${q(entry.player)})
where t.slug = ${q(entry.slug)}
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower(${q(entry.player)})
      and e.category = ${q(entry.category)} and e.source = 'inicial'
  );`);
}

lines.push("select setval('tournaments_id_seq', (select max(id) from tournaments));");
lines.push("select setval('players_id_seq', (select max(id) from players));");
lines.push("select setval('clubs_id_seq', (select max(id) from clubs));");

await writeFile(new URL("../migrations/010_seed_archive.sql", import.meta.url), `${lines.join("\n")}\n`);
console.log(`archive seed: ${source.tournaments.length} tournaments, ${players.size} players, ${ranking.length} ranking rows`);
