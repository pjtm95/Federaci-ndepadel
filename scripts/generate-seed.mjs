import { writeFile } from "node:fs/promises";

const lines = [];
const q = (value) => {
  if (value === null || value === undefined) return "null";
  if (typeof value === "number") return String(value);
  if (typeof value === "boolean") return value ? "true" : "false";
  return `'${String(value).replaceAll("'", "''")}'`;
};

function insert(table, cols, rows) {
  for (const row of rows) {
    lines.push(
      `insert into ${table} (${cols.join(", ")}) values (${cols.map((c) => q(row[c])).join(", ")});`,
    );
  }
}

const scoresStraight = [
  [6, 3, 6, 4],
  [6, 2, 6, 1],
  [6, 4, 6, 3],
  [7, 5, 6, 4],
  [6, 1, 6, 2],
  [6, 3, 7, 5],
];
const scoresSplit = [
  [6, 4, 3, 6, 10, 7],
  [4, 6, 6, 3, 10, 8],
  [7, 6, 4, 6, 11, 9],
  [6, 7, 6, 2, 10, 6],
  [3, 6, 6, 4, 12, 10],
  [6, 3, 2, 6, 10, 8],
];

function resultFor(index, winnerIsP1) {
  const useTb = index % 3 === 2;
  if (!useTb) {
    const [a, b, c, d] = scoresStraight[index % scoresStraight.length];
    return winnerIsP1
      ? { set1_p1: a, set1_p2: b, set2_p1: c, set2_p2: d, tb_p1: null, tb_p2: null }
      : { set1_p1: b, set1_p2: a, set2_p1: d, set2_p2: c, tb_p1: null, tb_p2: null };
  }
  const [a, b, c, d, e, f] = scoresSplit[index % scoresSplit.length];
  return winnerIsP1
    ? { set1_p1: a, set1_p2: b, set2_p1: c, set2_p2: d, tb_p1: e, tb_p2: f }
    : { set1_p1: b, set1_p2: a, set2_p1: d, set2_p2: c, tb_p1: f, tb_p2: e };
}

const avanzado = [
  ["José Carlos Ochoa", "Andrés Mejía", "Smash Padel", "Tegucigalpa"],
  ["Cristian Banegas", "Luis Fernando Pineda", "Atrium", "Tegucigalpa"],
  ["Mario Roberto Zelaya", "Kevin Andino", "Sportia", "San Pedro Sula"],
  ["Óscar Turcios", "Daniel Fajardo", "Club Hondureño", "Tegucigalpa"],
  ["Ricardo Matamoros", "Jorge Sierra", "Pádel City", "San Pedro Sula"],
  ["Pablo Cáceres", "Fernando Discua", "Altia", "Tegucigalpa"],
  ["Wilmer Alonzo", "Eduardo Turcios", "Smash Padel", "Tegucigalpa"],
  ["Christian Castillo", "José Flores", "Atrium", "Tegucigalpa"],
];
const intermedio = [
  ["Ana Lucía Reyes", "María José Pineda", "Sportia", "Tegucigalpa"],
  ["Diego Cordero", "Rogelio Rivera", "Smash Padel", "Tegucigalpa"],
  ["Paola Echeverría", "Ana Padilla", "Atrium", "Tegucigalpa"],
  ["Fernando Valverde", "Luis Maradiaga", "Club Hondureño", "Tegucigalpa"],
  ["Crista Corrales", "Dixia Mossi", "Pádel City", "San Pedro Sula"],
  ["David Álvarez", "Ferid Jaar", "Altia", "Tegucigalpa"],
  ["Nineth Serrano", "Silvia Vallecillos", "Smash Padel", "Tegucigalpa"],
  ["Abraham Yacamán", "Gerson Castellanos", "Atrium", "San Pedro Sula"],
];
const principiante = [
  ["Lucía Lobo", "Nohelia Euceda", "Sportia", "Tegucigalpa"],
  ["Riley Núñez", "Yeltsin Mejía", "Smash Padel", "Comayagua"],
  ["Susan Medina", "Temis Cáceres", "Atrium", "Tegucigalpa"],
  ["Hugo Zepeda", "José Pinel", "Club Hondureño", "Tegucigalpa"],
  ["Belkis Osorio", "Xiomara Guillén", "Pádel City", "San Pedro Sula"],
  ["Josué Palma", "Wilmer Discua", "Altia", "Tegucigalpa"],
  ["Dulce Tabora", "Tatiana Burgos", "Smash Padel", "Tegucigalpa"],
  ["Mario Mejía", "Luigi Breve", "Atrium", "La Ceiba"],
];

