import { sql, sqlOne } from "./db";
import { evaluateScore, parseScore } from "./scoring";
import { computeStandings } from "./standings";
import type { GroupRow, MatchRow, PairRow } from "./types";

export async function saveMatchScore(matchId: number, body: Record<string, unknown>) {
  const parsed = parseScore(body);
  if ("error" in parsed) throw new Error(parsed.error);
  const evaluated = evaluateScore(parsed);
  if ("error" in evaluated) throw new Error(evaluated.error);
  const match = await sqlOne<MatchRow>("select * from matches where id = $1", [matchId]);
  if (!match) throw new Error("Partido no encontrado.");
  if (!match.pair1_id || !match.pair2_id) throw new Error("El partido aún no tiene ambas parejas.");
  const winnerId = evaluated.winner === 1 ? match.pair1_id : match.pair2_id;
  const loserId = evaluated.winner === 1 ? match.pair2_id : match.pair1_id;
  await sql(
    `update matches set
      set1_p1 = $2, set1_p2 = $3, set2_p1 = $4, set2_p2 = $5, tb_p1 = $6, tb_p2 = $7,
      winner_pair_id = $8, status = 'completed'
     where id = $1`,
    [
      matchId,
      parsed.set1_p1,
      parsed.set1_p2,
      parsed.set2_p1,
      parsed.set2_p2,
      parsed.tb_p1,
      parsed.tb_p2,
      winnerId,
    ],
  );
  if (match.next_match_id && match.next_slot) {
    const column = match.next_slot === 1 ? "pair1_id" : "pair2_id";
    await sql(`update matches set ${column} = $2 where id = $1`, [match.next_match_id, winnerId]);
  }
  if (match.loser_next_match_id && match.loser_next_slot) {
    const column = match.loser_next_slot === 1 ? "pair1_id" : "pair2_id";
    await sql(`update matches set ${column} = $2 where id = $1`, [match.loser_next_match_id, loserId]);
  }
  if (match.phase === "group") await syncBracketFromGroups(match.category_id);
}

export async function clearMatchScore(matchId: number) {
  const match = await sqlOne<MatchRow>("select * from matches where id = $1", [matchId]);
  if (!match) throw new Error("Partido no encontrado.");
  await sql(
    `update matches set
      set1_p1 = null, set1_p2 = null, set2_p1 = null, set2_p2 = null, tb_p1 = null, tb_p2 = null,
      winner_pair_id = null, status = 'scheduled'
     where id = $1`,
    [matchId],
  );
  if (match.phase !== "group" && match.next_match_id && match.winner_pair_id) {
    await sql(
      `update matches set
        pair1_id = case when pair1_id = $2 then null else pair1_id end,
        pair2_id = case when pair2_id = $2 then null else pair2_id end
       where id = $1`,
      [match.next_match_id, match.winner_pair_id],
    );
  }
}

export async function generateGroups(categoryId: number) {
  const category = await sqlOne<{ id: number; tournament_id: number }>(
    "select id, tournament_id from categories where id = $1",
    [categoryId],
  );
  if (!category) throw new Error("Categoría no encontrada.");
  const existing = await sql<GroupRow>("select * from groups where category_id = $1", [categoryId]);
  const pairs = await sql<PairRow>(
    "select * from pairs where category_id = $1 order by coalesce(seed, 999), id",
    [categoryId],
  );
  if (pairs.length < 2) throw new Error("Se necesitan al menos 2 parejas.");
  const groups = existing;
  if (groups.length === 0) {
    const groupCount = pairs.length >= 8 ? 2 : 1;
    for (let i = 0; i < groupCount; i++) {
      const created = await sqlOne<GroupRow>(
        "insert into groups (tournament_id, category_id, name, sort_order) values ($1, $2, $3, $4) returning *",
        [category.tournament_id, categoryId, `Grupo ${String.fromCharCode(65 + i)}`, i + 1],
      );
      if (created) groups.push(created);
    }
  }
  for (let i = 0; i < pairs.length; i++) {
    const group = groups[i % groups.length];
    await sql("update pairs set group_id = $2, seed = $3 where id = $1", [pairs[i].id, group.id, i + 1]);
  }
}