const independenciaAvanzado = [
  ["Cristian Banegas", "Luis Fernando Pineda", "Atrium", "Tegucigalpa"],
  ["José Carlos Ochoa", "Andrés Mejía", "Smash Padel", "Tegucigalpa"],
  ["Ricardo Matamoros", "Jorge Sierra", "Pádel City", "San Pedro Sula"],
  ["Pablo Cáceres", "Fernando Discua", "Altia", "Tegucigalpa"],
];
const independenciaIntermedio = [
  ["Diego Cordero", "Rogelio Rivera", "Smash Padel", "Tegucigalpa"],
  ["David Álvarez", "Ferid Jaar", "Altia", "Tegucigalpa"],
  ["Fernando Valverde", "Luis Maradiaga", "Club Hondureño", "Tegucigalpa"],
  ["Abraham Yacamán", "Gerson Castellanos", "Atrium", "San Pedro Sula"],
];
const independenciaPrincipiante = [
  ["Riley Núñez", "Yeltsin Mejía", "Smash Padel", "Comayagua"],
  ["Hugo Zepeda", "José Pinel", "Club Hondureño", "Tegucigalpa"],
  ["Josué Palma", "Wilmer Discua", "Altia", "Tegucigalpa"],
  ["Mario Mejía", "Luigi Breve", "Atrium", "La Ceiba"],
];

const openPairs = [
  ["avanzado", "José Ramírez", "José Carlos López", "Smash Padel", "Tegucigalpa", "pagado"],
  ["avanzado", "Raúl Banegas", "José Riso", "Atrium", "Tegucigalpa", "pendiente"],
  ["intermedio", "Sarah Serrano", "Sofía Pineda", "Sportia", "Tegucigalpa", "pagado"],
  ["intermedio", "Pablo Tellier", "Jeovany Sosa", "Club Hondureño", "Tegucigalpa", "pagado"],
  ["principiante", "Gloria Cruz", "Sofía Clare", "Altia", "Tegucigalpa", "pendiente"],
  ["principiante", "Nelly Pineda", "Ana Fortín", "Pádel City", "San Pedro Sula", "pagado"],
];

let tournamentId = 1;
let categoryId = 1;
let courtId = 1;
let sponsorId = 1;
let groupId = 1;
let pairId = 1;
let matchId = 1;

const tournaments = [];
const categories = [];
const courts = [];
const sponsors = [];
const groups = [];
const pairs = [];
const matches = [];

function addTournament(row) {
  const id = tournamentId++;
  tournaments.push({ id, ...row });
  return id;
}
function addCategory(row) {
  const id = categoryId++;
  categories.push({ id, ...row });
  return id;
}
function addCourt(row) {
  const id = courtId++;
  courts.push({ id, ...row });
  return id;
}
function addSponsor(row) {
  const id = sponsorId++;
  sponsors.push({ id, ...row });
  return id;
}
function addGroup(row) {
  const id = groupId++;
  groups.push({ id, ...row });
  return id;
}
function addPair(row) {
  const id = pairId++;
  pairs.push({ id, ...row });
  return id;
}
function addMatch(row) {
  const id = matchId++;
  matches.push({
    id,
    group_id: null,
    pair1_id: null,
    pair2_id: null,
    pair1_label: "",
    pair2_label: "",
    set1_p1: null,
    set1_p2: null,
    set2_p1: null,
    set2_p2: null,
    tb_p1: null,
    tb_p2: null,
    winner_pair_id: null,
    status: "scheduled",
    next_match_id: null,
    next_slot: null,
    loser_next_match_id: null,
    loser_next_slot: null,
    court_id: null,
    ...row,
  });
  return id;
}

function phoneFor(n) {
  return `9${String(8000000 + n).slice(0, 7)}`;
}

function seedCategoryDraw({
  tournamentId: tid,
  categoryId: cid,
  roster,
  courtIds,
  dayPlan,
  completeThrough,
  pendingFrom,
}) {
  const gA = addGroup({ tournament_id: tid, category_id: cid, name: "Grupo A", sort_order: 1 });
  const gB = addGroup({ tournament_id: tid, category_id: cid, name: "Grupo B", sort_order: 2 });
  const pairIds = roster.map((p, i) =>
    addPair({
      tournament_id: tid,
      category_id: cid,
      player1_name: p[0],
      player2_name: p[1],
      phone: phoneFor(pairId + 10),
      club: p[2],
      city: p[3],
      notes: "",
      payment_status: "pagado",
      group_id: i < 4 ? gA : gB,
      seed: i + 1,
    }),
  );
  const groupPairs = {
    [gA]: pairIds.slice(0, 4),
    [gB]: pairIds.slice(4, 8),
  };
  const rr = [
    [0, 1],
    [2, 3],
    [0, 2],
    [1, 3],
    [0, 3],
    [1, 2],
  ];
  const groupMatchIds = [];
  let local = 0;
  for (const gid of [gA, gB]) {
    const members = groupPairs[gid];
    rr.forEach(([i, j], idx) => {
      const slot = dayPlan.groups[local] ?? dayPlan.groups[dayPlan.groups.length - 1];
      const p1 = members[i];
      const p2 = members[j];
      const upset = gid === gB && idx === 5;
      const winner = upset ? p2 : i < j ? p1 : p2;
      const scores = resultFor(local + cid, winner === p1);
      const done = local < completeThrough.groups;
      groupMatchIds.push(
        addMatch({
          tournament_id: tid,
          category_id: cid,
          group_id: gid,
          phase: "group",
          round_label: gid === gA ? "Grupo A" : "Grupo B",
          match_order: idx + 1,
          court_id: courtIds[slot.court],
          day_number: slot.day,
          scheduled_time: slot.time,
          pair1_id: p1,
          pair2_id: p2,
          ...(done
            ? { ...scores, winner_pair_id: winner, status: "completed" }
            : { status: local === pendingFrom ? "live" : "scheduled" }),
        }),
      );
      local += 1;
    });
  }

  const qfLabels = [
    ["1° Grupo A", "4° Grupo B"],
    ["2° Grupo A", "3° Grupo B"],
    ["1° Grupo B", "4° Grupo A"],
    ["2° Grupo B", "3° Grupo A"],
  ];
  function groupOrder(gid) {
    const members = groupPairs[gid];
    const stats = Object.fromEntries(
      members.map((id) => [id, { id, wins: 0, gd: 0 }]),
    );
    for (const mid of groupMatchIds) {
      const m = matches.find((row) => row.id === mid);
      if (!m || m.group_id !== gid || m.status !== "completed") continue;
      const games1 = (m.set1_p1 ?? 0) + (m.set2_p1 ?? 0);
      const games2 = (m.set1_p2 ?? 0) + (m.set2_p2 ?? 0);
      stats[m.pair1_id].gd += games1 - games2;
      stats[m.pair2_id].gd += games2 - games1;
      if (m.winner_pair_id === m.pair1_id) stats[m.pair1_id].wins += 1;
      if (m.winner_pair_id === m.pair2_id) stats[m.pair2_id].wins += 1;
    }
    return members
      .slice()
      .sort((a, b) => stats[b].wins - stats[a].wins || stats[b].gd - stats[a].gd || a - b);
  }
  const orderA = groupOrder(gA);
  const orderB = groupOrder(gB);
  const qfPairs = [
    [orderA[0], orderB[3]],
    [orderA[1], orderB[2]],
    [orderB[0], orderA[3]],
    [orderB[1], orderA[2]],
  ];
  const qfIds = [];
  const sfIds = [];
  const finalIdPlaceholder = { id: 0 };
  const thirdIdPlaceholder = { id: 0 };

  for (let i = 0; i < 4; i++) {
    const slot = dayPlan.qf[i];
    qfIds.push(
      addMatch({
        tournament_id: tid,
        category_id: cid,
        phase: "qf",
        round_label: "Cuartos de final",
        match_order: i + 1,
        court_id: courtIds[slot.court],
        day_number: slot.day,
        scheduled_time: slot.time,
        pair1_label: qfLabels[i][0],
        pair2_label: qfLabels[i][1],
      }),
    );
  }
  for (let i = 0; i < 2; i++) {
    const slot = dayPlan.sf[i];
    sfIds.push(
      addMatch({
        tournament_id: tid,
        category_id: cid,
        phase: "sf",
        round_label: "Semifinal",
        match_order: i + 1,
        court_id: courtIds[slot.court],
        day_number: slot.day,
        scheduled_time: slot.time,
        pair1_label: "Ganador CF" + (i * 2 + 1),
        pair2_label: "Ganador CF" + (i * 2 + 2),
      }),
    );
  }
  const finalId = addMatch({
    tournament_id: tid,
    category_id: cid,
    phase: "final",
    round_label: "Final",
    match_order: 1,
    court_id: courtIds[dayPlan.final.court],
    day_number: dayPlan.final.day,
    scheduled_time: dayPlan.final.time,
    pair1_label: "Ganador SF1",
    pair2_label: "Ganador SF2",
  });
  const thirdId = addMatch({
    tournament_id: tid,
    category_id: cid,
    phase: "third",
    round_label: "3er lugar",
    match_order: 1,
    court_id: courtIds[dayPlan.third.court],
    day_number: dayPlan.third.day,
    scheduled_time: dayPlan.third.time,
    pair1_label: "Perdedor SF1",
    pair2_label: "Perdedor SF2",
  });
  finalIdPlaceholder.id = finalId;
  thirdIdPlaceholder.id = thirdId;

  const byId = Object.fromEntries(matches.map((m) => [m.id, m]));
  qfIds.forEach((id, i) => {
    byId[id].next_match_id = sfIds[Math.floor(i / 2)];
    byId[id].next_slot = (i % 2) + 1;
  });
  sfIds.forEach((id, i) => {
    byId[id].next_match_id = finalId;
    byId[id].next_slot = i + 1;
    byId[id].loser_next_match_id = thirdId;
    byId[id].loser_next_slot = i + 1;
  });

  const groupsDone = completeThrough.groups >= 12;
  if (groupsDone) {
    qfIds.forEach((id, i) => {
      byId[id].pair1_id = qfPairs[i][0];
      byId[id].pair2_id = qfPairs[i][1];
    });
  }

  const qfWinners = [];
  const qfLosers = [];
  qfIds.forEach((id, i) => {
    const m = byId[id];
    if (i < completeThrough.qf && m.pair1_id && m.pair2_id) {
      const winner = m.pair1_id;
      const loser = m.pair2_id;
      Object.assign(m, resultFor(i + 20 + cid, true), { winner_pair_id: winner, status: "completed" });
      qfWinners[i] = winner;
      qfLosers[i] = loser;
    }
  });

  if (completeThrough.qf >= 4) {
    byId[sfIds[0]].pair1_id = qfWinners[0];
    byId[sfIds[0]].pair2_id = qfWinners[1];
    byId[sfIds[1]].pair1_id = qfWinners[2];
    byId[sfIds[1]].pair2_id = qfWinners[3];
  } else {
    qfIds.forEach((id, i) => {
      if (qfWinners[i]) {
        const sf = byId[sfIds[Math.floor(i / 2)]];
        if ((i % 2) + 1 === 1) sf.pair1_id = qfWinners[i];
        else sf.pair2_id = qfWinners[i];
      }
    });
  }

  const sfWinners = [];
  const sfLosers = [];
  sfIds.forEach((id, i) => {
    const m = byId[id];
    if (i < completeThrough.sf && m.pair1_id && m.pair2_id) {
      const winner = m.pair1_id;
      const loser = m.pair2_id;
      Object.assign(m, resultFor(i + 40 + cid, true), { winner_pair_id: winner, status: "completed" });
      sfWinners[i] = winner;
      sfLosers[i] = loser;
      byId[finalId][i === 0 ? "pair1_id" : "pair2_id"] = winner;
      byId[thirdId][i === 0 ? "pair1_id" : "pair2_id"] = loser;
    }
  });

  if (completeThrough.final && byId[finalId].pair1_id && byId[finalId].pair2_id) {
    Object.assign(byId[finalId], resultFor(60 + cid, true), {
      winner_pair_id: byId[finalId].pair1_id,
      status: "completed",
    });
  }
  if (completeThrough.third && byId[thirdId].pair1_id && byId[thirdId].pair2_id) {
    Object.assign(byId[thirdId], resultFor(70 + cid, false), {
      winner_pair_id: byId[thirdId].pair2_id,
      status: "completed",
    });
  }

  return { pairIds, groupMatchIds };
}