export async function generateGroupMatches(categoryId: number) {
  const category = await sqlOne<{ tournament_id: number }>(
    "select tournament_id from categories where id = $1",
    [categoryId],
  );
  if (!category) throw new Error("Categoría no encontrada.");
  const existing = await sqlOne<{ n: string }>(
    "select count(*)::text as n from matches where category_id = $1 and phase = 'group'",
    [categoryId],
  );
  if (Number(existing?.n ?? 0) > 0) throw new Error("Ya hay partidos de grupo. Bórralos antes de regenerar.");
  const groups = await sql<GroupRow>("select * from groups where category_id = $1 order by sort_order", [
    categoryId,
  ]);
  const courts = await sql<{ id: number }>(
    "select id from courts where tournament_id = $1 order by sort_order",
    [category.tournament_id],
  );
  let order = 0;
  for (const group of groups) {
    const members = await sql<PairRow>("select * from pairs where group_id = $1 order by seed, id", [
      group.id,
    ]);
    for (let i = 0; i < members.length; i++) {
      for (let j = i + 1; j < members.length; j++) {
        const court = courts[order % Math.max(courts.length, 1)];
        await sql(
          `insert into matches (
            tournament_id, category_id, group_id, phase, round_label, match_order, court_id,
            day_number, scheduled_time, pair1_id, pair2_id, status
          ) values ($1,$2,$3,'group',$4,$5,$6,$7,$8,$9,$10,'scheduled')`,
          [
            category.tournament_id,
            categoryId,
            group.id,
            group.name,
            order + 1,
            court?.id ?? null,
            order < 8 ? 1 : 2,
            `${String(8 + (order % 8)).padStart(2, "0")}:00`,
            members[i].id,
            members[j].id,
          ],
        );
        order += 1;
      }
    }
  }
}

export async function generateBracket(categoryId: number) {
  const category = await sqlOne<{ tournament_id: number }>(
    "select tournament_id from categories where id = $1",
    [categoryId],
  );
  if (!category) throw new Error("Categoría no encontrada.");
  const existing = await sqlOne<{ n: string }>(
    "select count(*)::text as n from matches where category_id = $1 and phase <> 'group'",
    [categoryId],
  );
  if (Number(existing?.n ?? 0) > 0) {
    await syncBracketFromGroups(categoryId);
    return;
  }
  const courts = await sql<{ id: number }>(
    "select id from courts where tournament_id = $1 order by sort_order",
    [category.tournament_id],
  );
  const groups = await sql<GroupRow>("select * from groups where category_id = $1", [categoryId]);
  const useQf = groups.length >= 2;
  const qfIds: number[] = [];
  if (useQf) {
    const labels = [
      ["1° Grupo A", "4° Grupo B"],
      ["2° Grupo A", "3° Grupo B"],
      ["1° Grupo B", "4° Grupo A"],
      ["2° Grupo B", "3° Grupo A"],
    ];
    for (let i = 0; i < 4; i++) {
      const row = await sqlOne<{ id: number }>(
        `insert into matches (
          tournament_id, category_id, phase, round_label, match_order, court_id, day_number, scheduled_time,
          pair1_label, pair2_label, status
        ) values ($1,$2,'qf','Cuartos de final',$3,$4,2,$5,$6,$7,'scheduled') returning id`,
        [
          category.tournament_id,
          categoryId,
          i + 1,
          courts[i % Math.max(courts.length, 1)]?.id ?? null,
          `${15 + i}:00`,
          labels[i][0],
          labels[i][1],
        ],
      );
      if (row) qfIds.push(row.id);
    }
  }
  const sfIds: number[] = [];
  for (let i = 0; i < 2; i++) {
    const row = await sqlOne<{ id: number }>(
      `insert into matches (
        tournament_id, category_id, phase, round_label, match_order, court_id, day_number, scheduled_time,
        pair1_label, pair2_label, status
      ) values ($1,$2,'sf','Semifinal',$3,$4,3,$5,$6,$7,'scheduled') returning id`,
      [
        category.tournament_id,
        categoryId,
        i + 1,
        courts[i % Math.max(courts.length, 1)]?.id ?? null,
        "09:00",
        useQf ? `Ganador CF${i * 2 + 1}` : `${i === 0 ? "1°" : "2°"} Grupo A`,
        useQf ? `Ganador CF${i * 2 + 2}` : `${i === 0 ? "4°" : "3°"} Grupo A`,
      ],
    );
    if (row) sfIds.push(row.id);
  }
  const final = await sqlOne<{ id: number }>(
    `insert into matches (
      tournament_id, category_id, phase, round_label, match_order, court_id, day_number, scheduled_time,
      pair1_label, pair2_label, status
    ) values ($1,$2,'final','Final',1,$3,3,'11:00','Ganador SF1','Ganador SF2','scheduled') returning id`,
    [category.tournament_id, categoryId, courts[0]?.id ?? null],
  );
  const third = await sqlOne<{ id: number }>(
    `insert into matches (
      tournament_id, category_id, phase, round_label, match_order, court_id, day_number, scheduled_time,
      pair1_label, pair2_label, status
    ) values ($1,$2,'third','3er lugar',1,$3,3,'11:00','Perdedor SF1','Perdedor SF2','scheduled') returning id`,
    [category.tournament_id, categoryId, courts[1]?.id ?? courts[0]?.id ?? null],
  );
  if (useQf) {
    for (let i = 0; i < qfIds.length; i++) {
      await sql("update matches set next_match_id = $2, next_slot = $3 where id = $1", [
        qfIds[i],
        sfIds[Math.floor(i / 2)],
        (i % 2) + 1,
      ]);
    }
  }
  for (let i = 0; i < sfIds.length; i++) {
    await sql(
      "update matches set next_match_id = $2, next_slot = $3, loser_next_match_id = $4, loser_next_slot = $5 where id = $1",
      [sfIds[i], final?.id, i + 1, third?.id, i + 1],
    );
  }
  await syncBracketFromGroups(categoryId);
}