function seedSmallCompleted({ tournamentId: tid, categoryId: cid, roster, courtIds }) {
  const gA = addGroup({ tournament_id: tid, category_id: cid, name: "Grupo A", sort_order: 1 });
  const pairIds = roster.map((p, i) =>
    addPair({
      tournament_id: tid,
      category_id: cid,
      player1_name: p[0],
      player2_name: p[1],
      phone: phoneFor(200 + pairId),
      club: p[2],
      city: p[3],
      notes: "",
      payment_status: "pagado",
      group_id: gA,
      seed: i + 1,
    }),
  );
  const rr = [
    [0, 1],
    [2, 3],
    [0, 2],
    [1, 3],
    [0, 3],
    [1, 2],
  ];
  rr.forEach(([i, j], idx) => {
    const p1 = pairIds[i];
    const p2 = pairIds[j];
    const winner = i < j ? p1 : p2;
    addMatch({
      tournament_id: tid,
      category_id: cid,
      group_id: gA,
      phase: "group",
      round_label: "Grupo A",
      match_order: idx + 1,
      court_id: courtIds[idx % courtIds.length],
      day_number: idx < 3 ? 1 : 2,
      scheduled_time: ["09:00", "10:15", "11:30", "15:00", "16:15", "17:30"][idx],
      pair1_id: p1,
      pair2_id: p2,
      ...resultFor(idx + cid, winner === p1),
      winner_pair_id: winner,
      status: "completed",
    });
  });
  const sf1 = addMatch({
    tournament_id: tid,
    category_id: cid,
    phase: "sf",
    round_label: "Semifinal",
    match_order: 1,
    court_id: courtIds[0],
    day_number: 2,
    scheduled_time: "18:00",
    pair1_id: pairIds[0],
    pair2_id: pairIds[3],
    pair1_label: "1° Grupo A",
    pair2_label: "4° Grupo A",
    ...resultFor(3, true),
    winner_pair_id: pairIds[0],
    status: "completed",
  });
  const sf2 = addMatch({
    tournament_id: tid,
    category_id: cid,
    phase: "sf",
    round_label: "Semifinal",
    match_order: 2,
    court_id: courtIds[1],
    day_number: 2,
    scheduled_time: "18:00",
    pair1_id: pairIds[1],
    pair2_id: pairIds[2],
    pair1_label: "2° Grupo A",
    pair2_label: "3° Grupo A",
    ...resultFor(4, true),
    winner_pair_id: pairIds[1],
    status: "completed",
  });
  const finalId = addMatch({
    tournament_id: tid,
    category_id: cid,
    phase: "final",
    round_label: "Final",
    match_order: 1,
    court_id: courtIds[0],
    day_number: 2,
    scheduled_time: "19:30",
    pair1_id: pairIds[0],
    pair2_id: pairIds[1],
    pair1_label: "Ganador SF1",
    pair2_label: "Ganador SF2",
    ...resultFor(8, true),
    winner_pair_id: pairIds[0],
    status: "completed",
  });
  const thirdId = addMatch({
    tournament_id: tid,
    category_id: cid,
    phase: "third",
    round_label: "3er lugar",
    match_order: 1,
    court_id: courtIds[1],
    day_number: 2,
    scheduled_time: "19:30",
    pair1_id: pairIds[3],
    pair2_id: pairIds[2],
    pair1_label: "Perdedor SF1",
    pair2_label: "Perdedor SF2",
    ...resultFor(9, false),
    winner_pair_id: pairIds[2],
    status: "completed",
  });
  const byId = Object.fromEntries(matches.map((m) => [m.id, m]));
  byId[sf1].next_match_id = finalId;
  byId[sf1].next_slot = 1;
  byId[sf1].loser_next_match_id = thirdId;
  byId[sf1].loser_next_slot = 1;
  byId[sf2].next_match_id = finalId;
  byId[sf2].next_slot = 2;
  byId[sf2].loser_next_match_id = thirdId;
  byId[sf2].loser_next_slot = 2;
}

const copaId = addTournament({
  slug: "copa-de-campeones-fnph-2026",
  name: "Copa de Campeones FNPH 2026",
  city: "Tegucigalpa",
  venue: "Smash Padel · Tegucigalpa",
  start_date: "2026-12-19",
  end_date: "2026-12-21",
  status: "live",
  featured: true,
  registration_open: false,
  description:
    "La Copa de Campeones reúne a las mejores parejas del país en Avanzado, Intermedio y Principiante. Tres días de pádel, bolsa de premios en lempiras y ranking FNPH.",
});

const independenciaId = addTournament({
  slug: "copa-independencia-fnph-2026",
  name: "Copa Independencia FNPH 2026",
  city: "Tegucigalpa",
  venue: "Atrium Sports · Tegucigalpa",
  start_date: "2026-09-12",
  end_date: "2026-09-13",
  status: "completed",
  featured: false,
  registration_open: false,
  description: "Torneo nacional de septiembre. Resultados oficiales y puntos para el ranking anual FNPH.",
});

const openId = addTournament({
  slug: "open-verano-fnph-2027",
  name: "Open de Verano FNPH 2027",
  city: "San Pedro Sula",
  venue: "Pádel City · San Pedro Sula",
  start_date: "2027-03-13",
  end_date: "2027-03-15",
  status: "upcoming",
  featured: false,
  registration_open: true,
  description: "Inscripciones abiertas para el primer major de 2027. Cupos limitados por categoría.",
});