export async function syncBracketFromGroups(categoryId: number) {
  const groups = await sql<GroupRow>(
    "select * from groups where category_id = $1 order by sort_order",
    [categoryId],
  );
  if (groups.length === 0) return;
  const pairs = await sql<PairRow>("select * from pairs where category_id = $1", [categoryId]);
  const matches = await sql<MatchRow>("select * from matches where category_id = $1", [categoryId]);
  const groupMatches = matches.filter((m) => m.phase === "group");
  if (groupMatches.length === 0 || groupMatches.some((m) => m.status !== "completed")) return;
  const knockout = matches.filter((m) => m.phase !== "group");
  if (knockout.some((m) => m.status === "completed")) return;

  const ranked = groups.map((group) =>
    computeStandings(
      pairs.filter((p) => p.group_id === group.id),
      groupMatches.filter((m) => m.group_id === group.id),
      4,
    ),
  );

  const qf = knockout.filter((m) => m.phase === "qf").sort((a, b) => a.match_order - b.match_order);
  if (qf.length === 4 && ranked.length >= 2) {
    const a = ranked[0];
    const b = ranked[1];
    const slots = [
      [a[0]?.pairId, b[3]?.pairId ?? b[1]?.pairId],
      [a[1]?.pairId, b[2]?.pairId ?? b[0]?.pairId],
      [b[0]?.pairId, a[3]?.pairId ?? a[1]?.pairId],
      [b[1]?.pairId, a[2]?.pairId ?? a[0]?.pairId],
    ];
    for (let i = 0; i < 4; i++) {
      await sql("update matches set pair1_id = $2, pair2_id = $3 where id = $1 and status <> 'completed'", [
        qf[i].id,
        slots[i][0] ?? null,
        slots[i][1] ?? null,
      ]);
    }
    return;
  }

  const sf = knockout.filter((m) => m.phase === "sf").sort((a, b) => a.match_order - b.match_order);
  if (sf.length === 2 && ranked[0]?.length >= 4) {
    const a = ranked[0];
    await sql("update matches set pair1_id = $2, pair2_id = $3 where id = $1 and status <> 'completed'", [
      sf[0].id,
      a[0].pairId,
      a[3].pairId,
    ]);
    await sql("update matches set pair1_id = $2, pair2_id = $3 where id = $1 and status <> 'completed'", [
      sf[1].id,
      a[1].pairId,
      a[2].pairId,
    ]);
  }
}