function addCats(tid, prizes) {
  return {
    avanzado: addCategory({
      tournament_id: tid,
      name: "Avanzado",
      slug: "avanzado",
      sort_order: 1,
      max_pairs: 16,
      prize_first: prizes[0],
      prize_second: prizes[1],
      accent: "lime",
    }),
    intermedio: addCategory({
      tournament_id: tid,
      name: "Intermedio",
      slug: "intermedio",
      sort_order: 2,
      max_pairs: 16,
      prize_first: prizes[2],
      prize_second: prizes[3],
      accent: "teal",
    }),
    principiante: addCategory({
      tournament_id: tid,
      name: "Principiante",
      slug: "principiante",
      sort_order: 3,
      max_pairs: 16,
      prize_first: prizes[4],
      prize_second: prizes[5],
      accent: "navy",
    }),
  };
}

const copaCats = addCats(copaId, [30000, 6000, 12000, 4000, 5000, 1500]);
const indCats = addCats(independenciaId, [20000, 4000, 8000, 2500, 3000, 1000]);
const openCats = addCats(openId, [30000, 5000, 10000, 3000, 4000, 1200]);

const copaCourts = [1, 2, 3, 4].map((n) =>
  addCourt({ tournament_id: copaId, name: `Cancha ${n}`, sort_order: n }),
);
const indCourts = [1, 2].map((n) =>
  addCourt({ tournament_id: independenciaId, name: `Cancha ${n}`, sort_order: n }),
);
[1, 2, 3, 4].forEach((n) => addCourt({ tournament_id: openId, name: `Cancha ${n}`, sort_order: n }));

[
  ["Banco Atlántida", "principal", "#c6f135"],
  ["Diunsa", "principal", "#14b8a6"],
  ["Powerade", "oficial", "#38bdf8"],
  ["Sportia", "oficial", "#34d399"],
  ["Smash Padel", "sede", "#a3e635"],
  ["FNPH", "organizador", "#f8fafc"],
].forEach((s, i) =>
  addSponsor({
    tournament_id: copaId,
    name: s[0],
    tier: s[1],
    accent: s[2],
    sort_order: i + 1,
  }),
);
[
  ["Atrium Sports", "sede", "#14b8a6"],
  ["FNPH", "organizador", "#f8fafc"],
].forEach((s, i) =>
  addSponsor({
    tournament_id: independenciaId,
    name: s[0],
    tier: s[1],
    accent: s[2],
    sort_order: i + 1,
  }),
);
[
  ["Pádel City", "sede", "#c6f135"],
  ["FNPH", "organizador", "#f8fafc"],
].forEach((s, i) =>
  addSponsor({
    tournament_id: openId,
    name: s[0],
    tier: s[1],
    accent: s[2],
    sort_order: i + 1,
  }),
);

const times = ["08:00", "09:15", "10:30", "11:45", "15:00", "16:15", "17:30", "18:45"];
function slots(day, count, startIndex = 0) {
  return Array.from({ length: count }, (_, i) => ({
    day,
    court: (startIndex + i) % 4,
    time: times[(startIndex + i) % times.length],
  }));
}

const avanzadoPlan = {
  groups: [...slots(1, 8, 0), ...slots(2, 4, 0)],
  qf: slots(2, 4, 4),
  sf: [
    { day: 3, court: 0, time: "09:00" },
    { day: 3, court: 1, time: "09:00" },
  ],
  third: { day: 3, court: 0, time: "11:00" },
  final: { day: 3, court: 1, time: "11:00" },
};
const intermedioPlan = {
  groups: [...slots(1, 8, 2), ...slots(2, 4, 1)],
  qf: slots(2, 4, 5),
  sf: [
    { day: 3, court: 2, time: "09:00" },
    { day: 3, court: 3, time: "09:00" },
  ],
  third: { day: 3, court: 2, time: "11:00" },
  final: { day: 3, court: 3, time: "11:00" },
};
const principiantePlan = {
  groups: [...slots(1, 8, 4), ...slots(2, 4, 2)],
  qf: [
    { day: 2, court: 0, time: "18:45" },
    { day: 2, court: 1, time: "18:45" },
    { day: 2, court: 2, time: "18:45" },
    { day: 2, court: 3, time: "18:45" },
  ],
  sf: [
    { day: 3, court: 0, time: "15:00" },
    { day: 3, court: 1, time: "15:00" },
  ],
  third: { day: 3, court: 0, time: "17:00" },
  final: { day: 3, court: 1, time: "17:00" },
};

seedCategoryDraw({
  tournamentId: copaId,
  categoryId: copaCats.avanzado,
  roster: avanzado,
  courtIds: copaCourts,
  dayPlan: avanzadoPlan,
  completeThrough: { groups: 12, qf: 2, sf: 0, final: false, third: false },
  pendingFrom: 99,
});
seedCategoryDraw({
  tournamentId: copaId,
  categoryId: copaCats.intermedio,
  roster: intermedio,
  courtIds: copaCourts,
  dayPlan: intermedioPlan,
  completeThrough: { groups: 12, qf: 4, sf: 2, final: false, third: false },
  pendingFrom: 99,
});
seedCategoryDraw({
  tournamentId: copaId,
  categoryId: copaCats.principiante,
  roster: principiante,
  courtIds: copaCourts,
  dayPlan: principiantePlan,
  completeThrough: { groups: 12, qf: 4, sf: 2, final: true, third: true },
  pendingFrom: 99,
});

seedSmallCompleted({
  tournamentId: independenciaId,
  categoryId: indCats.avanzado,
  roster: independenciaAvanzado,
  courtIds: indCourts,
});
seedSmallCompleted({
  tournamentId: independenciaId,
  categoryId: indCats.intermedio,
  roster: independenciaIntermedio,
  courtIds: indCourts,
});
seedSmallCompleted({
  tournamentId: independenciaId,
  categoryId: indCats.principiante,
  roster: independenciaPrincipiante,
  courtIds: indCourts,
});

const openCatBySlug = openCats;
openPairs.forEach((p, i) => {
  addPair({
    tournament_id: openId,
    category_id: openCatBySlug[p[0]],
    player1_name: p[1],
    player2_name: p[2],
    phone: phoneFor(400 + i),
    club: p[3],
    city: p[4],
    notes: i === 1 ? "Preferimos horario de tarde" : "",
    payment_status: p[5],
    group_id: null,
    seed: null,
  });
});

lines.push("-- FNPH demo seed");
insert(
  "tournaments",
  [
    "id",
    "slug",
    "name",
    "city",
    "venue",
    "start_date",
    "end_date",
    "status",
    "featured",
    "registration_open",
    "description",
  ],
  tournaments,
);
insert(
  "categories",
  [
    "id",
    "tournament_id",
    "name",
    "slug",
    "sort_order",
    "max_pairs",
    "prize_first",
    "prize_second",
    "accent",
  ],
  categories,
);
insert("courts", ["id", "tournament_id", "name", "sort_order"], courts);
insert("sponsors", ["id", "tournament_id", "name", "tier", "accent", "sort_order"], sponsors);
insert("groups", ["id", "tournament_id", "category_id", "name", "sort_order"], groups);
insert(
  "pairs",
  [
    "id",
    "tournament_id",
    "category_id",
    "player1_name",
    "player2_name",
    "phone",
    "club",
    "city",
    "notes",
    "payment_status",
    "group_id",
    "seed",
  ],
  pairs,
);
insert(
  "matches",
  [
    "id",
    "tournament_id",
    "category_id",
    "group_id",
    "phase",
    "round_label",
    "match_order",
    "court_id",
    "day_number",
    "scheduled_time",
    "pair1_id",
    "pair2_id",
    "pair1_label",
    "pair2_label",
    "set1_p1",
    "set1_p2",
    "set2_p1",
    "set2_p2",
    "tb_p1",
    "tb_p2",
    "winner_pair_id",
    "status",
    "next_match_id",
    "next_slot",
    "loser_next_match_id",
    "loser_next_slot",
  ],
  matches,
);

lines.push("select setval('tournaments_id_seq', (select max(id) from tournaments));");
lines.push("select setval('categories_id_seq', (select max(id) from categories));");
lines.push("select setval('courts_id_seq', (select max(id) from courts));");
lines.push("select setval('sponsors_id_seq', (select max(id) from sponsors));");
lines.push("select setval('groups_id_seq', (select max(id) from groups));");
lines.push("select setval('pairs_id_seq', (select max(id) from pairs));");
lines.push("select setval('matches_id_seq', (select max(id) from matches));");

await writeFile(new URL("../migrations/002_seed.sql", import.meta.url), lines.join("\n") + "\n");
console.log(
  `seed written: ${tournaments.length} tournaments, ${pairs.length} pairs, ${matches.length} matches`,
);
