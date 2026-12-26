-- Generated from data/torneos_whatsapp_todos.json. Do not invent missing scores.
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'kia-hybrid-padel-cup-2026', 'KIA Hybrid Padel Cup (Copa Kia 2026)', 'Tegucigalpa', 'Smash Padel Club',
  '2026-12-11', '2026-12-20', 'completed', false, false, '11–20 de diciembre de 2026 (10 días; Finales domingo 20 de diciembre) Fase de grupos + eliminatoria directa (desde 4tos de final: 2 de 3 sets completos con Starpoint) Los resultados/marcadores finales de los partidos del domingo 20 de diciembre no fueron publicados en texto dentro del chat exportado; sí constan todos los finalistas y premios oficiales.',
  'nacional', 'Honduras', 'HNL', 'https://www.instagram.com/p/DhOADfnHbik/?hvrq=OGYwMWF5ZXdpZGE5', false,
  '11–20 de diciembre de 2026 (10 días; Finales domingo 20 de diciembre)', 'L 68,000 en efectivo (L 44,500 a 1ros lugares + L 23,500 a 2dos lugares) + L 4,000 en Club Credits (CC) para 2dos lugares de 3era/4ta/+40 Masc y 3era Fem + premios en especies de co-patrocinadores + rifa estadía 3 días/2 noches en Casa Heru, Indura.', 68000,
  'Fase de grupos + eliminatoria directa (desde 4tos de final: 2 de 3 sets completos con Starpoint)', 'Smash Padel Club', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '1era Cat Masculino', '1era-cat-masculino', 1, 32, 12000, 6000, 'lime'
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and c.slug = '1era-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '2da Cat Masculino', '2da-cat-masculino', 2, 32, 7000, 3500, 'teal'
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and c.slug = '2da-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '3era Cat Masculino', '3era-cat-masculino', 3, 32, 4000, 2000, 'navy'
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and c.slug = '3era-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '4ta Cat Masculino', '4ta-cat-masculino', 4, 32, 3000, 1500, 'lime'
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and c.slug = '4ta-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '+40 Cat Masculino', '40-cat-masculino', 5, 32, 3000, 1500, 'teal'
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and c.slug = '40-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '1era Cat Femenino', '1era-cat-femenino', 6, 32, 8000, 4000, 'navy'
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and c.slug = '1era-cat-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '2da Cat Femenino', '2da-cat-femenino', 7, 32, 4500, 3000, 'lime'
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and c.slug = '2da-cat-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '3era Cat Femenino', '3era-cat-femenino', 8, 32, 3000, 2000, 'teal'
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and c.slug = '3era-cat-femenino'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'KIA', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'KIA'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'AFP Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'AFP Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Banco Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Banco Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Leasing Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Leasing Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Subway', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Subway'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Bullpadel', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Bullpadel'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Padel Gear', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Padel Gear'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Nutrispot', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Nutrispot'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Therafit', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Therafit'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Casa Heru', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Casa Heru'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Gel Azul', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Gel Azul'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Cerveza Escorial', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Cerveza Escorial'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Estrella Galicia', 'oficial', '#14b8a6', 1 from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and s.name = 'Estrella Galicia'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram Post', 'https://www.instagram.com/p/DhOADfnHbik/?hvrq=OGYwMWF5ZXdpZGE5', 1
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and l.url = 'https://www.instagram.com/p/DhOADfnHbik/?hvrq=OGYwMWF5ZXdpZGE5'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Galería de fotos (Google Drive)', 'https://drive.google.com/drive/folders/1mJ2xS6yVMDBAlqG_Z-Durl5E50fdza9a', 2
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and l.url = 'https://drive.google.com/drive/folders/1mJ2xS6yVMDBAlqG_Z-Durl5E50fdza9a'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Masculino', 'Final', 'campeon', 'Raúl Banegas / José Riso', 'Pablo Tellier / Jeovany Sosa',
  '', 'verificado', '2026-12-20', 'KIA', 'Campeón verificado. Resultado por confirmar: el marcador no fue publicado.', 1
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Masculino', 'Final', 'subcampeon', 'Pablo Tellier / Jeovany Sosa', 'Raúl Banegas / José Riso',
  '', 'verificado', '2026-12-20', 'KIA', 'Finalista verificado. Resultado por confirmar: el marcador no fue publicado.', 2
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 2
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Masculino', 'Final', 'campeon', 'Dowal Cedeño / Mario Cedeño', 'Fernando Claros / Luis Geromini',
  '', 'verificado', '2026-12-20', 'Banco Atlántida', 'Campeón verificado. Resultado por confirmar: el marcador no fue publicado.', 3
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 3
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Masculino', 'Final', 'subcampeon', 'Fernando Claros / Luis Geromini', 'Dowal Cedeño / Mario Cedeño',
  '', 'verificado', '2026-12-20', 'Banco Atlántida', 'Finalista verificado. Resultado por confirmar: el marcador no fue publicado.', 4
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 4
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Masculino', 'Final', 'campeon', 'Luis Geromini / Rafael Abadie', 'David Rivas / Nick Hernandez',
  '', 'verificado', '2026-12-20', 'Banco Atlántida', 'Campeón verificado. Resultado por confirmar: el marcador no fue publicado.', 5
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 5
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Masculino', 'Final', 'subcampeon', 'David Rivas / Nick Hernandez', 'Luis Geromini / Rafael Abadie',
  '', 'verificado', '2026-12-20', 'Banco Atlántida', 'Finalista verificado. Resultado por confirmar: el marcador no fue publicado.', 6
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 6
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '4ta Cat Masculino', 'Final', 'finalistas', 'Pavel Baquis / Juan Pablo Franco', 'Flavio Idiaquez / Carlos Burgos',
  '', 'por_confirmar', '2026-12-20', 'AFP Atlántida · Turno 2', 'Finalistas verificados. Resultado por confirmar.', 7
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 7
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '+40 Cat Masculino', 'Final', 'campeon', 'Oscar Torlacoff / Omar Montaldo', 'Alberto Lainez / Mario Cedeño',
  '', 'verificado', '2026-12-20', 'Banco Atlántida', 'Campeón verificado. Resultado por confirmar: el marcador no fue publicado.', 8
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 8
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '+40 Cat Masculino', 'Final', 'subcampeon', 'Alberto Lainez / Mario Cedeño', 'Oscar Torlacoff / Omar Montaldo',
  '', 'verificado', '2026-12-20', 'Banco Atlántida', 'Finalista verificado. Resultado por confirmar: el marcador no fue publicado.', 9
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 9
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Femenino', 'Final', 'campeon', 'Gloria Cruz / Sofia Clare', 'Pamela Sierra / Ana Fortin',
  '', 'verificado', '2026-12-20', 'KIA', 'Campeón verificado. Resultado por confirmar: el marcador no fue publicado.', 10
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 10
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Femenino', 'Final', 'subcampeon', 'Pamela Sierra / Ana Fortin', 'Gloria Cruz / Sofia Clare',
  '', 'verificado', '2026-12-20', 'KIA', 'Finalista verificado. Resultado por confirmar: el marcador no fue publicado.', 11
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 11
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Femenino', 'Final', 'campeon', 'Sarah Serrano / Cristine Morales', 'Belkis Osorio / Xiomara Guillen',
  '', 'verificado', '2026-12-20', 'KIA', 'Campeón verificado. Resultado por confirmar: el marcador no fue publicado.', 12
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 12
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Femenino', 'Final', 'subcampeon', 'Belkis Osorio / Xiomara Guillen', 'Sarah Serrano / Cristine Morales',
  '', 'verificado', '2026-12-20', 'KIA', 'Finalista verificado. Resultado por confirmar: el marcador no fue publicado.', 13
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 13
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Femenino', 'Final', 'campeon', 'Lucia Lobo / Dixia Mossi', 'Anabella Juarez / Antonella Juarez',
  '', 'verificado', '2026-12-20', 'AFP Atlántida', 'Campeón verificado. Resultado por confirmar: el marcador no fue publicado.', 14
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 14
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Femenino', 'Final', 'subcampeon', 'Anabella Juarez / Antonella Juarez', 'Lucia Lobo / Dixia Mossi',
  '', 'verificado', '2026-12-20', 'AFP Atlántida', 'Finalista verificado. Resultado por confirmar: el marcador no fue publicado.', 15
from tournaments where slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'kia-hybrid-padel-cup-2026' and r.sort_order = 15
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Raúl Banegas', 'José Riso', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Raúl Banegas' and p.player2_name = 'José Riso'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Pablo Tellier', 'Jeovany Sosa', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Pablo Tellier' and p.player2_name = 'Jeovany Sosa'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Dowal Cedeño', 'Mario Cedeño', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Dowal Cedeño' and p.player2_name = 'Mario Cedeño'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Fernando Claros', 'Luis Geromini', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Fernando Claros' and p.player2_name = 'Luis Geromini'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'David Rivas', 'Nick Hernandez', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'David Rivas' and p.player2_name = 'Nick Hernandez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Luis Geromini', 'Rafael Abadie', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Luis Geromini' and p.player2_name = 'Rafael Abadie'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Pavel Baquis', 'Juan Pablo Franco', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '4ta-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Pavel Baquis' and p.player2_name = 'Juan Pablo Franco'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Flavio Idiaquez', 'Carlos Burgos', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '4ta-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Flavio Idiaquez' and p.player2_name = 'Carlos Burgos'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Oscar Torlacoff', 'Omar Montaldo', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '40-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Oscar Torlacoff' and p.player2_name = 'Omar Montaldo'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Alberto Lainez', 'Mario Cedeño', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '40-cat-masculino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Alberto Lainez' and p.player2_name = 'Mario Cedeño'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Gloria Cruz', 'Sofia Clare', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-femenino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Gloria Cruz' and p.player2_name = 'Sofia Clare'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Pamela Sierra', 'Ana Fortin', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-femenino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Pamela Sierra' and p.player2_name = 'Ana Fortin'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Sarah Serrano', 'Cristine Morales', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-femenino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Sarah Serrano' and p.player2_name = 'Cristine Morales'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Belkis Osorio', 'Xiomara Guillen', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-femenino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Belkis Osorio' and p.player2_name = 'Xiomara Guillen'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Anabella Juarez', 'Antonella Juarez', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-femenino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Anabella Juarez' and p.player2_name = 'Antonella Juarez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Lucia Lobo', 'Dixia Mossi', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-femenino'
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Lucia Lobo' and p.player2_name = 'Dixia Mossi'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-liga-men-sula-pro-2026', 'Liga PCH Men 2026 – Sula Pro (1ra Edición)', 'Tegucigalpa', 'Padel Club Honduras (Cancha Ficohsa)',
  '2026-10-19', '2026-12-05', 'completed', false, false, 'Octubre – 5 de diciembre de 2026 (Semifinales 3 dic; Grandes Finales sábado 5 de diciembre) Liga masculina por parejas (hasta 15 cupos por categoría, sin restricción de sumatoria de puntos) Cuenta con dashboard web de resultados y cuadros (ligapchmen.netlify.app).',
  'nacional', 'Honduras', 'HNL', 'https://ligapchmen.netlify.app', false,
  'Octubre – 5 de diciembre de 2026 (Semifinales 3 dic; Grandes Finales sábado 5 de diciembre)', 'Premios publicados en Instagram', null,
  'Liga masculina por parejas (hasta 15 cupos por categoría, sin restricción de sumatoria de puntos)', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '1era Masculino', '1era-masculino', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and c.slug = '1era-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '2da Masculino', '2da-masculino', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and c.slug = '2da-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '3era Masculino', '3era-masculino', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and c.slug = '3era-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '4ta Masculino', '4ta-masculino', 4, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and c.slug = '4ta-masculino'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Sula Pro', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and s.name = 'Sula Pro'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Ron Flor de Caña', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and s.name = 'Ron Flor de Caña'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Bullpadel', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and s.name = 'Bullpadel'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Paulaner', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and s.name = 'Paulaner'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Beer Box', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and s.name = 'Beer Box'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Ficohsa', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and s.name = 'Ficohsa'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Resultados y Cuadros (Web App)', 'https://ligapchmen.netlify.app', 1
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and l.url = 'https://ligapchmen.netlify.app'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/liga-pch-men', 2
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/liga-pch-men'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram Finales', 'https://www.instagram.com/p/DgkiRWsEZQD/?jplx=MWF4bHpweWN0bWM2bA==', 3
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and l.url = 'https://www.instagram.com/p/DgkiRWsEZQD/?jplx=MWF4bHpweWN0bWM2bA=='
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Masculino', 'Final', 'finalistas', 'José Riso / Raúl Banegas', 'Gabriel Zuniga / Darwin Fajardo',
  '', 'por_confirmar', '2026-12-05', 'Ficohsa · 4:00 PM', 'Finalistas verificados. Resultado por confirmar.', 1
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Masculino', 'Final', 'finalistas', 'Luis Maradiaga / Douglas Sierra', 'Raúl Suazo / Josué Palma',
  '', 'por_confirmar', '2026-12-05', 'Ficohsa · 6:00 PM', 'Finalistas verificados. Resultado por confirmar.', 2
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and r.sort_order = 2
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Masculino', 'Final', 'finalistas', 'Leo Gutiérrez / Javi Lacayo', 'David Rivas / Luis Geromini',
  '', 'por_confirmar', '2026-12-05', 'Ficohsa · 2:00 PM', 'Finalistas verificados. Resultado por confirmar.', 3
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and r.sort_order = 3
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '4ta Masculino', 'Final', 'finalistas', 'Josué Parada / Pavel Baquis', 'Flavio Idiáquez / Carlos Burgos',
  '', 'por_confirmar', '2026-12-05', 'Ficohsa · 12:30 PM', 'Finalistas verificados. Resultado por confirmar.', 4
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and r.sort_order = 4
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Masculino', 'Semifinal', '', 'Gabriel Zuniga / Darwin Fajardo', 'Josué Palma / Geova Sosa',
  '', 'por_confirmar', '2026-12-03', 'Ficohsa · 1:00 PM', 'Cruce verificado. Resultado por confirmar.', 5
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and r.sort_order = 5
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Masculino', 'Semifinal', '', 'José Riso / Raúl Banegas', 'Alejandro Varela / Franklin García',
  '', 'por_confirmar', '2026-12-03', 'Ficohsa · 9:00 PM', 'Cruce verificado. Resultado por confirmar.', 6
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and r.sort_order = 6
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Masculino', 'Semifinal', '', 'Raúl Suazo / Josué Palma', 'Juan Carlos Murillo / Antonio Álvarez',
  '', 'por_confirmar', '2026-12-03', 'Ficohsa · 6:00 PM', 'Cruce verificado. Resultado por confirmar.', 7
from tournaments where slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-men-sula-pro-2026' and r.sort_order = 7
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'José Riso', 'Raúl Banegas', 'Padel Club Honduras (Cancha Ficohsa)', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-masculino'
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'José Riso' and p.player2_name = 'Raúl Banegas'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Gabriel Zuniga', 'Darwin Fajardo', 'Padel Club Honduras (Cancha Ficohsa)', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-masculino'
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Gabriel Zuniga' and p.player2_name = 'Darwin Fajardo'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Luis Maradiaga', 'Douglas Sierra', 'Padel Club Honduras (Cancha Ficohsa)', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-masculino'
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Luis Maradiaga' and p.player2_name = 'Douglas Sierra'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Raúl Suazo', 'Josué Palma', 'Padel Club Honduras (Cancha Ficohsa)', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-masculino'
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Raúl Suazo' and p.player2_name = 'Josué Palma'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Leo Gutiérrez', 'Javi Lacayo', 'Padel Club Honduras (Cancha Ficohsa)', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-masculino'
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Leo Gutiérrez' and p.player2_name = 'Javi Lacayo'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'David Rivas', 'Luis Geromini', 'Padel Club Honduras (Cancha Ficohsa)', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-masculino'
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'David Rivas' and p.player2_name = 'Luis Geromini'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Josué Parada', 'Pavel Baquis', 'Padel Club Honduras (Cancha Ficohsa)', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '4ta-masculino'
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Josué Parada' and p.player2_name = 'Pavel Baquis'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Flavio Idiáquez', 'Carlos Burgos', 'Padel Club Honduras (Cancha Ficohsa)', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '4ta-masculino'
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Flavio Idiáquez' and p.player2_name = 'Carlos Burgos'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-toyota-team-battle-2026', 'Toyota Team Battle 2026', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-11-13', '2026-11-22', 'completed', false, false, '13–22 de noviembre de 2026 (Draft Night 11 nov; Semifinales 21 nov; Finales domingo 22 nov) Torneo por equipos (Élite con Draft en vivo por capitanes; Challenger equipos armados de 6 jugadores) Último torneo grande del año 2026 en Padel Club Honduras.',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/toyota-team-battle', false,
  '13–22 de noviembre de 2026 (Draft Night 11 nov; Semifinales 21 nov; Finales domingo 22 nov)', '', null,
  'Torneo por equipos (Élite con Draft en vivo por capitanes; Challenger equipos armados de 6 jugadores)', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Élite Masculino', 'elite-masculino', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-toyota-team-battle-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-toyota-team-battle-2026' and c.slug = 'elite-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Élite Femenino', 'elite-femenino', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-toyota-team-battle-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-toyota-team-battle-2026' and c.slug = 'elite-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Challenger Masculino', 'challenger-masculino', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-toyota-team-battle-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-toyota-team-battle-2026' and c.slug = 'challenger-masculino'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Toyota', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-toyota-team-battle-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-toyota-team-battle-2026' and s.name = 'Toyota'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/toyota-team-battle', 1
from tournaments where slug = 'pch-toyota-team-battle-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-toyota-team-battle-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/toyota-team-battle'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Galería de fotos (Google Drive)', 'https://drive.google.com/drive/mobile/folders/1Xluy1_TN5oJC9Shj52-PLGl8H-jNSXxu', 2
from tournaments where slug = 'pch-toyota-team-battle-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-toyota-team-battle-2026' and l.url = 'https://drive.google.com/drive/mobile/folders/1Xluy1_TN5oJC9Shj52-PLGl8H-jNSXxu'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DfCrd97HMNs/?vrfl=MTU4Z2JkaXNqZmtmMw==', 3
from tournaments where slug = 'pch-toyota-team-battle-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-toyota-team-battle-2026' and l.url = 'https://www.instagram.com/p/DfCrd97HMNs/?vrfl=MTU4Z2JkaXNqZmtmMw=='
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americano-femenino-principiantes-nov-2026', 'Americano Femenino de Principiantes PCH', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-11-05', '2026-11-05', 'completed', false, false, 'Jueves 5 de noviembre de 2026 (7:30 PM) Americano individual rotativo',
  'nacional', 'Honduras', 'HNL', '', false,
  'Jueves 5 de noviembre de 2026 (7:30 PM)', 'Premios y clase con Coach José Riso', null,
  'Americano individual rotativo', 'Padel Club Honduras (invitación por Mercy Cubas)', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Femenino Principiantes', 'femenino-principiantes', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americano-femenino-principiantes-nov-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americano-femenino-principiantes-nov-2026' and c.slug = 'femenino-principiantes'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americanos-feriado-oct-2026', 'Americanos de Feriado Morazánico PCH (40+ y B/C)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-10-07', '2026-10-09', 'completed', false, false, '7 y 9 de octubre de 2026 (40+ el 7 oct; Chavas B/C y Chavos B/C el 9 oct) Americanos con parejas rotativas',
  'nacional', 'Honduras', 'HNL', '', false,
  '7 y 9 de octubre de 2026 (40+ el 7 oct; Chavas B/C y Chavos B/C el 9 oct)', '', null,
  'Americanos con parejas rotativas', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '40+', '40', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americanos-feriado-oct-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-feriado-oct-2026' and c.slug = '40'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Femenino B/C', 'femenino-b-c', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-americanos-feriado-oct-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-feriado-oct-2026' and c.slug = 'femenino-b-c'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino B/C', 'masculino-b-c', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-americanos-feriado-oct-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-feriado-oct-2026' and c.slug = 'masculino-b-c'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '40+ (7 de octubre)', '40-7-de-octubre', 4, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americanos-feriado-oct-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-feriado-oct-2026' and c.slug = '40-7-de-octubre'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '40+ (7 de octubre)', 'Podio', 'campeon', 'Mario / Yanuario', '',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 1
from tournaments where slug = 'pch-americanos-feriado-oct-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-americanos-feriado-oct-2026' and r.sort_order = 1
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Mario', 'Yanuario', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '40-7-de-octubre'
where t.slug = 'pch-americanos-feriado-oct-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Mario' and p.player2_name = 'Yanuario'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-liga-40-plus-2026', 'Liga PCH 40+ 2026', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-10-03', '2026-10-03', 'completed', false, false, 'Finales sábado 3 de octubre de 2026 Liga 40+ por categorías (A+, A, B) Campeones de las 3 categorías confirmados oficialmente el 3/10/2026.',
  'nacional', 'Honduras', 'HNL', '', false,
  'Finales sábado 3 de octubre de 2026', '', null,
  'Liga 40+ por categorías (A+, A, B)', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'A+', 'a', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-40-plus-2026' and c.slug = 'a'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'A', 'a-2', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-40-plus-2026' and c.slug = 'a-2'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'B', 'b', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-40-plus-2026' and c.slug = 'b'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'A+', 'Podio', 'campeon', 'David Chávez / Oscar Torlacoff', '',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 1
from tournaments where slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-40-plus-2026' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'A', 'Podio', 'campeon', 'Rodrigo Soto / Yanuario Paz', '',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 2
from tournaments where slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-40-plus-2026' and r.sort_order = 2
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'B', 'Podio', 'campeon', 'Carlos Gutiérrez / Jeffry Carrasco', '',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 3
from tournaments where slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-40-plus-2026' and r.sort_order = 3
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'David Chávez', 'Oscar Torlacoff', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'a'
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'David Chávez' and p.player2_name = 'Oscar Torlacoff'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Rodrigo Soto', 'Yanuario Paz', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'a-2'
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Rodrigo Soto' and p.player2_name = 'Yanuario Paz'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Carlos Gutiérrez', 'Jeffry Carrasco', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'b'
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Carlos Gutiérrez' and p.player2_name = 'Jeffry Carrasco'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-padel-for-a-cause-voces-esperanza-2026', 'Padel for a Cause – Torneo Relámpago Mixto a beneficio de Fundación Voces de Esperanza', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-09-26', '2026-09-27', 'completed', false, false, '26–27 de septiembre de 2026 Torneo Relámpago Mixto benéfico',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/mixto-a-beneficio-de-voces-de-esperanza-4648a8', false,
  '26–27 de septiembre de 2026', '', null,
  'Torneo Relámpago Mixto benéfico', 'Padel Club Honduras / Fundación Voces de Esperanza', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Mixto', 'mixto', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-padel-for-a-cause-voces-esperanza-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-padel-for-a-cause-voces-esperanza-2026' and c.slug = 'mixto'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Fundación Voces de Esperanza', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-padel-for-a-cause-voces-esperanza-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-padel-for-a-cause-voces-esperanza-2026' and s.name = 'Fundación Voces de Esperanza'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/mixto-a-beneficio-de-voces-de-esperanza-4648a8', 1
from tournaments where slug = 'pch-padel-for-a-cause-voces-esperanza-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-padel-for-a-cause-voces-esperanza-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/mixto-a-beneficio-de-voces-de-esperanza-4648a8'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DdW3UTqHAw8/?stkn=cGFveXk4bGwyYnFk', 2
from tournaments where slug = 'pch-padel-for-a-cause-voces-esperanza-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-padel-for-a-cause-voces-esperanza-2026' and l.url = 'https://www.instagram.com/p/DdW3UTqHAw8/?stkn=cGFveXk4bGwyYnFk'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americano-femenino-15-sep-2026', 'Americano Femenino PCH 15 de Septiembre (Reprogramado)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-09-15', '2026-09-15', 'postponed', false, false, 'Programado para 15 de septiembre de 2026 (reprogramado ese mismo día) Americano Femenino B y C Anunciado como reprogramado el 15/9/2026 a las 11:53 AM.',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/americano-femenino-15-septiembre', false,
  'Programado para 15 de septiembre de 2026 (reprogramado ese mismo día)', '', null,
  'Americano Femenino B y C', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Femenino B y C', 'femenino-b-y-c', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americano-femenino-15-sep-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americano-femenino-15-sep-2026' and c.slug = 'femenino-b-y-c'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/americano-femenino-15-septiembre', 1
from tournaments where slug = 'pch-americano-femenino-15-sep-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-americano-femenino-15-sep-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/americano-femenino-15-septiembre'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'intercity-challenge-40-plus-2026', 'Intercity Challenge 40+ (1ra Edición: Tegucigalpa vs San Pedro Sula)', 'Tegucigalpa / San Pedro Sula', 'Padel Club Honduras (ida) y San Pedro Sula (vuelta)',
  '2026-08-22', '2026-08-30', 'completed', false, false, '22–23 de agosto (Tegucigalpa) y 29–30 de agosto de 2026 (San Pedro Sula) Competencia interciudad de 2 fines de semana / 4 días entre selecciones 40+ de Tegucigalpa y San Pedro Sula Campeón confirmado el 30/8/2026: Tegucigalpa (Padel Club Honduras).',
  'nacional', 'Honduras', 'HNL', 'https://www.instagram.com/p/DceUSjanM4s/?igsi=MWI0MnE0bnJ4aGNuMw==', false,
  '22–23 de agosto (Tegucigalpa) y 29–30 de agosto de 2026 (San Pedro Sula)', '', null,
  'Competencia interciudad de 2 fines de semana / 4 días entre selecciones 40+ de Tegucigalpa y San Pedro Sula', 'Padel Club Honduras / comunidad 40+ SPS', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '40+', '40', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'intercity-challenge-40-plus-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'intercity-challenge-40-plus-2026' and c.slug = '40'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '40+ Interciudad', '40-interciudad', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'intercity-challenge-40-plus-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'intercity-challenge-40-plus-2026' and c.slug = '40-interciudad'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DceUSjanM4s/?igsi=MWI0MnE0bnJ4aGNuMw==', 1
from tournaments where slug = 'intercity-challenge-40-plus-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'intercity-challenge-40-plus-2026' and l.url = 'https://www.instagram.com/p/DceUSjanM4s/?igsi=MWI0MnE0bnJ4aGNuMw=='
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '40+ Interciudad', 'Podio', 'campeon', 'Equipo Tegucigalpa (Padel Club Honduras)', 'Equipo San Pedro Sula',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 1
from tournaments where slug = 'intercity-challenge-40-plus-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'intercity-challenge-40-plus-2026' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '40+ Interciudad', 'Podio', 'subcampeon', 'Equipo San Pedro Sula', 'Equipo Tegucigalpa (Padel Club Honduras)',
  '', 'verificado', null, '', 'Subcampeón verificado. Marcador no publicado en el archivo.', 2
from tournaments where slug = 'intercity-challenge-40-plus-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'intercity-challenge-40-plus-2026' and r.sort_order = 2
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-liga-femenina-her-era-2026', 'Liga Femenina PCH – Her Era (1ra Edición)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-07-06', '2026-08-15', 'completed', false, false, 'Julio – 15 de agosto de 2026 (Semifinales 13 ago; Finales sábado 15 de agosto) Liga Femenina con fase de grupos, semifinales y finales',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/liga-femenina-pch---her-era', false,
  'Julio – 15 de agosto de 2026 (Semifinales 13 ago; Finales sábado 15 de agosto)', 'Premios por categoría publicados en Instagram', null,
  'Liga Femenina con fase de grupos, semifinales y finales', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría A (Femenino)', 'categoria-a-femenino', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-liga-femenina-her-era-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-femenina-her-era-2026' and c.slug = 'categoria-a-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría B (Femenino)', 'categoria-b-femenino', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-liga-femenina-her-era-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-femenina-her-era-2026' and c.slug = 'categoria-b-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría C (Femenino)', 'categoria-c-femenino', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-liga-femenina-her-era-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-femenina-her-era-2026' and c.slug = 'categoria-c-femenino'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/liga-femenina-pch---her-era', 1
from tournaments where slug = 'pch-liga-femenina-her-era-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-liga-femenina-her-era-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/liga-femenina-pch---her-era'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram Premios', 'https://www.instagram.com/p/DaVuiE0nLgr/?igsh=MXEyOWZmMzRwaTdjbw==', 2
from tournaments where slug = 'pch-liga-femenina-her-era-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-liga-femenina-her-era-2026' and l.url = 'https://www.instagram.com/p/DaVuiE0nLgr/?igsh=MXEyOWZmMzRwaTdjbw=='
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'geely-open-pst1-padelhaus-2026', 'Geely Open – PST1 (Master Geely Open)', 'San Pedro Sula', 'PadelHaus / PadelHaus Jaragua (Cancha Estadio)',
  '2026-07-24', '2026-08-02', 'completed', false, false, '24 de julio – 2 de agosto de 2026 (Cuartos 31 de julio; Finales domingo 2 de agosto) Fase de grupos + eliminatoria directa La final Máster (José Riso / Mariano Pellisari vs Chino Morales / Ivo Alaniz) fue confirmada también en el chat Comunidad Padel Club Honduras el 2/8/2026. El resultado final no consta en texto en los chats.',
  'nacional', 'Honduras', 'HNL', 'https://tournifyapp.com/live/geelycup-pst1', false,
  '24 de julio – 2 de agosto de 2026 (Cuartos 31 de julio; Finales domingo 2 de agosto)', 'Sorteo de 1 noche de hospedaje para 2 personas en Indura Beach Resort con desayuno incluido.', null,
  'Fase de grupos + eliminatoria directa', 'PadelHaus / Atrium Sports', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masters (y demás categorías en hojas de inscripción/Tournify)', 'masters-y-demas-categorias-en-hojas-de-inscripcion-tournify', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and c.slug = 'masters-y-demas-categorias-en-hojas-de-inscripcion-tournify'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masters', 'masters', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and c.slug = 'masters'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Geely', 'oficial', '#14b8a6', 1 from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and s.name = 'Geely'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Casa Jaar', 'oficial', '#14b8a6', 1 from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and s.name = 'Casa Jaar'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Michelob Ultra', 'oficial', '#14b8a6', 1 from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and s.name = 'Michelob Ultra'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Indura Beach & Golf Resort', 'oficial', '#14b8a6', 1 from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and s.name = 'Indura Beach & Golf Resort'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Tecnifibre', 'oficial', '#14b8a6', 1 from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and s.name = 'Tecnifibre'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Atrium Sports', 'oficial', '#14b8a6', 1 from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and s.name = 'Atrium Sports'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Comisariato Los Andes', 'oficial', '#14b8a6', 1 from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and s.name = 'Comisariato Los Andes'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Flying Fish', 'oficial', '#14b8a6', 1 from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and s.name = 'Flying Fish'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Calendario Tournify', 'https://tournifyapp.com/live/geelycup-pst1', 1
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and l.url = 'https://tournifyapp.com/live/geelycup-pst1'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Resultados en vivo Atrium', 'https://atriumhn.com/games', 2
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and l.url = 'https://atriumhn.com/games'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Ranking actualizado (Google Sheets)', 'https://docs.google.com/spreadsheets/d/1wic41uR-a6V8ecIJDm0lCepQHuxmWXineC_qvoPGZPQ/edit?gid=1221903257#gid=1221903257', 3
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and l.url = 'https://docs.google.com/spreadsheets/d/1wic41uR-a6V8ecIJDm0lCepQHuxmWXineC_qvoPGZPQ/edit?gid=1221903257#gid=1221903257'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Inscripciones (Google Sheets)', 'https://docs.google.com/spreadsheets/d/1myDUrJIzQCbbqGenrNoN1zpRq9wsjbbFP_orupZ3JIo/edit?usp=sharing', 4
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and l.url = 'https://docs.google.com/spreadsheets/d/1myDUrJIzQCbbqGenrNoN1zpRq9wsjbbFP_orupZ3JIo/edit?usp=sharing'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Transmisión YouTube (Tiebreak Podcast)', 'https://youtube.com/@tiebreakpodcast?si=nBPrHODhQYlxwIL_', 5
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and l.url = 'https://youtube.com/@tiebreakpodcast?si=nBPrHODhQYlxwIL_'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Transmisión Final Máster (YouTube)', 'https://www.youtube.com/watch?v=bW21weBzn80', 6
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and l.url = 'https://www.youtube.com/watch?v=bW21weBzn80'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masters', 'Final', 'finalistas', 'José Riso / Mariano Pellisari', 'Chino Morales / Ivo Alaniz',
  '', 'por_confirmar', '2026-08-02', 'Cancha Estadio (PadelHaus Jaragua)', 'Finalistas verificados. Resultado por confirmar.', 1
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masters', 'Cuartos de Final', '', 'Icaza / Banegas', 'Alaniz / Morales',
  '', 'por_confirmar', '2026-07-31', 'PadelHaus Jaragua', 'Cruce verificado. Resultado por confirmar.', 2
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and r.sort_order = 2
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masters', 'Cuartos de Final', '', 'Elvir / Sarmiento', 'Riso / Pelisari',
  '', 'por_confirmar', '2026-07-31', 'PadelHaus Jaragua', 'Cruce verificado. Resultado por confirmar.', 3
from tournaments where slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'geely-open-pst1-padelhaus-2026' and r.sort_order = 3
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'José Riso', 'Mariano Pellisari', 'PadelHaus / PadelHaus Jaragua (Cancha Estadio)', 'San Pedro Sula', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masters'
where t.slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'José Riso' and p.player2_name = 'Mariano Pellisari'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Chino Morales', 'Ivo Alaniz', 'PadelHaus / PadelHaus Jaragua (Cancha Estadio)', 'San Pedro Sula', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masters'
where t.slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Chino Morales' and p.player2_name = 'Ivo Alaniz'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-dhl-cup-2026', 'DHL Cup 2026', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-07-17', '2026-07-26', 'completed', false, false, '17–26 de julio de 2026 (10 días; Cuartos 24 jul, Semis 25 jul, Finales domingo 26 jul) Torneo de 10 días (grupos + cuartos, semifinales y finales)',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/dhl-cup-2026', false,
  '17–26 de julio de 2026 (10 días; Cuartos 24 jul, Semis 25 jul, Finales domingo 26 jul)', 'Premios a campeones y subcampeones en post de Instagram', null,
  'Torneo de 10 días (grupos + cuartos, semifinales y finales)', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'DHL', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-dhl-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-dhl-cup-2026' and s.name = 'DHL'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Padel Gear', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-dhl-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-dhl-cup-2026' and s.name = 'Padel Gear'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Paulaner', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-dhl-cup-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-dhl-cup-2026' and s.name = 'Paulaner'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/dhl-cup-2026', 1
from tournaments where slug = 'pch-dhl-cup-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-dhl-cup-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/dhl-cup-2026'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram Premios', 'https://www.instagram.com/p/DatuuMAnP8s/?igsh=OThodnlvZjhqcHFq', 2
from tournaments where slug = 'pch-dhl-cup-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-dhl-cup-2026' and l.url = 'https://www.instagram.com/p/DatuuMAnP8s/?igsh=OThodnlvZjhqcHFq'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram Finalistas', 'https://www.instagram.com/p/DbQ55wGnJ9E/?igsh=M2x3ZWVlcHQ0ajky', 3
from tournaments where slug = 'pch-dhl-cup-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-dhl-cup-2026' and l.url = 'https://www.instagram.com/p/DbQ55wGnJ9E/?igsh=M2x3ZWVlcHQ0ajky'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americano-las-rigiosas-3-jun-2026', 'Americano "Las Rigiosas" (3ra Edición)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-06-18', '2026-06-18', 'completed', false, false, 'Jueves 18 de junio de 2026 Americano Femenino La foto de las ganadoras del 1er lugar fue omitida en la exportación; 2do lugar confirmado en texto: Ana Padilla y Nineth Serrano.',
  'nacional', 'Honduras', 'HNL', '', false,
  'Jueves 18 de junio de 2026', '', null,
  'Americano Femenino', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Femenino', 'femenino', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americano-las-rigiosas-3-jun-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americano-las-rigiosas-3-jun-2026' and c.slug = 'femenino'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Femenino', 'Podio', 'campeon', 'Por confirmar', '',
  '', 'por_confirmar', null, '', 'El campeón no quedó escrito en el archivo verificado.', 1
from tournaments where slug = 'pch-americano-las-rigiosas-3-jun-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-americano-las-rigiosas-3-jun-2026' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Femenino', 'Podio', 'subcampeon', 'Ana Padilla / Nineth Serrano', '',
  '', 'verificado', null, '', 'Subcampeón verificado. Marcador no publicado en el archivo.', 2
from tournaments where slug = 'pch-americano-las-rigiosas-3-jun-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-americano-las-rigiosas-3-jun-2026' and r.sort_order = 2
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Ana Padilla', 'Nineth Serrano', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'femenino'
where t.slug = 'pch-americano-las-rigiosas-3-jun-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Ana Padilla' and p.player2_name = 'Nineth Serrano'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-liga-masters-junior-2-2026', 'Liga PCH Masters & Junior (2da Edición)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-04-30', '2026-06-11', 'completed', false, false, 'Abril – 11 de junio de 2026 (Octavos 2 jun; Semifinales 9 jun; Gran Final 11 jun) Duplas combinadas: 1 jugador +40 y 1 jugador -40',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/liga-master-jr-2nda-edici-n', false,
  'Abril – 11 de junio de 2026 (Octavos 2 jun; Semifinales 9 jun; Gran Final 11 jun)', '', null,
  'Duplas combinadas: 1 jugador +40 y 1 jugador -40', 'Padel Club Honduras (coordinado por David Rivas)', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masters & Junior (+40 / -40)', 'masters-junior-40-40', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and c.slug = 'masters-junior-40-40'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masters & Junior', 'masters-junior', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and c.slug = 'masters-junior'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Estrella Galicia', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and s.name = 'Estrella Galicia'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Cerveza Terra', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and s.name = 'Cerveza Terra'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/liga-master-jr-2nda-edici-n', 1
from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/liga-master-jr-2nda-edici-n'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DXXcrQWjzzL/?igsh=aTBwdDhldDFsb3Zj', 2
from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and l.url = 'https://www.instagram.com/p/DXXcrQWjzzL/?igsh=aTBwdDhldDFsb3Zj'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masters & Junior', 'Octavos de Final', '', 'Héctor Guevara / J.C. Murillo', 'JC Suazo / E. Lacayo',
  '', 'por_confirmar', '2026-06-02', '', 'Cruce verificado. Resultado por confirmar.', 1
from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masters & Junior', 'Octavos de Final', '', 'O. Torlacoff / K. Owen', 'Octavio Pineda / Pedro Pineda',
  '', 'por_confirmar', '2026-06-02', '', 'Cruce verificado. Resultado por confirmar.', 2
from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and r.sort_order = 2
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masters & Junior', 'Octavos de Final', '', 'Manuel López / A. Álvarez', 'Omar Montaldo / J. Galo',
  '', 'por_confirmar', '2026-06-02', '', 'Cruce verificado. Resultado por confirmar.', 3
from tournaments where slug = 'pch-liga-masters-junior-2-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-liga-masters-junior-2-2026' and r.sort_order = 3
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-college-nights-americano-jun-2026', 'College Nights – Americano Open', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-06-03', '2026-06-03', 'completed', false, false, 'Miércoles 3 de junio de 2026 (noche) Americano universitario con parejas rotativas',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/americano-open-college-copy-02d9f2', false,
  'Miércoles 3 de junio de 2026 (noche)', 'Premios para finalistas', null,
  'Americano universitario con parejas rotativas', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'College / Open', 'college-open', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-college-nights-americano-jun-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-college-nights-americano-jun-2026' and c.slug = 'college-open'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Pa'' Comer Algo', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-college-nights-americano-jun-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-college-nights-americano-jun-2026' and s.name = 'Pa'' Comer Algo'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/americano-open-college-copy-02d9f2', 1
from tournaments where slug = 'pch-college-nights-americano-jun-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-college-nights-americano-jun-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/americano-open-college-copy-02d9f2'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DY5IhXZN9ox/?igsh=MW90cWw1OXdkeG5nZQ==', 2
from tournaments where slug = 'pch-college-nights-americano-jun-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-college-nights-americano-jun-2026' and l.url = 'https://www.instagram.com/p/DY5IhXZN9ox/?igsh=MW90cWw1OXdkeG5nZQ=='
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americanos-30-mayo-2026', 'Americano 40+ y Americano "Las Rigiosas" (2da Edición)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-05-30', '2026-05-30', 'completed', false, false, 'Sábado 30 de mayo de 2026 (40+ 9:30 AM; Las Rigiosas 2:00 PM) Americanos de 1 día',
  'nacional', 'Honduras', 'HNL', '', false,
  'Sábado 30 de mayo de 2026 (40+ 9:30 AM; Las Rigiosas 2:00 PM)', '', null,
  'Americanos de 1 día', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '40+', '40', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americanos-30-mayo-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-30-mayo-2026' and c.slug = '40'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Femenino (Las Rigiosas 2nd Edition)', 'femenino-las-rigiosas-2nd-edition', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-americanos-30-mayo-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-30-mayo-2026' and c.slug = 'femenino-las-rigiosas-2nd-edition'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americanos-mayo-2026', 'Americano Mixto Open (Feriado 1–2 de Mayo 2026)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-05-02', '2026-05-02', 'completed', false, false, 'Sábado 2 de mayo de 2026 (2:00 PM) Americano Mixto (parejas rotativas; el Masculino del 1 de mayo fue cancelado)',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/americano-open-masculino-copy-5530d4', false,
  'Sábado 2 de mayo de 2026 (2:00 PM)', '1er lugar: Clase con José Riso | 2do lugar: Kit especial de NutriSpot', null,
  'Americano Mixto (parejas rotativas; el Masculino del 1 de mayo fue cancelado)', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Mixto Open', 'mixto-open', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americanos-mayo-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-mayo-2026' and c.slug = 'mixto-open'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'NutriSpot', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-americanos-mayo-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-americanos-mayo-2026' and s.name = 'NutriSpot'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/americano-open-masculino-copy-5530d4', 1
from tournaments where slug = 'pch-americanos-mayo-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-americanos-mayo-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/americano-open-masculino-copy-5530d4'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americano-masters-18-abr-2026', 'Americano de Masters (18 de abril 2026)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-04-18', '2026-04-18', 'completed', false, false, 'Sábado 18 de abril de 2026 Americano Masters',
  'nacional', 'Honduras', 'HNL', '', false,
  'Sábado 18 de abril de 2026', '', null,
  'Americano Masters', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masters', 'masters', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americano-masters-18-abr-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americano-masters-18-abr-2026' and c.slug = 'masters'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masters', 'Podio', 'campeon', 'Alexis Medina / Julio Arauz', '',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 1
from tournaments where slug = 'pch-americano-masters-18-abr-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-americano-masters-18-abr-2026' and r.sort_order = 1
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Alexis Medina', 'Julio Arauz', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masters'
where t.slug = 'pch-americano-masters-18-abr-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Alexis Medina' and p.player2_name = 'Julio Arauz'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americanos-semana-santa-2026', 'Americanos de Semana Santa PCH 2026', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-04-02', '2026-04-02', 'completed', false, false, 'Jueves 2 de abril de 2026 (Semana Santa) Americanos (Femenino B+C pareja fija; Masculino B/C OPEN parejas rotativas; Mixto)',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/open-mixto--semana-santa', false,
  'Jueves 2 de abril de 2026 (Semana Santa)', '', null,
  'Americanos (Femenino B+C pareja fija; Masculino B/C OPEN parejas rotativas; Mixto)', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Americano Mixto', 'americano-mixto', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americanos-semana-santa-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-semana-santa-2026' and c.slug = 'americano-mixto'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Americano Femenino B+C', 'americano-femenino-b-c', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-americanos-semana-santa-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-semana-santa-2026' and c.slug = 'americano-femenino-b-c'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Americano Masculino B/C OPEN', 'americano-masculino-b-c-open', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-americanos-semana-santa-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americanos-semana-santa-2026' and c.slug = 'americano-masculino-b-c-open'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint Mixto', 'https://padelclubhonduras.playbypoint.com/programs/open-mixto--semana-santa', 1
from tournaments where slug = 'pch-americanos-semana-santa-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-americanos-semana-santa-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/open-mixto--semana-santa'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint Masculino B+C', 'https://padelclubhonduras.playbypoint.com/programs/open-mixto-semana-santa-copy-cf954c', 2
from tournaments where slug = 'pch-americanos-semana-santa-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-americanos-semana-santa-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/open-mixto-semana-santa-copy-cf954c'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint Femenino B+C', 'https://padelclubhonduras.playbypoint.com/programs/americano-ss-mixto-open-copy-f62806', 3
from tournaments where slug = 'pch-americanos-semana-santa-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-americanos-semana-santa-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/americano-ss-mixto-open-copy-f62806'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-flor-de-cana-slam-2026', 'Flor de Caña Slam 2026', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-03-20', '2026-03-29', 'completed', false, false, '20–29 de marzo de 2026 (Final Masc 1ra adelantada 28 mar; resto de finales 29 mar) Fase de grupos + cuartos (27 mar), semis (28 mar) y finales (28–29 mar). Formato piloto A+B en Primera Femenina. Cuenta con dashboard web en vivo (pchfdcslam.netlify.app).',
  'nacional', 'Honduras', 'HNL', 'https://pchfdcslam.netlify.app', false,
  '20–29 de marzo de 2026 (Final Masc 1ra adelantada 28 mar; resto de finales 29 mar)', '', null,
  'Fase de grupos + cuartos (27 mar), semis (28 mar) y finales (28–29 mar). Formato piloto A+B en Primera Femenina.', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino Primera', 'masculino-primera', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and c.slug = 'masculino-primera'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino Intermedio', 'masculino-intermedio', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and c.slug = 'masculino-intermedio'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino Principiante', 'masculino-principiante', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and c.slug = 'masculino-principiante'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Primera Femenina (piloto A+B)', 'primera-femenina-piloto-a-b', 4, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and c.slug = 'primera-femenina-piloto-a-b'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Otras categorías en dashboard', 'otras-categorias-en-dashboard', 5, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and c.slug = 'otras-categorias-en-dashboard'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Ron Flor de Caña', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and s.name = 'Ron Flor de Caña'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'DropShot', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and s.name = 'DropShot'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Live Dashboard (Resultados y Posiciones)', 'https://pchfdcslam.netlify.app', 1
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and l.url = 'https://pchfdcslam.netlify.app'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/flordecanaslam', 2
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/flordecanaslam'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram Recap', 'https://www.instagram.com/reel/DWmpWo6kgiy/?igsh=M3RyMXVzNDE2dHNm', 3
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and l.url = 'https://www.instagram.com/reel/DWmpWo6kgiy/?igsh=M3RyMXVzNDE2dHNm'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masculino Primera', 'Final', 'finalistas', 'José Riso / Varela', 'Zuniga / Hernandez',
  '', 'por_confirmar', '2026-03-28', 'Padel Club Honduras · 8:00 PM', 'Finalistas verificados. Resultado por confirmar.', 1
from tournaments where slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-flor-de-cana-slam-2026' and r.sort_order = 1
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'José Riso', 'Varela', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-primera'
where t.slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'José Riso' and p.player2_name = 'Varela'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Zuniga', 'Hernandez', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-primera'
where t.slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Zuniga' and p.player2_name = 'Hernandez'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-liga-masters-junior-1-2026', 'Liga PCH Masters & Junior (1ra Edición)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-01-22', '2026-03-18', 'completed', false, false, '22 de enero – 18 de marzo de 2026 (Semifinales 5 mar; Gran Final 18 mar) Liga semanal los jueves, parejas combinadas Master + Junior Cierre con partido de exhibición de José Riso el 18 de marzo de 2026.',
  'nacional', 'Honduras', 'HNL', '', false,
  '22 de enero – 18 de marzo de 2026 (Semifinales 5 mar; Gran Final 18 mar)', '', null,
  'Liga semanal los jueves, parejas combinadas Master + Junior', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masters & Junior', 'masters-junior', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-liga-masters-junior-1-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-liga-masters-junior-1-2026' and c.slug = 'masters-junior'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Estrella Galicia', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-liga-masters-junior-1-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-liga-masters-junior-1-2026' and s.name = 'Estrella Galicia'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americano-21-feb-2026', 'Americano PCH (21 de febrero 2026)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-02-21', '2026-02-21', 'completed', false, false, 'Sábado 21 de febrero de 2026 Americano Imagen de campeones omitida en la exportación de WhatsApp.',
  'nacional', 'Honduras', 'HNL', '', false,
  'Sábado 21 de febrero de 2026', '', null,
  'Americano', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-love-set-padel-3-2026', 'Love Set Padel – Third Edition (Torneo Relámpago)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-02-07', '2026-02-07', 'completed', false, false, 'Sábado 7 de febrero de 2026 (desde 2:00 PM) Torneo relámpago mixto',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/love-set-padel-third-edition', false,
  'Sábado 7 de febrero de 2026 (desde 2:00 PM)', '', null,
  'Torneo relámpago mixto', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría A', 'categoria-a', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-love-set-padel-3-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-love-set-padel-3-2026' and c.slug = 'categoria-a'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría B', 'categoria-b', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-love-set-padel-3-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-love-set-padel-3-2026' and c.slug = 'categoria-b'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría C', 'categoria-c', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-love-set-padel-3-2026'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-love-set-padel-3-2026' and c.slug = 'categoria-c'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Aperol Spritz', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-love-set-padel-3-2026'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-love-set-padel-3-2026' and s.name = 'Aperol Spritz'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/love-set-padel-third-edition', 1
from tournaments where slug = 'pch-love-set-padel-3-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-love-set-padel-3-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/love-set-padel-third-edition'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DUB-xaOEghz/?igsh=N3V6cDVvMTNjNzZs', 2
from tournaments where slug = 'pch-love-set-padel-3-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-love-set-padel-3-2026' and l.url = 'https://www.instagram.com/p/DUB-xaOEghz/?igsh=N3V6cDVvMTNjNzZs'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-two-years-in-play-relampago-2026', 'Two Years in Play – Torneo Relámpago (Aniversario 2 años PCH)', 'Tegucigalpa', 'Padel Club Honduras',
  '2026-01-17', '2026-01-18', 'completed', false, false, 'Fin de semana del 17–18 de enero de 2026 Torneo Relámpago de aniversario',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/torneo-relampago-2-years-in-play', false,
  'Fin de semana del 17–18 de enero de 2026', '', null,
  'Torneo Relámpago de aniversario', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/torneo-relampago-2-years-in-play', 1
from tournaments where slug = 'pch-two-years-in-play-relampago-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-two-years-in-play-relampago-2026' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/torneo-relampago-2-years-in-play'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DTN7Q9tEdhq/?igsh=MTVlM28wMW03d2sxMw==', 2
from tournaments where slug = 'pch-two-years-in-play-relampago-2026'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-two-years-in-play-relampago-2026' and l.url = 'https://www.instagram.com/p/DTN7Q9tEdhq/?igsh=MTVlM28wMW03d2sxMw=='
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'copa-caplin-smash-2025', 'Copa Caplin 2025', 'Tegucigalpa', 'Smash Padel Club',
  '2025-12-12', '2025-12-21', 'completed', false, false, '12–21 de diciembre de 2025 (10 días; Semifinales 20 dic, Finales 21 dic) Fase de grupos + eliminatoria directa (8vos Masc B/C con punto de oro; desde 4tos 2 de 3 sets con ventaja) Constan todos los ganadores de 3er lugar en las 7 categorías, todos los finalistas y la bolsa oficial completa. Los campeones/subcampeones de las finales no fueron escritos en texto en el chat.',
  'nacional', 'Honduras', 'HNL', 'https://docs.google.com/spreadsheets/d/1jglKzvzh7FwYdZvs2XzVKAVVZKwVVMgbZdvfl7cu8WE/edit?usp=sharing', false,
  '12–21 de diciembre de 2025 (10 días; Semifinales 20 dic, Finales 21 dic)', 'L 105,000 en efectivo (L 70,000 a 1ros lugares + L 35,000 a 2dos lugares) + 4,300 Club Credits (CC) para 3ros lugares + premios en especies de co-patrocinadores.', 105000,
  'Fase de grupos + eliminatoria directa (8vos Masc B/C con punto de oro; desde 4tos 2 de 3 sets con ventaja)', 'Smash Padel Club / Atrium Sports', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '1era Cat Masculino', '1era-cat-masculino', 1, 32, 15000, 7500, 'lime'
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and c.slug = '1era-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '2da Cat Masculino', '2da-cat-masculino', 2, 32, 12000, 6000, 'teal'
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and c.slug = '2da-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '3era Cat Masculino', '3era-cat-masculino', 3, 32, 8000, 4000, 'navy'
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and c.slug = '3era-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '4ta Cat Masculino', '4ta-cat-masculino', 4, 32, 5000, 2500, 'lime'
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and c.slug = '4ta-cat-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '1era Cat Femenino', '1era-cat-femenino', 5, 32, 12000, 6000, 'teal'
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and c.slug = '1era-cat-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '2da Cat Femenino', '2da-cat-femenino', 6, 32, 10000, 5000, 'navy'
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and c.slug = '2da-cat-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '3era Cat Femenino', '3era-cat-femenino', 7, 32, 8000, 4000, 'lime'
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and c.slug = '3era-cat-femenino'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Caplin Point Laboratories Honduras', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Caplin Point Laboratories Honduras'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'AFP Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'AFP Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Banco Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Banco Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, '504 Express', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = '504 Express'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Leasing Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Leasing Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Amandari', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Amandari'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Makinudo', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Makinudo'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Tecnifibre', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Tecnifibre'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Zambos', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Zambos'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Oveja Negra', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Oveja Negra'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Padelspot', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Padelspot'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Padel Gear', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Padel Gear'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Ron Flor de Caña 135 Aniversario', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Ron Flor de Caña 135 Aniversario'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Therafit', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Therafit'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Betpro', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Betpro'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Super Foods', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Super Foods'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Sompopo', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Sompopo'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Silsa', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and s.name = 'Silsa'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Calendario y llaves (Google Sheets)', 'https://docs.google.com/spreadsheets/d/1jglKzvzh7FwYdZvs2XzVKAVVZKwVVMgbZdvfl7cu8WE/edit?usp=sharing', 1
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and l.url = 'https://docs.google.com/spreadsheets/d/1jglKzvzh7FwYdZvs2XzVKAVVZKwVVMgbZdvfl7cu8WE/edit?usp=sharing'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Resultados Atrium', 'https://torneo.atriumhn.com/', 2
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and l.url = 'https://torneo.atriumhn.com/'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Live partidos Atrium', 'https://torneo.atriumhn.com/games', 3
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and l.url = 'https://torneo.atriumhn.com/games'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Transmisión finales YouTube (Cancha 504)', 'https://youtube.com/live/GG-GCrknxpo', 4
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and l.url = 'https://youtube.com/live/GG-GCrknxpo'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram Reel', 'https://www.instagram.com/reel/DSn5HT7GPi3/?igsh=MXZrc2N0b3pyOGxzNQ==', 5
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and l.url = 'https://www.instagram.com/reel/DSn5HT7GPi3/?igsh=MXZrc2N0b3pyOGxzNQ=='
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Masculino', 'Podio', 'campeon', 'Por confirmar', '',
  '', 'por_confirmar', null, '', 'El campeón no quedó escrito en el archivo verificado.', 1
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Masculino', 'Podio', 'tercero', 'Raúl Banegas / Lautaro Pairola', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 2
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 2
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Masculino', 'Podio', 'campeon', 'Por confirmar', '',
  '', 'por_confirmar', null, '', 'El campeón no quedó escrito en el archivo verificado.', 3
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 3
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Masculino', 'Podio', 'tercero', 'Oscar Torlacoff / Omar Montaldo', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 4
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 4
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Masculino', 'Podio', 'campeon', 'Por confirmar', '',
  '', 'por_confirmar', null, '', 'El campeón no quedó escrito en el archivo verificado.', 5
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 5
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Masculino', 'Podio', 'tercero', 'Joshua González / Héctor Murcia', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 6
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 6
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '4ta Cat Masculino', 'Podio', 'campeon', 'Por confirmar', '',
  '', 'por_confirmar', null, '', 'El campeón no quedó escrito en el archivo verificado.', 7
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 7
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '4ta Cat Masculino', 'Podio', 'tercero', 'Jessem Ortega / José Anariba', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 8
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 8
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Femenino', 'Podio', 'campeon', 'Por confirmar', '',
  '', 'por_confirmar', null, '', 'El campeón no quedó escrito en el archivo verificado.', 9
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 9
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Femenino', 'Podio', 'tercero', 'Alexa Chinchilla / Arianne Chinchilla', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 10
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 10
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Femenino', 'Podio', 'campeon', 'Por confirmar', '',
  '', 'por_confirmar', null, '', 'El campeón no quedó escrito en el archivo verificado.', 11
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 11
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Femenino', 'Podio', 'tercero', 'Lorenza Lara / Ana Padilla', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 12
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 12
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Femenino', 'Podio', 'campeon', 'Por confirmar', '',
  '', 'por_confirmar', null, '', 'El campeón no quedó escrito en el archivo verificado.', 13
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 13
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Femenino', 'Podio', 'tercero', 'Xiomara Guillén / Dulce Tábora', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 14
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 14
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Masculino', 'Final', 'finalistas', 'Tato Torres / Chino Morales', 'Nacho Aranda / Gabriel Zúniga',
  '', 'por_confirmar', '2025-12-21', '504 Express · 7:00 PM (Turno 5)', 'Finalistas verificados. Resultado por confirmar.', 15
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 15
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Masculino', 'Final', 'finalistas', 'Andres Nazar / Felipe Ramirez', 'Josue Palma / Wilmer Alonso',
  '', 'por_confirmar', '2025-12-21', '504 Express · Turno 3', 'Finalistas verificados. Resultado por confirmar.', 16
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 16
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Masculino', 'Final', 'finalistas', 'Fredy Hernandez / Gerson Castellanos', 'Roberto Aviles / Gabriel Turcios',
  '', 'por_confirmar', '2025-12-21', 'Banco Atlántida · Turno 3', 'Finalistas verificados. Resultado por confirmar.', 17
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 17
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '4ta Cat Masculino', 'Final', 'finalistas', 'Diego Mairena / Angel Bates', 'Orlando Hernandez / Lucas Vijil',
  '', 'por_confirmar', '2025-12-21', 'Banco Atlántida · Turno 4', 'Finalistas verificados. Resultado por confirmar.', 18
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 18
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '1era Cat Femenino', 'Final', 'finalistas', 'Anita Larios / Pia Sierra', 'Fatima Murphy / Pame Sierra',
  '', 'por_confirmar', '2025-12-21', '504 Express · Turno 4', 'Finalistas verificados. Resultado por confirmar.', 19
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 19
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '2da Cat Femenino', 'Final', 'finalistas', 'Dani Quan / Ileana Aguilar', 'Isabella Juarez / Martha Zavala',
  '', 'por_confirmar', '2025-12-21', '504 Express · Turno 2', 'Finalistas verificados. Resultado por confirmar.', 20
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 20
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '3era Cat Femenino', 'Final', 'finalistas', 'Sofia Pineda / Ana Paula Romano', 'Alexa Abate / Belkis Osorto',
  '', 'por_confirmar', '2025-12-21', '504 Express · Turno 1', 'Finalistas verificados. Resultado por confirmar.', 21
from tournaments where slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-caplin-smash-2025' and r.sort_order = 21
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Raúl Banegas', 'Lautaro Pairola', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Raúl Banegas' and p.player2_name = 'Lautaro Pairola'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Oscar Torlacoff', 'Omar Montaldo', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Oscar Torlacoff' and p.player2_name = 'Omar Montaldo'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Joshua González', 'Héctor Murcia', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Joshua González' and p.player2_name = 'Héctor Murcia'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Jessem Ortega', 'José Anariba', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '4ta-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Jessem Ortega' and p.player2_name = 'José Anariba'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Alexa Chinchilla', 'Arianne Chinchilla', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Alexa Chinchilla' and p.player2_name = 'Arianne Chinchilla'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Lorenza Lara', 'Ana Padilla', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Lorenza Lara' and p.player2_name = 'Ana Padilla'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Xiomara Guillén', 'Dulce Tábora', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Xiomara Guillén' and p.player2_name = 'Dulce Tábora'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Tato Torres', 'Chino Morales', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Tato Torres' and p.player2_name = 'Chino Morales'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Nacho Aranda', 'Gabriel Zúniga', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Nacho Aranda' and p.player2_name = 'Gabriel Zúniga'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Andres Nazar', 'Felipe Ramirez', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Andres Nazar' and p.player2_name = 'Felipe Ramirez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Josue Palma', 'Wilmer Alonso', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Josue Palma' and p.player2_name = 'Wilmer Alonso'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Fredy Hernandez', 'Gerson Castellanos', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Fredy Hernandez' and p.player2_name = 'Gerson Castellanos'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Roberto Aviles', 'Gabriel Turcios', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Roberto Aviles' and p.player2_name = 'Gabriel Turcios'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Diego Mairena', 'Angel Bates', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '4ta-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Diego Mairena' and p.player2_name = 'Angel Bates'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Orlando Hernandez', 'Lucas Vijil', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '4ta-cat-masculino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Orlando Hernandez' and p.player2_name = 'Lucas Vijil'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Anita Larios', 'Pia Sierra', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Anita Larios' and p.player2_name = 'Pia Sierra'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Fatima Murphy', 'Pame Sierra', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '1era-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Fatima Murphy' and p.player2_name = 'Pame Sierra'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Dani Quan', 'Ileana Aguilar', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Dani Quan' and p.player2_name = 'Ileana Aguilar'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Isabella Juarez', 'Martha Zavala', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '2da-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Isabella Juarez' and p.player2_name = 'Martha Zavala'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Sofia Pineda', 'Ana Paula Romano', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Sofia Pineda' and p.player2_name = 'Ana Paula Romano'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Alexa Abate', 'Belkis Osorto', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '3era-cat-femenino'
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Alexa Abate' and p.player2_name = 'Belkis Osorto'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americano-padre-hijo-dic-2025', 'Americano Padre-Hijo Christmas Edition (2da Edición)', 'Tegucigalpa', 'Padel Club Honduras',
  '2025-12-20', '2025-12-20', 'completed', false, false, 'Sábado 20 de diciembre de 2025 (10:00 AM – 2:00 PM) Americano familiar Padre-Hijo (premiación 1er y 2do lugar)',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/padre-e-hijo', false,
  'Sábado 20 de diciembre de 2025 (10:00 AM – 2:00 PM)', '', null,
  'Americano familiar Padre-Hijo (premiación 1er y 2do lugar)', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Padre-Hijo', 'padre-hijo', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americano-padre-hijo-dic-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americano-padre-hijo-dic-2025' and c.slug = 'padre-hijo'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/padre-e-hijo', 1
from tournaments where slug = 'pch-americano-padre-hijo-dic-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-americano-padre-hijo-dic-2025' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/padre-e-hijo'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'copa-toyota-bounce-pst-2025', 'Copa Toyota – Bounce (Último torneo PST 2025)', 'San Pedro Sula', 'Bounce Moderna (Bounce Padel Club)',
  '2025-11-14', '2025-11-23', 'completed', false, false, '14–23 de noviembre de 2025 (Finales domingo 23 de noviembre) Fase de grupos + eliminatoria directa (siembras por ranking PST Tour) Chat exportado sin archivos multimedia; contiene los enlaces oficiales de inscripciones (Google Sheets), Tournify y Atrium.',
  'nacional', 'Honduras', 'HNL', 'https://docs.google.com/spreadsheets/d/1j2KyI3bohBPy0nDeLFQ4LIRsKEZQOzPQRkJE320VvSU/edit?usp=sharing', false,
  '14–23 de noviembre de 2025 (Finales domingo 23 de noviembre)', '', null,
  'Fase de grupos + eliminatoria directa (siembras por ranking PST Tour)', 'Bounce Padel Club / Atrium Sports', true
) on conflict (slug) do nothing;
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Toyota', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-toyota-bounce-pst-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-toyota-bounce-pst-2025' and s.name = 'Toyota'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Listado de inscripciones y ranking (Google Sheets)', 'https://docs.google.com/spreadsheets/d/1j2KyI3bohBPy0nDeLFQ4LIRsKEZQOzPQRkJE320VvSU/edit?usp=sharing', 1
from tournaments where slug = 'copa-toyota-bounce-pst-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-toyota-bounce-pst-2025' and l.url = 'https://docs.google.com/spreadsheets/d/1j2KyI3bohBPy0nDeLFQ4LIRsKEZQOzPQRkJE320VvSU/edit?usp=sharing'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Calendario Tournify', 'https://www.tournify.es/live/copatoyota', 2
from tournaments where slug = 'copa-toyota-bounce-pst-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-toyota-bounce-pst-2025' and l.url = 'https://www.tournify.es/live/copatoyota'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Livescore Atrium', 'https://atriumhn.com/games', 3
from tournaments where slug = 'copa-toyota-bounce-pst-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-toyota-bounce-pst-2025' and l.url = 'https://atriumhn.com/games'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-jetstereo-slam-2025', 'End of Year – Jetstereo Slam powered by JBL', 'Tegucigalpa', 'Padel Club Honduras',
  '2025-11-07', '2025-11-16', 'completed', false, false, '7–16 de noviembre de 2025 (Finales domingo 16 de noviembre desde 2:00 PM) Fase de grupos + cuartos, semifinales, 3er lugar y finales Todos los enfrentamientos de finales y 3er lugar del domingo 16 de noviembre fueron verificados en el arte oficial (00000455).',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/jetstereoslam', false,
  '7–16 de noviembre de 2025 (Finales domingo 16 de noviembre desde 2:00 PM)', '', null,
  'Fase de grupos + cuartos, semifinales, 3er lugar y finales', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '1era Masculino', '1era-masculino', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '1era-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '2da Masculino', '2da-masculino', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '2da-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '3ra Masculino', '3ra-masculino', 3, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '3ra-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '4ta Masculino', '4ta-masculino', 4, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '4ta-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '+40 Masculino', '40-masculino', 5, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '40-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '1era Femenino', '1era-femenino', 6, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '1era-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '2da Femenino', '2da-femenino', 7, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '2da-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '3ra Femenino', '3ra-femenino', 8, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '3ra-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino (Final Cancha Ficohsa Turno 5)', 'masculino-final-cancha-ficohsa-turno-5', 9, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = 'masculino-final-cancha-ficohsa-turno-5'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Femenino (Final Cancha Ficohsa Turno 4)', 'femenino-final-cancha-ficohsa-turno-4', 10, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = 'femenino-final-cancha-ficohsa-turno-4'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino (Final Cancha Ficohsa Turno 3)', 'masculino-final-cancha-ficohsa-turno-3', 11, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = 'masculino-final-cancha-ficohsa-turno-3'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Femenino (Final Cancha Ficohsa Turno 2)', 'femenino-final-cancha-ficohsa-turno-2', 12, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = 'femenino-final-cancha-ficohsa-turno-2'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino (Final Cancha Ficohsa Turno 1)', 'masculino-final-cancha-ficohsa-turno-1', 13, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = 'masculino-final-cancha-ficohsa-turno-1'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '+40 Masculino (Final Cancha Pronto Turno 2)', '40-masculino-final-cancha-pronto-turno-2', 14, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = '40-masculino-final-cancha-pronto-turno-2'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino (Final Cancha Pronto Turno 3)', 'masculino-final-cancha-pronto-turno-3', 15, 32, 0, 0, 'navy'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = 'masculino-final-cancha-pronto-turno-3'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Femenino (Final Cancha Pronto Turno 4)', 'femenino-final-cancha-pronto-turno-4', 16, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = 'femenino-final-cancha-pronto-turno-4'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino 1era (3er lugar)', 'masculino-1era-3er-lugar', 17, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and c.slug = 'masculino-1era-3er-lugar'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Jetstereo', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Jetstereo'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'JBL', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'JBL'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Ron Flor de Caña', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Ron Flor de Caña'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Padelspot', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Padelspot'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Estrella Galicia', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Estrella Galicia'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Pa'' Comer Algo', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Pa'' Comer Algo'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Power', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Power'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Ficohsa', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Ficohsa'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Pronto', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Pronto'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Toyota', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and s.name = 'Toyota'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/jetstereoslam', 1
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/jetstereoslam'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DQIX_22D7DR/?igsh=MWx6c2h6bGc1Mm9xaw==', 2
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and l.url = 'https://www.instagram.com/p/DQIX_22D7DR/?igsh=MWx6c2h6bGc1Mm9xaw=='
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masculino (Final Cancha Ficohsa Turno 5)', 'Final', 'finalistas', 'Raul Banegas / Tato Torres', 'Gabriel Zuniga / Nacho Aranda',
  '', 'por_confirmar', '2025-11-16', 'Ficohsa', 'Finalistas verificados. Resultado por confirmar.', 1
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Femenino (Final Cancha Ficohsa Turno 4)', 'Final', 'finalistas', 'Pamela Sierra / Pia Sierra', 'Gloria Cruz / Gaby del Campo',
  '', 'por_confirmar', '2025-11-16', 'Ficohsa', 'Finalistas verificados. Resultado por confirmar.', 2
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 2
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masculino (Final Cancha Ficohsa Turno 3)', 'Final', 'finalistas', 'Raul Suazo / Josue Palma', 'David Perdomo / Jose Flores',
  '', 'por_confirmar', '2025-11-16', 'Ficohsa', 'Finalistas verificados. Resultado por confirmar.', 3
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 3
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Femenino (Final Cancha Ficohsa Turno 2)', 'Final', 'finalistas', 'Lorenza Lara / Isabella Juarez', 'Martha Zavala / Nelly Pineda',
  '', 'por_confirmar', '2025-11-16', 'Ficohsa', 'Finalistas verificados. Resultado por confirmar.', 4
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 4
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masculino (Final Cancha Ficohsa Turno 1)', 'Final', 'finalistas', 'Roberto Aviles / Carlos Gallardo', 'Ricardo Diaz / Gabriel Hernandez',
  '', 'por_confirmar', '2025-11-16', 'Ficohsa', 'Finalistas verificados. Resultado por confirmar.', 5
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 5
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '+40 Masculino (Final Cancha Pronto Turno 2)', 'Final', 'finalistas', 'Oscar Torlacoff / Omar Montaldo', 'Alberto Lainez / Manuel Lopez',
  '', 'por_confirmar', '2025-11-16', 'Pronto', 'Finalistas verificados. Resultado por confirmar.', 6
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 6
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masculino (Final Cancha Pronto Turno 3)', 'Final', 'finalistas', 'Jorge Sierra / Rober Gernat', 'Valentin Mejia / Jose Vijil',
  '', 'por_confirmar', '2025-11-16', 'Pronto', 'Finalistas verificados. Resultado por confirmar.', 7
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 7
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Femenino (Final Cancha Pronto Turno 4)', 'Final', 'finalistas', 'Maria Gabriela Pineda / Maria Fernandez', 'Ana Paula Romano / Sofia Pineda',
  '', 'por_confirmar', '2025-11-16', 'Pronto', 'Finalistas verificados. Resultado por confirmar.', 8
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 8
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Masculino 1era (3er lugar)', '3er Lugar', '', 'Kike Lacayo / Junior Mendez', 'Pablo Tellier / Jose Ramirez',
  '', 'por_confirmar', '2025-11-16', 'Pronto', 'Cruce verificado. Resultado por confirmar.', 9
from tournaments where slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-jetstereo-slam-2025' and r.sort_order = 9
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Raul Banegas', 'Tato Torres', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-final-cancha-ficohsa-turno-5'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Raul Banegas' and p.player2_name = 'Tato Torres'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Gabriel Zuniga', 'Nacho Aranda', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-final-cancha-ficohsa-turno-5'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Gabriel Zuniga' and p.player2_name = 'Nacho Aranda'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Pamela Sierra', 'Pia Sierra', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'femenino-final-cancha-ficohsa-turno-4'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Pamela Sierra' and p.player2_name = 'Pia Sierra'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Gloria Cruz', 'Gaby del Campo', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'femenino-final-cancha-ficohsa-turno-4'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Gloria Cruz' and p.player2_name = 'Gaby del Campo'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Raul Suazo', 'Josue Palma', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-final-cancha-ficohsa-turno-3'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Raul Suazo' and p.player2_name = 'Josue Palma'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'David Perdomo', 'Jose Flores', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-final-cancha-ficohsa-turno-3'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'David Perdomo' and p.player2_name = 'Jose Flores'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Lorenza Lara', 'Isabella Juarez', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'femenino-final-cancha-ficohsa-turno-2'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Lorenza Lara' and p.player2_name = 'Isabella Juarez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Martha Zavala', 'Nelly Pineda', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'femenino-final-cancha-ficohsa-turno-2'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Martha Zavala' and p.player2_name = 'Nelly Pineda'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Roberto Aviles', 'Carlos Gallardo', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-final-cancha-ficohsa-turno-1'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Roberto Aviles' and p.player2_name = 'Carlos Gallardo'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Ricardo Diaz', 'Gabriel Hernandez', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-final-cancha-ficohsa-turno-1'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Ricardo Diaz' and p.player2_name = 'Gabriel Hernandez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Oscar Torlacoff', 'Omar Montaldo', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '40-masculino-final-cancha-pronto-turno-2'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Oscar Torlacoff' and p.player2_name = 'Omar Montaldo'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Alberto Lainez', 'Manuel Lopez', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '40-masculino-final-cancha-pronto-turno-2'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Alberto Lainez' and p.player2_name = 'Manuel Lopez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Jorge Sierra', 'Rober Gernat', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-final-cancha-pronto-turno-3'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Jorge Sierra' and p.player2_name = 'Rober Gernat'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Valentin Mejia', 'Jose Vijil', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'masculino-final-cancha-pronto-turno-3'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Valentin Mejia' and p.player2_name = 'Jose Vijil'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Maria Gabriela Pineda', 'Maria Fernandez', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'femenino-final-cancha-pronto-turno-4'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Maria Gabriela Pineda' and p.player2_name = 'Maria Fernandez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Ana Paula Romano', 'Sofia Pineda', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'femenino-final-cancha-pronto-turno-4'
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Ana Paula Romano' and p.player2_name = 'Sofia Pineda'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-padel-teams-battle-oct-2025', 'Padel Teams Battle 2025', 'Tegucigalpa', 'Padel Club Honduras',
  '2025-10-03', '2025-10-12', 'completed', false, false, 'Principiantes: 3–5 de octubre 2025 | Intermedio & Avanzados: 10–12 de octubre 2025 Equipos mixtos de 4 jugadores (2 hombres + 2 mujeres)',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/padel-team-battle--principiantes', false,
  'Principiantes: 3–5 de octubre 2025 | Intermedio & Avanzados: 10–12 de octubre 2025', '', null,
  'Equipos mixtos de 4 jugadores (2 hombres + 2 mujeres)', 'Padel Club Honduras (coordinado por Sofi Clare)', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Principiantes', 'principiantes', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-padel-teams-battle-oct-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-padel-teams-battle-oct-2025' and c.slug = 'principiantes'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Intermedio & Avanzados', 'intermedio-avanzados', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-padel-teams-battle-oct-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-padel-teams-battle-oct-2025' and c.slug = 'intermedio-avanzados'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint Principiantes', 'https://padelclubhonduras.playbypoint.com/programs/padel-team-battle--principiantes', 1
from tournaments where slug = 'pch-padel-teams-battle-oct-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-padel-teams-battle-oct-2025' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/padel-team-battle--principiantes'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-mixed-padel-cup-2025', 'Mixed Padel Cup (1ra Edición) presentada por Betcris', 'Tegucigalpa', 'Padel Club Honduras',
  '2025-09-08', '2025-09-13', 'completed', false, false, '8–13 de septiembre de 2025 (6 días; Finales sábado 13 de septiembre) Torneo mixto de 6 días Primer torneo mixto de 6 días en Padel Club Honduras.',
  'nacional', 'Honduras', 'HNL', 'https://padelclubhonduras.playbypoint.com/programs/mixed-padel-cup', false,
  '8–13 de septiembre de 2025 (6 días; Finales sábado 13 de septiembre)', 'L 36,000 en efectivo (L 24,000 a 1ros lugares + L 12,000 a 2dos lugares) + Kit NutriSpot (L 2,000), Gift Card NUMA (L 500), Pack de Jugos Mood y Cerveza 1906 / Estrella Galicia.', 36000,
  'Torneo mixto de 6 días', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría A (Mixto)', 'categoria-a-mixto', 1, 32, 10000, 5000, 'lime'
from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and c.slug = 'categoria-a-mixto'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría B (Mixto)', 'categoria-b-mixto', 2, 32, 8000, 4000, 'teal'
from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and c.slug = 'categoria-b-mixto'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Categoría C (Mixto)', 'categoria-c-mixto', 3, 32, 6000, 3000, 'navy'
from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and c.slug = 'categoria-c-mixto'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Betcris', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and s.name = 'Betcris'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Padelspot / NutriSpot', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and s.name = 'Padelspot / NutriSpot'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Mood', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and s.name = 'Mood'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Estrella Galicia', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and s.name = 'Estrella Galicia'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Numa', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and s.name = 'Numa'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Tecnifibre', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and s.name = 'Tecnifibre'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Playbypoint', 'https://padelclubhonduras.playbypoint.com/programs/mixed-padel-cup', 1
from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and l.url = 'https://padelclubhonduras.playbypoint.com/programs/mixed-padel-cup'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram', 'https://www.instagram.com/p/DN05NAfYlMo/?igsh=bTN5amc1OWE2M3Nx', 2
from tournaments where slug = 'pch-mixed-padel-cup-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'pch-mixed-padel-cup-2025' and l.url = 'https://www.instagram.com/p/DN05NAfYlMo/?igsh=bTN5amc1OWE2M3Nx'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'copa-auto-excel-og-padel-2025', 'Copa Auto Excel (Copa Excel – OG Padel)', 'Tegucigalpa', 'OG Padel Club',
  '2025-08-29', '2025-09-07', 'completed', false, false, '29 de agosto – 7 de septiembre de 2025 (Cuartos 5 sep; Semis/Finales 6–7 sep) Fase de grupos (2 sets a 6 sin AD + match tie-break a 10); desde 4tos de final 2 de 3 sets completos con AD Incluye PDF de reglamento oficial (7 páginas) y calendario PDF del sábado 30 de agosto. Resultados y ganadores no fueron escritos en texto en el chat.',
  'nacional', 'Honduras', 'HNL', 'https://atriumhn.com/games', false,
  '29 de agosto – 7 de septiembre de 2025 (Cuartos 5 sep; Semis/Finales 6–7 sep)', 'Rifa de 3 Seguros contra Accidentes por 1 año cortesía de Aseguro; terapias Therafit; Padel Pong Estrella Galicia; casillero Encargho Express.', null,
  'Fase de grupos (2 sets a 6 sin AD + match tie-break a 10); desde 4tos de final 2 de 3 sets completos con AD', 'OG Padel Club / Atrium Sports', true
) on conflict (slug) do nothing;
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Auto Excel', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-auto-excel-og-padel-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-auto-excel-og-padel-2025' and s.name = 'Auto Excel'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Aseguro', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-auto-excel-og-padel-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-auto-excel-og-padel-2025' and s.name = 'Aseguro'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Estrella Galicia', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-auto-excel-og-padel-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-auto-excel-og-padel-2025' and s.name = 'Estrella Galicia'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Therafit', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-auto-excel-og-padel-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-auto-excel-og-padel-2025' and s.name = 'Therafit'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Encargho Express', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-auto-excel-og-padel-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-auto-excel-og-padel-2025' and s.name = 'Encargho Express'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Scoreboard en vivo Atrium', 'https://atriumhn.com/games', 1
from tournaments where slug = 'copa-auto-excel-og-padel-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-auto-excel-og-padel-2025' and l.url = 'https://atriumhn.com/games'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Matchi.tv Cancha Estadio (Finales 7 sep)', 'https://matchi.tv/watch?s=98xhpuseqzo', 2
from tournaments where slug = 'copa-auto-excel-og-padel-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-auto-excel-og-padel-2025' and l.url = 'https://matchi.tv/watch?s=98xhpuseqzo'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-40-masters-team-cup-2025', '40+ Masters Team Cup 2025', 'Tegucigalpa', 'Padel Club Honduras',
  '2025-09-03', '2025-09-03', 'completed', false, false, 'Gran Final miércoles 3 de septiembre de 2025 (6:00 PM) Torneo por equipos +40',
  'nacional', 'Honduras', 'HNL', '', false,
  'Gran Final miércoles 3 de septiembre de 2025 (6:00 PM)', '', null,
  'Torneo por equipos +40', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '+40 Masters (Equipos)', '40-masters-equipos', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-40-masters-team-cup-2025' and c.slug = '40-masters-equipos'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, '+40 Masters', '40-masters', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-40-masters-team-cup-2025' and c.slug = '40-masters'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Cable Color', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-40-masters-team-cup-2025' and s.name = 'Cable Color'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, '4 A Solutions', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-40-masters-team-cup-2025' and s.name = '4 A Solutions'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'La Rivera', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-40-masters-team-cup-2025' and s.name = 'La Rivera'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Canchas Deportivas de Honduras', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-40-masters-team-cup-2025' and s.name = 'Canchas Deportivas de Honduras'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Navitek', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-40-masters-team-cup-2025' and s.name = 'Navitek'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, '+40 Masters', 'Gran Final', 'finalistas', 'Omar Montaldo / Oscar Torlacoff (Navitek)', 'Miguel Flores / Fito Raquel (4 A Solutions)',
  '', 'por_confirmar', '2025-09-03', 'Padel Club Honduras · 6:00 PM', 'Finalistas verificados. Resultado por confirmar.', 1
from tournaments where slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-40-masters-team-cup-2025' and r.sort_order = 1
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Omar Montaldo', 'Oscar Torlacoff (Navitek)', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '40-masters'
where t.slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Omar Montaldo' and p.player2_name = 'Oscar Torlacoff (Navitek)'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Miguel Flores', 'Fito Raquel (4 A Solutions)', 'Padel Club Honduras', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = '40-masters'
where t.slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Miguel Flores' and p.player2_name = 'Fito Raquel (4 A Solutions)'
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'pch-americano-express-ago-2025', 'Americano Express – Masculino Avanzado (con Joaquín Saura)', 'Tegucigalpa', 'Padel Club Honduras',
  '2025-08-16', '2025-08-16', 'completed', false, false, 'Sábado 16 de agosto de 2025 (2:00 PM) Americano Express (formato rápido rotativo; incluyó participación de Joaquín Saura, campeón Fabrice Pastor 500 2024) Parte de la agenda del 14–16 de agosto 2025 con clínicas y partido de exhibición con Joaquín Saura.',
  'nacional', 'Honduras', 'HNL', '', false,
  'Sábado 16 de agosto de 2025 (2:00 PM)', 'Kit de bienvenida Betcris', null,
  'Americano Express (formato rápido rotativo; incluyó participación de Joaquín Saura, campeón Fabrice Pastor 500 2024)', 'Padel Club Honduras', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Masculino Avanzado (e intermedios altos)', 'masculino-avanzado-e-intermedios-altos', 1, 32, 0, 0, 'lime'
from tournaments where slug = 'pch-americano-express-ago-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americano-express-ago-2025' and c.slug = 'masculino-avanzado-e-intermedios-altos'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Exhibición', 'exhibicion', 2, 32, 0, 0, 'teal'
from tournaments where slug = 'pch-americano-express-ago-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'pch-americano-express-ago-2025' and c.slug = 'exhibicion'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Betcris', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-americano-express-ago-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-americano-express-ago-2025' and s.name = 'Betcris'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Flor de Caña', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-americano-express-ago-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-americano-express-ago-2025' and s.name = 'Flor de Caña'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Estrella Galicia', 'oficial', '#14b8a6', 1 from tournaments where slug = 'pch-americano-express-ago-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'pch-americano-express-ago-2025' and s.name = 'Estrella Galicia'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Exhibición', 'Exhibition Match', '', 'Nacho Aranda / Denis Novello', 'Joaquín Saura / Álvaro Jofré',
  '', 'por_confirmar', '2025-08-15', 'Padel Club Honduras · 7:30 PM', 'Cruce verificado. Resultado por confirmar.', 1
from tournaments where slug = 'pch-americano-express-ago-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'pch-americano-express-ago-2025' and r.sort_order = 1
  );
insert into tournaments (
  slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required, dates_text, prize_notes, prize_purse_cash,
  format_text, organizer, archive
) values (
  'copa-atlantida-smash-2025', 'Copa Atlántida 2025', 'Tegucigalpa', 'Smash Padel Club',
  '2025-08-03', '2025-08-10', 'completed', false, false, 'Agosto 2025 (chat activo 3–10 de agosto; Semifinales sábado 9 ago, Finales domingo 10 de agosto) Fase de grupos + llaves eliminatorias + partidos por 3er lugar y finales Podios completos (1º, 2º y 3º lugar) y bolsa de premios verificados para las 6 categorías.',
  'nacional', 'Honduras', 'HNL', 'https://www.instagram.com/reel/DNO3VIgh__A/?igsh=b3ZlcGg2MmIxeGdr', false,
  'Agosto 2025 (chat activo 3–10 de agosto; Semifinales sábado 9 ago, Finales domingo 10 de agosto)', 'L 100,500 en efectivo (L 67,000 a 1ros lugares + L 33,500 a 2dos lugares) + 4,800 Club Credits (800 CC a cada 3er lugar) + gift cards Padel Gear, Numa, kits Nutrispot/Padelspot, Therafit, Flor de Caña 15 años, Gelazul y Café Apapuerta.', 100500,
  'Fase de grupos + llaves eliminatorias + partidos por 3er lugar y finales', 'Smash Padel Club', true
) on conflict (slug) do nothing;
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Avanzado Masculino', 'avanzado-masculino', 1, 32, 15000, 7500, 'lime'
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and c.slug = 'avanzado-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Intermedio Masculino', 'intermedio-masculino', 2, 32, 12000, 6000, 'teal'
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and c.slug = 'intermedio-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Principiante Masculino', 'principiante-masculino', 3, 32, 10000, 5000, 'navy'
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and c.slug = 'principiante-masculino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Avanzado Femenino', 'avanzado-femenino', 4, 32, 12000, 6000, 'lime'
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and c.slug = 'avanzado-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Intermedio Femenino', 'intermedio-femenino', 5, 32, 10000, 5000, 'teal'
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and c.slug = 'intermedio-femenino'
  );
insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select id, 'Principiante Femenino', 'principiante-femenino', 6, 32, 8000, 4000, 'navy'
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from categories c join tournaments t on t.id = c.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and c.slug = 'principiante-femenino'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Banco Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Banco Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'AFP Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'AFP Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Leasing Atlántida', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Leasing Atlántida'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, '504 Express', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = '504 Express'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Padelspot / Nutrispot', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Padelspot / Nutrispot'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Numa', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Numa'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Tecnifibre', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Tecnifibre'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Café Apapuerta', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Café Apapuerta'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Therafit', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Therafit'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Padel Gear', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Padel Gear'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Gelazul', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Gelazul'
  );
insert into sponsors (tournament_id, name, tier, accent, sort_order)
select id, 'Ron Flor de Caña', 'oficial', '#14b8a6', 1 from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from sponsors s join tournaments t on t.id = s.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and s.name = 'Ron Flor de Caña'
  );
insert into tournament_links (tournament_id, label, url, sort_order)
select id, 'Instagram Reel', 'https://www.instagram.com/reel/DNO3VIgh__A/?igsh=b3ZlcGg2MmIxeGdr', 1
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_links l join tournaments t on t.id = l.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and l.url = 'https://www.instagram.com/reel/DNO3VIgh__A/?igsh=b3ZlcGg2MmIxeGdr'
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Avanzado Masculino', 'Podio', 'campeon', 'Nacho Aranda / Gabriel Zúniga', 'Denis Novello / Marcos Junco',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 1
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 1
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Avanzado Masculino', 'Podio', 'subcampeon', 'Denis Novello / Marcos Junco', 'Nacho Aranda / Gabriel Zúniga',
  '', 'verificado', null, '', 'Subcampeón verificado. Marcador no publicado en el archivo.', 2
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 2
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Avanzado Masculino', 'Podio', 'tercero', 'Pedro Pineda / Raúl Banegas', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 3
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 3
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Intermedio Masculino', 'Podio', 'campeon', 'Sebastián Funes / Mario Richmagui', 'Diego Palacios / Roberto Figueroa',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 4
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 4
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Intermedio Masculino', 'Podio', 'subcampeon', 'Diego Palacios / Roberto Figueroa', 'Sebastián Funes / Mario Richmagui',
  '', 'verificado', null, '', 'Subcampeón verificado. Marcador no publicado en el archivo.', 5
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 5
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Intermedio Masculino', 'Podio', 'tercero', 'Andrés Nazar / Christian Castillo', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 6
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 6
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Principiante Masculino', 'Podio', 'campeon', 'José Bueso / Pavel Vasquez', 'David Rivas / Nick Hernandez',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 7
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 7
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Principiante Masculino', 'Podio', 'subcampeon', 'David Rivas / Nick Hernandez', 'José Bueso / Pavel Vasquez',
  '', 'verificado', null, '', 'Subcampeón verificado. Marcador no publicado en el archivo.', 8
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 8
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Principiante Masculino', 'Podio', 'tercero', 'Jeremy Galo / Marlon Duarte', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 9
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 9
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Avanzado Femenino', 'Podio', 'campeon', 'Pamela Sierra / Arianne Chinchilla', 'Eloísa Sarmiento / Gloria Cruz',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 10
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 10
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Avanzado Femenino', 'Podio', 'subcampeon', 'Eloísa Sarmiento / Gloria Cruz', 'Pamela Sierra / Arianne Chinchilla',
  '', 'verificado', null, '', 'Subcampeón verificado. Marcador no publicado en el archivo.', 11
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 11
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Avanzado Femenino', 'Podio', 'tercero', 'Pia Sierra / Anita Larios', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 12
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 12
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Intermedio Femenino', 'Podio', 'campeon', 'Nelly Pineda / Martha Zavala', 'Isabella Juarez / Miriam Khury',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 13
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 13
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Intermedio Femenino', 'Podio', 'subcampeon', 'Isabella Juarez / Miriam Khury', 'Nelly Pineda / Martha Zavala',
  '', 'verificado', null, '', 'Subcampeón verificado. Marcador no publicado en el archivo.', 14
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 14
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Intermedio Femenino', 'Podio', 'tercero', 'Lorenza Lara / Tatiana Burgos', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 15
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 15
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Principiante Femenino', 'Podio', 'campeon', 'Andrea Hernández / Rocio Díaz', 'Silvia Vallecillos / Alexa Abate',
  '', 'verificado', null, '', 'Campeón verificado. Marcador no publicado en el archivo.', 16
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 16
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Principiante Femenino', 'Podio', 'subcampeon', 'Silvia Vallecillos / Alexa Abate', 'Andrea Hernández / Rocio Díaz',
  '', 'verificado', null, '', 'Subcampeón verificado. Marcador no publicado en el archivo.', 17
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 17
  );
insert into tournament_results (
  tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, match_date, court, notes, sort_order
)
select id, 'Principiante Femenino', 'Podio', 'tercero', 'Mary Lacayo / Sarah Serrano', '',
  '', 'verificado', null, '', 'Tercer lugar verificado.', 18
from tournaments where slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from tournament_results r join tournaments t on t.id = r.tournament_id
    where t.slug = 'copa-atlantida-smash-2025' and r.sort_order = 18
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Nacho Aranda', 'Gabriel Zúniga', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'avanzado-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Nacho Aranda' and p.player2_name = 'Gabriel Zúniga'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Denis Novello', 'Marcos Junco', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'avanzado-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Denis Novello' and p.player2_name = 'Marcos Junco'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Pedro Pineda', 'Raúl Banegas', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'avanzado-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Pedro Pineda' and p.player2_name = 'Raúl Banegas'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Sebastián Funes', 'Mario Richmagui', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'intermedio-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Sebastián Funes' and p.player2_name = 'Mario Richmagui'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Diego Palacios', 'Roberto Figueroa', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'intermedio-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Diego Palacios' and p.player2_name = 'Roberto Figueroa'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Andrés Nazar', 'Christian Castillo', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'intermedio-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Andrés Nazar' and p.player2_name = 'Christian Castillo'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'José Bueso', 'Pavel Vasquez', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'principiante-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'José Bueso' and p.player2_name = 'Pavel Vasquez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'David Rivas', 'Nick Hernandez', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'principiante-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'David Rivas' and p.player2_name = 'Nick Hernandez'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Jeremy Galo', 'Marlon Duarte', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'principiante-masculino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Jeremy Galo' and p.player2_name = 'Marlon Duarte'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Pamela Sierra', 'Arianne Chinchilla', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'avanzado-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Pamela Sierra' and p.player2_name = 'Arianne Chinchilla'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Eloísa Sarmiento', 'Gloria Cruz', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'avanzado-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Eloísa Sarmiento' and p.player2_name = 'Gloria Cruz'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Pia Sierra', 'Anita Larios', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'avanzado-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Pia Sierra' and p.player2_name = 'Anita Larios'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Nelly Pineda', 'Martha Zavala', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'intermedio-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Nelly Pineda' and p.player2_name = 'Martha Zavala'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Isabella Juarez', 'Miriam Khury', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'intermedio-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Isabella Juarez' and p.player2_name = 'Miriam Khury'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Lorenza Lara', 'Tatiana Burgos', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'intermedio-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Lorenza Lara' and p.player2_name = 'Tatiana Burgos'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Andrea Hernández', 'Rocio Díaz', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'principiante-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Andrea Hernández' and p.player2_name = 'Rocio Díaz'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Silvia Vallecillos', 'Alexa Abate', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'principiante-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Silvia Vallecillos' and p.player2_name = 'Alexa Abate'
  );
insert into pairs (tournament_id, category_id, player1_name, player2_name, club, city, payment_status, notes)
select t.id, c.id, 'Mary Lacayo', 'Sarah Serrano', 'Smash Padel Club', 'Tegucigalpa', 'pagado', 'Archivo verificado'
from tournaments t
join categories c on c.tournament_id = t.id and c.slug = 'principiante-femenino'
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from pairs p
    where p.tournament_id = t.id and p.category_id = c.id
      and p.player1_name = 'Mary Lacayo' and p.player2_name = 'Sarah Serrano'
  );
insert into players (full_name, city, category, status)
select 'Raúl Banegas', 'Tegucigalpa', '1era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Raúl Banegas'));
insert into players (full_name, city, category, status)
select 'José Riso', 'Tegucigalpa', '1era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('José Riso'));
insert into players (full_name, city, category, status)
select 'Pablo Tellier', 'Tegucigalpa', '1era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Pablo Tellier'));
insert into players (full_name, city, category, status)
select 'Jeovany Sosa', 'Tegucigalpa', '1era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Jeovany Sosa'));
insert into players (full_name, city, category, status)
select 'Dowal Cedeño', 'Tegucigalpa', '2da Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Dowal Cedeño'));
insert into players (full_name, city, category, status)
select 'Mario Cedeño', 'Tegucigalpa', '2da Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Mario Cedeño'));
insert into players (full_name, city, category, status)
select 'Fernando Claros', 'Tegucigalpa', '2da Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Fernando Claros'));
insert into players (full_name, city, category, status)
select 'Luis Geromini', 'Tegucigalpa', '2da Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Luis Geromini'));
insert into players (full_name, city, category, status)
select 'Rafael Abadie', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Rafael Abadie'));
insert into players (full_name, city, category, status)
select 'David Rivas', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('David Rivas'));
insert into players (full_name, city, category, status)
select 'Nick Hernandez', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Nick Hernandez'));
insert into players (full_name, city, category, status)
select 'Pavel Baquis', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Pavel Baquis'));
insert into players (full_name, city, category, status)
select 'Juan Pablo Franco', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Juan Pablo Franco'));
insert into players (full_name, city, category, status)
select 'Flavio Idiaquez', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Flavio Idiaquez'));
insert into players (full_name, city, category, status)
select 'Carlos Burgos', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Carlos Burgos'));
insert into players (full_name, city, category, status)
select 'Oscar Torlacoff', 'Tegucigalpa', '+40 Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Oscar Torlacoff'));
insert into players (full_name, city, category, status)
select 'Omar Montaldo', 'Tegucigalpa', '+40 Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Omar Montaldo'));
insert into players (full_name, city, category, status)
select 'Alberto Lainez', 'Tegucigalpa', '+40 Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Alberto Lainez'));
insert into players (full_name, city, category, status)
select 'Gloria Cruz', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Gloria Cruz'));
insert into players (full_name, city, category, status)
select 'Sofia Clare', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Sofia Clare'));
insert into players (full_name, city, category, status)
select 'Pamela Sierra', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Pamela Sierra'));
insert into players (full_name, city, category, status)
select 'Ana Fortin', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Ana Fortin'));
insert into players (full_name, city, category, status)
select 'Sarah Serrano', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Sarah Serrano'));
insert into players (full_name, city, category, status)
select 'Cristine Morales', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Cristine Morales'));
insert into players (full_name, city, category, status)
select 'Belkis Osorio', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Belkis Osorio'));
insert into players (full_name, city, category, status)
select 'Xiomara Guillen', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Xiomara Guillen'));
insert into players (full_name, city, category, status)
select 'Lucia Lobo', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Lucia Lobo'));
insert into players (full_name, city, category, status)
select 'Dixia Mossi', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Dixia Mossi'));
insert into players (full_name, city, category, status)
select 'Anabella Juarez', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Anabella Juarez'));
insert into players (full_name, city, category, status)
select 'Antonella Juarez', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Antonella Juarez'));
insert into players (full_name, city, category, status)
select 'Gabriel Zuniga', 'Tegucigalpa', '1era Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Gabriel Zuniga'));
insert into players (full_name, city, category, status)
select 'Darwin Fajardo', 'Tegucigalpa', '1era Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Darwin Fajardo'));
insert into players (full_name, city, category, status)
select 'Luis Maradiaga', 'Tegucigalpa', '2da Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Luis Maradiaga'));
insert into players (full_name, city, category, status)
select 'Douglas Sierra', 'Tegucigalpa', '2da Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Douglas Sierra'));
insert into players (full_name, city, category, status)
select 'Raúl Suazo', 'Tegucigalpa', '2da Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Raúl Suazo'));
insert into players (full_name, city, category, status)
select 'Josué Palma', 'Tegucigalpa', '2da Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Josué Palma'));
insert into players (full_name, city, category, status)
select 'Leo Gutiérrez', 'Tegucigalpa', '3era Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Leo Gutiérrez'));
insert into players (full_name, city, category, status)
select 'Javi Lacayo', 'Tegucigalpa', '3era Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Javi Lacayo'));
insert into players (full_name, city, category, status)
select 'Josué Parada', 'Tegucigalpa', '4ta Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Josué Parada'));
insert into players (full_name, city, category, status)
select 'Geova Sosa', 'Tegucigalpa', '1era Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Geova Sosa'));
insert into players (full_name, city, category, status)
select 'Alejandro Varela', 'Tegucigalpa', '1era Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Alejandro Varela'));
insert into players (full_name, city, category, status)
select 'Franklin García', 'Tegucigalpa', '1era Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Franklin García'));
insert into players (full_name, city, category, status)
select 'Juan Carlos Murillo', 'Tegucigalpa', '2da Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Juan Carlos Murillo'));
insert into players (full_name, city, category, status)
select 'Antonio Álvarez', 'Tegucigalpa', '2da Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Antonio Álvarez'));
insert into players (full_name, city, category, status)
select 'Mario', 'Tegucigalpa', '40+ (7 de octubre)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Mario'));
insert into players (full_name, city, category, status)
select 'Yanuario', 'Tegucigalpa', '40+ (7 de octubre)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Yanuario'));
insert into players (full_name, city, category, status)
select 'David Chávez', 'Tegucigalpa', 'A+', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('David Chávez'));
insert into players (full_name, city, category, status)
select 'Rodrigo Soto', 'Tegucigalpa', 'A', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Rodrigo Soto'));
insert into players (full_name, city, category, status)
select 'Yanuario Paz', 'Tegucigalpa', 'A', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Yanuario Paz'));
insert into players (full_name, city, category, status)
select 'Carlos Gutiérrez', 'Tegucigalpa', 'B', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Carlos Gutiérrez'));
insert into players (full_name, city, category, status)
select 'Jeffry Carrasco', 'Tegucigalpa', 'B', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Jeffry Carrasco'));
insert into players (full_name, city, category, status)
select 'Mariano Pellisari', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Mariano Pellisari'));
insert into players (full_name, city, category, status)
select 'Chino Morales', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Chino Morales'));
insert into players (full_name, city, category, status)
select 'Ivo Alaniz', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Ivo Alaniz'));
insert into players (full_name, city, category, status)
select 'Icaza', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Icaza'));
insert into players (full_name, city, category, status)
select 'Banegas', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Banegas'));
insert into players (full_name, city, category, status)
select 'Alaniz', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Alaniz'));
insert into players (full_name, city, category, status)
select 'Morales', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Morales'));
insert into players (full_name, city, category, status)
select 'Elvir', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Elvir'));
insert into players (full_name, city, category, status)
select 'Sarmiento', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Sarmiento'));
insert into players (full_name, city, category, status)
select 'Riso', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Riso'));
insert into players (full_name, city, category, status)
select 'Pelisari', 'San Pedro Sula', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Pelisari'));
insert into players (full_name, city, category, status)
select 'Ana Padilla', 'Tegucigalpa', 'Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Ana Padilla'));
insert into players (full_name, city, category, status)
select 'Nineth Serrano', 'Tegucigalpa', 'Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Nineth Serrano'));
insert into players (full_name, city, category, status)
select 'Héctor Guevara', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Héctor Guevara'));
insert into players (full_name, city, category, status)
select 'J.C. Murillo', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('J.C. Murillo'));
insert into players (full_name, city, category, status)
select 'JC Suazo', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('JC Suazo'));
insert into players (full_name, city, category, status)
select 'E. Lacayo', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('E. Lacayo'));
insert into players (full_name, city, category, status)
select 'O. Torlacoff', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('O. Torlacoff'));
insert into players (full_name, city, category, status)
select 'K. Owen', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('K. Owen'));
insert into players (full_name, city, category, status)
select 'Octavio Pineda', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Octavio Pineda'));
insert into players (full_name, city, category, status)
select 'Pedro Pineda', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Pedro Pineda'));
insert into players (full_name, city, category, status)
select 'Manuel López', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Manuel López'));
insert into players (full_name, city, category, status)
select 'A. Álvarez', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('A. Álvarez'));
insert into players (full_name, city, category, status)
select 'J. Galo', 'Tegucigalpa', 'Masters & Junior', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('J. Galo'));
insert into players (full_name, city, category, status)
select 'Alexis Medina', 'Tegucigalpa', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Alexis Medina'));
insert into players (full_name, city, category, status)
select 'Julio Arauz', 'Tegucigalpa', 'Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Julio Arauz'));
insert into players (full_name, city, category, status)
select 'Varela', 'Tegucigalpa', 'Masculino Primera', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Varela'));
insert into players (full_name, city, category, status)
select 'Zuniga', 'Tegucigalpa', 'Masculino Primera', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Zuniga'));
insert into players (full_name, city, category, status)
select 'Hernandez', 'Tegucigalpa', 'Masculino Primera', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Hernandez'));
insert into players (full_name, city, category, status)
select 'Lautaro Pairola', 'Tegucigalpa', '1era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Lautaro Pairola'));
insert into players (full_name, city, category, status)
select 'Joshua González', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Joshua González'));
insert into players (full_name, city, category, status)
select 'Héctor Murcia', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Héctor Murcia'));
insert into players (full_name, city, category, status)
select 'Jessem Ortega', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Jessem Ortega'));
insert into players (full_name, city, category, status)
select 'José Anariba', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('José Anariba'));
insert into players (full_name, city, category, status)
select 'Alexa Chinchilla', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Alexa Chinchilla'));
insert into players (full_name, city, category, status)
select 'Arianne Chinchilla', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Arianne Chinchilla'));
insert into players (full_name, city, category, status)
select 'Lorenza Lara', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Lorenza Lara'));
insert into players (full_name, city, category, status)
select 'Dulce Tábora', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Dulce Tábora'));
insert into players (full_name, city, category, status)
select 'Tato Torres', 'Tegucigalpa', '1era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Tato Torres'));
insert into players (full_name, city, category, status)
select 'Nacho Aranda', 'Tegucigalpa', '1era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Nacho Aranda'));
insert into players (full_name, city, category, status)
select 'Andres Nazar', 'Tegucigalpa', '2da Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Andres Nazar'));
insert into players (full_name, city, category, status)
select 'Felipe Ramirez', 'Tegucigalpa', '2da Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Felipe Ramirez'));
insert into players (full_name, city, category, status)
select 'Wilmer Alonso', 'Tegucigalpa', '2da Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Wilmer Alonso'));
insert into players (full_name, city, category, status)
select 'Fredy Hernandez', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Fredy Hernandez'));
insert into players (full_name, city, category, status)
select 'Gerson Castellanos', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Gerson Castellanos'));
insert into players (full_name, city, category, status)
select 'Roberto Aviles', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Roberto Aviles'));
insert into players (full_name, city, category, status)
select 'Gabriel Turcios', 'Tegucigalpa', '3era Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Gabriel Turcios'));
insert into players (full_name, city, category, status)
select 'Diego Mairena', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Diego Mairena'));
insert into players (full_name, city, category, status)
select 'Angel Bates', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Angel Bates'));
insert into players (full_name, city, category, status)
select 'Orlando Hernandez', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Orlando Hernandez'));
insert into players (full_name, city, category, status)
select 'Lucas Vijil', 'Tegucigalpa', '4ta Cat Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Lucas Vijil'));
insert into players (full_name, city, category, status)
select 'Anita Larios', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Anita Larios'));
insert into players (full_name, city, category, status)
select 'Pia Sierra', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Pia Sierra'));
insert into players (full_name, city, category, status)
select 'Fatima Murphy', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Fatima Murphy'));
insert into players (full_name, city, category, status)
select 'Pame Sierra', 'Tegucigalpa', '1era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Pame Sierra'));
insert into players (full_name, city, category, status)
select 'Dani Quan', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Dani Quan'));
insert into players (full_name, city, category, status)
select 'Ileana Aguilar', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Ileana Aguilar'));
insert into players (full_name, city, category, status)
select 'Isabella Juarez', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Isabella Juarez'));
insert into players (full_name, city, category, status)
select 'Martha Zavala', 'Tegucigalpa', '2da Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Martha Zavala'));
insert into players (full_name, city, category, status)
select 'Sofia Pineda', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Sofia Pineda'));
insert into players (full_name, city, category, status)
select 'Ana Paula Romano', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Ana Paula Romano'));
insert into players (full_name, city, category, status)
select 'Alexa Abate', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Alexa Abate'));
insert into players (full_name, city, category, status)
select 'Belkis Osorto', 'Tegucigalpa', '3era Cat Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Belkis Osorto'));
insert into players (full_name, city, category, status)
select 'Gaby del Campo', 'Tegucigalpa', 'Femenino (Final Cancha Ficohsa Turno 4)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Gaby del Campo'));
insert into players (full_name, city, category, status)
select 'David Perdomo', 'Tegucigalpa', 'Masculino (Final Cancha Ficohsa Turno 3)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('David Perdomo'));
insert into players (full_name, city, category, status)
select 'Jose Flores', 'Tegucigalpa', 'Masculino (Final Cancha Ficohsa Turno 3)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Jose Flores'));
insert into players (full_name, city, category, status)
select 'Nelly Pineda', 'Tegucigalpa', 'Femenino (Final Cancha Ficohsa Turno 2)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Nelly Pineda'));
insert into players (full_name, city, category, status)
select 'Carlos Gallardo', 'Tegucigalpa', 'Masculino (Final Cancha Ficohsa Turno 1)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Carlos Gallardo'));
insert into players (full_name, city, category, status)
select 'Ricardo Diaz', 'Tegucigalpa', 'Masculino (Final Cancha Ficohsa Turno 1)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Ricardo Diaz'));
insert into players (full_name, city, category, status)
select 'Gabriel Hernandez', 'Tegucigalpa', 'Masculino (Final Cancha Ficohsa Turno 1)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Gabriel Hernandez'));
insert into players (full_name, city, category, status)
select 'Jorge Sierra', 'Tegucigalpa', 'Masculino (Final Cancha Pronto Turno 3)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Jorge Sierra'));
insert into players (full_name, city, category, status)
select 'Rober Gernat', 'Tegucigalpa', 'Masculino (Final Cancha Pronto Turno 3)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Rober Gernat'));
insert into players (full_name, city, category, status)
select 'Valentin Mejia', 'Tegucigalpa', 'Masculino (Final Cancha Pronto Turno 3)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Valentin Mejia'));
insert into players (full_name, city, category, status)
select 'Jose Vijil', 'Tegucigalpa', 'Masculino (Final Cancha Pronto Turno 3)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Jose Vijil'));
insert into players (full_name, city, category, status)
select 'Maria Gabriela Pineda', 'Tegucigalpa', 'Femenino (Final Cancha Pronto Turno 4)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Maria Gabriela Pineda'));
insert into players (full_name, city, category, status)
select 'Maria Fernandez', 'Tegucigalpa', 'Femenino (Final Cancha Pronto Turno 4)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Maria Fernandez'));
insert into players (full_name, city, category, status)
select 'Kike Lacayo', 'Tegucigalpa', 'Masculino 1era (3er lugar)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Kike Lacayo'));
insert into players (full_name, city, category, status)
select 'Junior Mendez', 'Tegucigalpa', 'Masculino 1era (3er lugar)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Junior Mendez'));
insert into players (full_name, city, category, status)
select 'Jose Ramirez', 'Tegucigalpa', 'Masculino 1era (3er lugar)', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Jose Ramirez'));
insert into players (full_name, city, category, status)
select 'Oscar Torlacoff (Navitek)', 'Tegucigalpa', '+40 Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Oscar Torlacoff (Navitek)'));
insert into players (full_name, city, category, status)
select 'Miguel Flores', 'Tegucigalpa', '+40 Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Miguel Flores'));
insert into players (full_name, city, category, status)
select 'Fito Raquel (4 A Solutions)', 'Tegucigalpa', '+40 Masters', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Fito Raquel (4 A Solutions)'));
insert into players (full_name, city, category, status)
select 'Denis Novello', 'Tegucigalpa', 'Exhibición', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Denis Novello'));
insert into players (full_name, city, category, status)
select 'Joaquín Saura', 'Tegucigalpa', 'Exhibición', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Joaquín Saura'));
insert into players (full_name, city, category, status)
select 'Álvaro Jofré', 'Tegucigalpa', 'Exhibición', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Álvaro Jofré'));
insert into players (full_name, city, category, status)
select 'Marcos Junco', 'Tegucigalpa', 'Avanzado Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Marcos Junco'));
insert into players (full_name, city, category, status)
select 'Sebastián Funes', 'Tegucigalpa', 'Intermedio Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Sebastián Funes'));
insert into players (full_name, city, category, status)
select 'Mario Richmagui', 'Tegucigalpa', 'Intermedio Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Mario Richmagui'));
insert into players (full_name, city, category, status)
select 'Diego Palacios', 'Tegucigalpa', 'Intermedio Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Diego Palacios'));
insert into players (full_name, city, category, status)
select 'Roberto Figueroa', 'Tegucigalpa', 'Intermedio Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Roberto Figueroa'));
insert into players (full_name, city, category, status)
select 'Christian Castillo', 'Tegucigalpa', 'Intermedio Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Christian Castillo'));
insert into players (full_name, city, category, status)
select 'José Bueso', 'Tegucigalpa', 'Principiante Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('José Bueso'));
insert into players (full_name, city, category, status)
select 'Pavel Vasquez', 'Tegucigalpa', 'Principiante Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Pavel Vasquez'));
insert into players (full_name, city, category, status)
select 'Jeremy Galo', 'Tegucigalpa', 'Principiante Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Jeremy Galo'));
insert into players (full_name, city, category, status)
select 'Marlon Duarte', 'Tegucigalpa', 'Principiante Masculino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Marlon Duarte'));
insert into players (full_name, city, category, status)
select 'Eloísa Sarmiento', 'Tegucigalpa', 'Avanzado Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Eloísa Sarmiento'));
insert into players (full_name, city, category, status)
select 'Miriam Khury', 'Tegucigalpa', 'Intermedio Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Miriam Khury'));
insert into players (full_name, city, category, status)
select 'Tatiana Burgos', 'Tegucigalpa', 'Intermedio Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Tatiana Burgos'));
insert into players (full_name, city, category, status)
select 'Andrea Hernández', 'Tegucigalpa', 'Principiante Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Andrea Hernández'));
insert into players (full_name, city, category, status)
select 'Rocio Díaz', 'Tegucigalpa', 'Principiante Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Rocio Díaz'));
insert into players (full_name, city, category, status)
select 'Silvia Vallecillos', 'Tegucigalpa', 'Principiante Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Silvia Vallecillos'));
insert into players (full_name, city, category, status)
select 'Mary Lacayo', 'Tegucigalpa', 'Principiante Femenino', 'normal'
where not exists (select 1 from players where lower(full_name) = lower('Mary Lacayo'));
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Raúl Banegas', '1era Cat Masculino', t.id, 'José Riso', 'Pablo Tellier / Jeovany Sosa', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Raúl Banegas')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Raúl Banegas')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'José Riso', '1era Cat Masculino', t.id, 'Raúl Banegas', 'Pablo Tellier / Jeovany Sosa', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('José Riso')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('José Riso')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pablo Tellier', '1era Cat Masculino', t.id, 'Jeovany Sosa', 'Raúl Banegas / José Riso', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pablo Tellier')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pablo Tellier')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Jeovany Sosa', '1era Cat Masculino', t.id, 'Pablo Tellier', 'Raúl Banegas / José Riso', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Jeovany Sosa')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Jeovany Sosa')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Dowal Cedeño', '2da Cat Masculino', t.id, 'Mario Cedeño', 'Fernando Claros / Luis Geromini', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Dowal Cedeño')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Dowal Cedeño')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Mario Cedeño', '2da Cat Masculino', t.id, 'Dowal Cedeño', 'Fernando Claros / Luis Geromini', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Mario Cedeño')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Mario Cedeño')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Fernando Claros', '2da Cat Masculino', t.id, 'Luis Geromini', 'Dowal Cedeño / Mario Cedeño', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Fernando Claros')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Fernando Claros')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Luis Geromini', '2da Cat Masculino', t.id, 'Fernando Claros', 'Dowal Cedeño / Mario Cedeño', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Luis Geromini')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Luis Geromini')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Luis Geromini', '3era Cat Masculino', t.id, 'Rafael Abadie', 'David Rivas / Nick Hernandez', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Luis Geromini')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Luis Geromini')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Rafael Abadie', '3era Cat Masculino', t.id, 'Luis Geromini', 'David Rivas / Nick Hernandez', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Rafael Abadie')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Rafael Abadie')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'David Rivas', '3era Cat Masculino', t.id, 'Nick Hernandez', 'Luis Geromini / Rafael Abadie', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('David Rivas')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('David Rivas')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Nick Hernandez', '3era Cat Masculino', t.id, 'David Rivas', 'Luis Geromini / Rafael Abadie', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Nick Hernandez')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Nick Hernandez')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pavel Baquis', '4ta Cat Masculino', t.id, 'Juan Pablo Franco', 'Flavio Idiaquez / Carlos Burgos', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pavel Baquis')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pavel Baquis')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Juan Pablo Franco', '4ta Cat Masculino', t.id, 'Pavel Baquis', 'Flavio Idiaquez / Carlos Burgos', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Juan Pablo Franco')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Juan Pablo Franco')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Flavio Idiaquez', '4ta Cat Masculino', t.id, 'Carlos Burgos', 'Pavel Baquis / Juan Pablo Franco', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Flavio Idiaquez')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Flavio Idiaquez')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Carlos Burgos', '4ta Cat Masculino', t.id, 'Flavio Idiaquez', 'Pavel Baquis / Juan Pablo Franco', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Carlos Burgos')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Carlos Burgos')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Oscar Torlacoff', '+40 Cat Masculino', t.id, 'Omar Montaldo', 'Alberto Lainez / Mario Cedeño', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Oscar Torlacoff')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Oscar Torlacoff')
      and e.category = '+40 Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Omar Montaldo', '+40 Cat Masculino', t.id, 'Oscar Torlacoff', 'Alberto Lainez / Mario Cedeño', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Omar Montaldo')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Omar Montaldo')
      and e.category = '+40 Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Alberto Lainez', '+40 Cat Masculino', t.id, 'Mario Cedeño', 'Oscar Torlacoff / Omar Montaldo', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Alberto Lainez')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Alberto Lainez')
      and e.category = '+40 Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Mario Cedeño', '+40 Cat Masculino', t.id, 'Alberto Lainez', 'Oscar Torlacoff / Omar Montaldo', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Mario Cedeño')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Mario Cedeño')
      and e.category = '+40 Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gloria Cruz', '1era Cat Femenino', t.id, 'Sofia Clare', 'Pamela Sierra / Ana Fortin', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gloria Cruz')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gloria Cruz')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Sofia Clare', '1era Cat Femenino', t.id, 'Gloria Cruz', 'Pamela Sierra / Ana Fortin', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Sofia Clare')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Sofia Clare')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pamela Sierra', '1era Cat Femenino', t.id, 'Ana Fortin', 'Gloria Cruz / Sofia Clare', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pamela Sierra')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pamela Sierra')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Ana Fortin', '1era Cat Femenino', t.id, 'Pamela Sierra', 'Gloria Cruz / Sofia Clare', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Ana Fortin')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Ana Fortin')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Sarah Serrano', '2da Cat Femenino', t.id, 'Cristine Morales', 'Belkis Osorio / Xiomara Guillen', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Sarah Serrano')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Sarah Serrano')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Cristine Morales', '2da Cat Femenino', t.id, 'Sarah Serrano', 'Belkis Osorio / Xiomara Guillen', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Cristine Morales')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Cristine Morales')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Belkis Osorio', '2da Cat Femenino', t.id, 'Xiomara Guillen', 'Sarah Serrano / Cristine Morales', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Belkis Osorio')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Belkis Osorio')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Xiomara Guillen', '2da Cat Femenino', t.id, 'Belkis Osorio', 'Sarah Serrano / Cristine Morales', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Xiomara Guillen')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Xiomara Guillen')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Lucia Lobo', '3era Cat Femenino', t.id, 'Dixia Mossi', 'Anabella Juarez / Antonella Juarez', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Lucia Lobo')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Lucia Lobo')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Dixia Mossi', '3era Cat Femenino', t.id, 'Lucia Lobo', 'Anabella Juarez / Antonella Juarez', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Dixia Mossi')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Dixia Mossi')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Anabella Juarez', '3era Cat Femenino', t.id, 'Antonella Juarez', 'Lucia Lobo / Dixia Mossi', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Anabella Juarez')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Anabella Juarez')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Antonella Juarez', '3era Cat Femenino', t.id, 'Anabella Juarez', 'Lucia Lobo / Dixia Mossi', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Antonella Juarez')
where t.slug = 'kia-hybrid-padel-cup-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Antonella Juarez')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'José Riso', '1era Masculino', t.id, 'Raúl Banegas', 'Gabriel Zuniga / Darwin Fajardo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('José Riso')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('José Riso')
      and e.category = '1era Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Raúl Banegas', '1era Masculino', t.id, 'José Riso', 'Gabriel Zuniga / Darwin Fajardo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Raúl Banegas')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Raúl Banegas')
      and e.category = '1era Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gabriel Zuniga', '1era Masculino', t.id, 'Darwin Fajardo', 'José Riso / Raúl Banegas', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gabriel Zuniga')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gabriel Zuniga')
      and e.category = '1era Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Darwin Fajardo', '1era Masculino', t.id, 'Gabriel Zuniga', 'José Riso / Raúl Banegas', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Darwin Fajardo')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Darwin Fajardo')
      and e.category = '1era Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Luis Maradiaga', '2da Masculino', t.id, 'Douglas Sierra', 'Raúl Suazo / Josué Palma', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Luis Maradiaga')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Luis Maradiaga')
      and e.category = '2da Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Douglas Sierra', '2da Masculino', t.id, 'Luis Maradiaga', 'Raúl Suazo / Josué Palma', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Douglas Sierra')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Douglas Sierra')
      and e.category = '2da Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Raúl Suazo', '2da Masculino', t.id, 'Josué Palma', 'Luis Maradiaga / Douglas Sierra', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Raúl Suazo')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Raúl Suazo')
      and e.category = '2da Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Josué Palma', '2da Masculino', t.id, 'Raúl Suazo', 'Luis Maradiaga / Douglas Sierra', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Josué Palma')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Josué Palma')
      and e.category = '2da Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Leo Gutiérrez', '3era Masculino', t.id, 'Javi Lacayo', 'David Rivas / Luis Geromini', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Leo Gutiérrez')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Leo Gutiérrez')
      and e.category = '3era Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Javi Lacayo', '3era Masculino', t.id, 'Leo Gutiérrez', 'David Rivas / Luis Geromini', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Javi Lacayo')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Javi Lacayo')
      and e.category = '3era Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'David Rivas', '3era Masculino', t.id, 'Luis Geromini', 'Leo Gutiérrez / Javi Lacayo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('David Rivas')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('David Rivas')
      and e.category = '3era Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Luis Geromini', '3era Masculino', t.id, 'David Rivas', 'Leo Gutiérrez / Javi Lacayo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Luis Geromini')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Luis Geromini')
      and e.category = '3era Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Josué Parada', '4ta Masculino', t.id, 'Pavel Baquis', 'Flavio Idiáquez / Carlos Burgos', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Josué Parada')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Josué Parada')
      and e.category = '4ta Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pavel Baquis', '4ta Masculino', t.id, 'Josué Parada', 'Flavio Idiáquez / Carlos Burgos', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pavel Baquis')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pavel Baquis')
      and e.category = '4ta Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Flavio Idiáquez', '4ta Masculino', t.id, 'Carlos Burgos', 'Josué Parada / Pavel Baquis', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Flavio Idiáquez')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Flavio Idiáquez')
      and e.category = '4ta Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Carlos Burgos', '4ta Masculino', t.id, 'Flavio Idiáquez', 'Josué Parada / Pavel Baquis', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Carlos Burgos')
where t.slug = 'pch-liga-men-sula-pro-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Carlos Burgos')
      and e.category = '4ta Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Mario', 'General', t.id, 'Yanuario', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Mario')
where t.slug = 'pch-americanos-feriado-oct-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Mario')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Yanuario', 'General', t.id, 'Mario', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Yanuario')
where t.slug = 'pch-americanos-feriado-oct-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Yanuario')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'David Chávez', 'A+', t.id, 'Oscar Torlacoff', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('David Chávez')
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('David Chávez')
      and e.category = 'A+' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Oscar Torlacoff', 'A+', t.id, 'David Chávez', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Oscar Torlacoff')
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Oscar Torlacoff')
      and e.category = 'A+' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Rodrigo Soto', 'A', t.id, 'Yanuario Paz', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Rodrigo Soto')
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Rodrigo Soto')
      and e.category = 'A' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Yanuario Paz', 'A', t.id, 'Rodrigo Soto', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Yanuario Paz')
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Yanuario Paz')
      and e.category = 'A' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Carlos Gutiérrez', 'B', t.id, 'Jeffry Carrasco', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Carlos Gutiérrez')
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Carlos Gutiérrez')
      and e.category = 'B' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Jeffry Carrasco', 'B', t.id, 'Carlos Gutiérrez', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Jeffry Carrasco')
where t.slug = 'pch-liga-40-plus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Jeffry Carrasco')
      and e.category = 'B' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'José Riso', 'Masters (y demás categorías en hojas de inscripción/Tournify)', t.id, 'Mariano Pellisari', 'Chino Morales / Ivo Alaniz', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('José Riso')
where t.slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('José Riso')
      and e.category = 'Masters (y demás categorías en hojas de inscripción/Tournify)' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Mariano Pellisari', 'Masters (y demás categorías en hojas de inscripción/Tournify)', t.id, 'José Riso', 'Chino Morales / Ivo Alaniz', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Mariano Pellisari')
where t.slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Mariano Pellisari')
      and e.category = 'Masters (y demás categorías en hojas de inscripción/Tournify)' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Chino Morales', 'Masters (y demás categorías en hojas de inscripción/Tournify)', t.id, 'Ivo Alaniz', 'José Riso / Mariano Pellisari', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Chino Morales')
where t.slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Chino Morales')
      and e.category = 'Masters (y demás categorías en hojas de inscripción/Tournify)' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Ivo Alaniz', 'Masters (y demás categorías en hojas de inscripción/Tournify)', t.id, 'Chino Morales', 'José Riso / Mariano Pellisari', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Ivo Alaniz')
where t.slug = 'geely-open-pst1-padelhaus-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Ivo Alaniz')
      and e.category = 'Masters (y demás categorías en hojas de inscripción/Tournify)' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Ana Padilla', 'Femenino', t.id, 'Nineth Serrano', '', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Ana Padilla')
where t.slug = 'pch-americano-las-rigiosas-3-jun-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Ana Padilla')
      and e.category = 'Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Nineth Serrano', 'Femenino', t.id, 'Ana Padilla', '', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Nineth Serrano')
where t.slug = 'pch-americano-las-rigiosas-3-jun-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Nineth Serrano')
      and e.category = 'Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Alexis Medina', 'Masters', t.id, 'Julio Arauz', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Alexis Medina')
where t.slug = 'pch-americano-masters-18-abr-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Alexis Medina')
      and e.category = 'Masters' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Julio Arauz', 'Masters', t.id, 'Alexis Medina', '', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Julio Arauz')
where t.slug = 'pch-americano-masters-18-abr-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Julio Arauz')
      and e.category = 'Masters' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'José Riso', 'Masculino Primera', t.id, 'Varela', 'Zuniga / Hernandez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('José Riso')
where t.slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('José Riso')
      and e.category = 'Masculino Primera' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Varela', 'Masculino Primera', t.id, 'José Riso', 'Zuniga / Hernandez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Varela')
where t.slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Varela')
      and e.category = 'Masculino Primera' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Zuniga', 'Masculino Primera', t.id, 'Hernandez', 'José Riso / Varela', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Zuniga')
where t.slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Zuniga')
      and e.category = 'Masculino Primera' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Hernandez', 'Masculino Primera', t.id, 'Zuniga', 'José Riso / Varela', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Hernandez')
where t.slug = 'pch-flor-de-cana-slam-2026'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Hernandez')
      and e.category = 'Masculino Primera' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Raúl Banegas', '1era Cat Masculino', t.id, 'Lautaro Pairola', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Raúl Banegas')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Raúl Banegas')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Lautaro Pairola', '1era Cat Masculino', t.id, 'Raúl Banegas', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Lautaro Pairola')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Lautaro Pairola')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Oscar Torlacoff', '2da Cat Masculino', t.id, 'Omar Montaldo', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Oscar Torlacoff')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Oscar Torlacoff')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Omar Montaldo', '2da Cat Masculino', t.id, 'Oscar Torlacoff', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Omar Montaldo')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Omar Montaldo')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Joshua González', '3era Cat Masculino', t.id, 'Héctor Murcia', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Joshua González')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Joshua González')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Héctor Murcia', '3era Cat Masculino', t.id, 'Joshua González', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Héctor Murcia')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Héctor Murcia')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Jessem Ortega', '4ta Cat Masculino', t.id, 'José Anariba', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Jessem Ortega')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Jessem Ortega')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'José Anariba', '4ta Cat Masculino', t.id, 'Jessem Ortega', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('José Anariba')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('José Anariba')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Alexa Chinchilla', '1era Cat Femenino', t.id, 'Arianne Chinchilla', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Alexa Chinchilla')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Alexa Chinchilla')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Arianne Chinchilla', '1era Cat Femenino', t.id, 'Alexa Chinchilla', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Arianne Chinchilla')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Arianne Chinchilla')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Lorenza Lara', '2da Cat Femenino', t.id, 'Ana Padilla', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Lorenza Lara')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Lorenza Lara')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Ana Padilla', '2da Cat Femenino', t.id, 'Lorenza Lara', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Ana Padilla')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Ana Padilla')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Xiomara Guillén', '3era Cat Femenino', t.id, 'Dulce Tábora', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Xiomara Guillén')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Xiomara Guillén')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Dulce Tábora', '3era Cat Femenino', t.id, 'Xiomara Guillén', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Dulce Tábora')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Dulce Tábora')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Tato Torres', '1era Cat Masculino', t.id, 'Chino Morales', 'Nacho Aranda / Gabriel Zúniga', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Tato Torres')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Tato Torres')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Chino Morales', '1era Cat Masculino', t.id, 'Tato Torres', 'Nacho Aranda / Gabriel Zúniga', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Chino Morales')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Chino Morales')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Nacho Aranda', '1era Cat Masculino', t.id, 'Gabriel Zúniga', 'Tato Torres / Chino Morales', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Nacho Aranda')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Nacho Aranda')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gabriel Zúniga', '1era Cat Masculino', t.id, 'Nacho Aranda', 'Tato Torres / Chino Morales', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gabriel Zúniga')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gabriel Zúniga')
      and e.category = '1era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Andres Nazar', '2da Cat Masculino', t.id, 'Felipe Ramirez', 'Josue Palma / Wilmer Alonso', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Andres Nazar')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Andres Nazar')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Felipe Ramirez', '2da Cat Masculino', t.id, 'Andres Nazar', 'Josue Palma / Wilmer Alonso', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Felipe Ramirez')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Felipe Ramirez')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Josue Palma', '2da Cat Masculino', t.id, 'Wilmer Alonso', 'Andres Nazar / Felipe Ramirez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Josue Palma')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Josue Palma')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Wilmer Alonso', '2da Cat Masculino', t.id, 'Josue Palma', 'Andres Nazar / Felipe Ramirez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Wilmer Alonso')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Wilmer Alonso')
      and e.category = '2da Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Fredy Hernandez', '3era Cat Masculino', t.id, 'Gerson Castellanos', 'Roberto Aviles / Gabriel Turcios', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Fredy Hernandez')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Fredy Hernandez')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gerson Castellanos', '3era Cat Masculino', t.id, 'Fredy Hernandez', 'Roberto Aviles / Gabriel Turcios', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gerson Castellanos')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gerson Castellanos')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Roberto Aviles', '3era Cat Masculino', t.id, 'Gabriel Turcios', 'Fredy Hernandez / Gerson Castellanos', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Roberto Aviles')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Roberto Aviles')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gabriel Turcios', '3era Cat Masculino', t.id, 'Roberto Aviles', 'Fredy Hernandez / Gerson Castellanos', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gabriel Turcios')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gabriel Turcios')
      and e.category = '3era Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Diego Mairena', '4ta Cat Masculino', t.id, 'Angel Bates', 'Orlando Hernandez / Lucas Vijil', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Diego Mairena')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Diego Mairena')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Angel Bates', '4ta Cat Masculino', t.id, 'Diego Mairena', 'Orlando Hernandez / Lucas Vijil', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Angel Bates')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Angel Bates')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Orlando Hernandez', '4ta Cat Masculino', t.id, 'Lucas Vijil', 'Diego Mairena / Angel Bates', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Orlando Hernandez')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Orlando Hernandez')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Lucas Vijil', '4ta Cat Masculino', t.id, 'Orlando Hernandez', 'Diego Mairena / Angel Bates', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Lucas Vijil')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Lucas Vijil')
      and e.category = '4ta Cat Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Anita Larios', '1era Cat Femenino', t.id, 'Pia Sierra', 'Fatima Murphy / Pame Sierra', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Anita Larios')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Anita Larios')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pia Sierra', '1era Cat Femenino', t.id, 'Anita Larios', 'Fatima Murphy / Pame Sierra', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pia Sierra')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pia Sierra')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Fatima Murphy', '1era Cat Femenino', t.id, 'Pame Sierra', 'Anita Larios / Pia Sierra', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Fatima Murphy')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Fatima Murphy')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pame Sierra', '1era Cat Femenino', t.id, 'Fatima Murphy', 'Anita Larios / Pia Sierra', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pame Sierra')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pame Sierra')
      and e.category = '1era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Dani Quan', '2da Cat Femenino', t.id, 'Ileana Aguilar', 'Isabella Juarez / Martha Zavala', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Dani Quan')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Dani Quan')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Ileana Aguilar', '2da Cat Femenino', t.id, 'Dani Quan', 'Isabella Juarez / Martha Zavala', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Ileana Aguilar')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Ileana Aguilar')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Isabella Juarez', '2da Cat Femenino', t.id, 'Martha Zavala', 'Dani Quan / Ileana Aguilar', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Isabella Juarez')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Isabella Juarez')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Martha Zavala', '2da Cat Femenino', t.id, 'Isabella Juarez', 'Dani Quan / Ileana Aguilar', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Martha Zavala')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Martha Zavala')
      and e.category = '2da Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Sofia Pineda', '3era Cat Femenino', t.id, 'Ana Paula Romano', 'Alexa Abate / Belkis Osorto', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Sofia Pineda')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Sofia Pineda')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Ana Paula Romano', '3era Cat Femenino', t.id, 'Sofia Pineda', 'Alexa Abate / Belkis Osorto', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Ana Paula Romano')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Ana Paula Romano')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Alexa Abate', '3era Cat Femenino', t.id, 'Belkis Osorto', 'Sofia Pineda / Ana Paula Romano', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Alexa Abate')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Alexa Abate')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Belkis Osorto', '3era Cat Femenino', t.id, 'Alexa Abate', 'Sofia Pineda / Ana Paula Romano', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Belkis Osorto')
where t.slug = 'copa-caplin-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Belkis Osorto')
      and e.category = '3era Cat Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Raul Banegas', 'General', t.id, 'Tato Torres', 'Gabriel Zuniga / Nacho Aranda', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Raul Banegas')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Raul Banegas')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Tato Torres', 'General', t.id, 'Raul Banegas', 'Gabriel Zuniga / Nacho Aranda', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Tato Torres')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Tato Torres')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gabriel Zuniga', 'General', t.id, 'Nacho Aranda', 'Raul Banegas / Tato Torres', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gabriel Zuniga')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gabriel Zuniga')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Nacho Aranda', 'General', t.id, 'Gabriel Zuniga', 'Raul Banegas / Tato Torres', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Nacho Aranda')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Nacho Aranda')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pamela Sierra', 'General', t.id, 'Pia Sierra', 'Gloria Cruz / Gaby del Campo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pamela Sierra')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pamela Sierra')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pia Sierra', 'General', t.id, 'Pamela Sierra', 'Gloria Cruz / Gaby del Campo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pia Sierra')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pia Sierra')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gloria Cruz', 'General', t.id, 'Gaby del Campo', 'Pamela Sierra / Pia Sierra', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gloria Cruz')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gloria Cruz')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gaby del Campo', 'General', t.id, 'Gloria Cruz', 'Pamela Sierra / Pia Sierra', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gaby del Campo')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gaby del Campo')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Raul Suazo', 'General', t.id, 'Josue Palma', 'David Perdomo / Jose Flores', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Raul Suazo')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Raul Suazo')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Josue Palma', 'General', t.id, 'Raul Suazo', 'David Perdomo / Jose Flores', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Josue Palma')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Josue Palma')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'David Perdomo', 'General', t.id, 'Jose Flores', 'Raul Suazo / Josue Palma', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('David Perdomo')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('David Perdomo')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Jose Flores', 'General', t.id, 'David Perdomo', 'Raul Suazo / Josue Palma', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Jose Flores')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Jose Flores')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Lorenza Lara', 'General', t.id, 'Isabella Juarez', 'Martha Zavala / Nelly Pineda', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Lorenza Lara')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Lorenza Lara')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Isabella Juarez', 'General', t.id, 'Lorenza Lara', 'Martha Zavala / Nelly Pineda', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Isabella Juarez')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Isabella Juarez')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Martha Zavala', 'General', t.id, 'Nelly Pineda', 'Lorenza Lara / Isabella Juarez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Martha Zavala')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Martha Zavala')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Nelly Pineda', 'General', t.id, 'Martha Zavala', 'Lorenza Lara / Isabella Juarez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Nelly Pineda')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Nelly Pineda')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Roberto Aviles', 'General', t.id, 'Carlos Gallardo', 'Ricardo Diaz / Gabriel Hernandez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Roberto Aviles')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Roberto Aviles')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Carlos Gallardo', 'General', t.id, 'Roberto Aviles', 'Ricardo Diaz / Gabriel Hernandez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Carlos Gallardo')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Carlos Gallardo')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Ricardo Diaz', 'General', t.id, 'Gabriel Hernandez', 'Roberto Aviles / Carlos Gallardo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Ricardo Diaz')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Ricardo Diaz')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gabriel Hernandez', 'General', t.id, 'Ricardo Diaz', 'Roberto Aviles / Carlos Gallardo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gabriel Hernandez')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gabriel Hernandez')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Oscar Torlacoff', 'General', t.id, 'Omar Montaldo', 'Alberto Lainez / Manuel Lopez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Oscar Torlacoff')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Oscar Torlacoff')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Omar Montaldo', 'General', t.id, 'Oscar Torlacoff', 'Alberto Lainez / Manuel Lopez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Omar Montaldo')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Omar Montaldo')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Alberto Lainez', 'General', t.id, 'Manuel Lopez', 'Oscar Torlacoff / Omar Montaldo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Alberto Lainez')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Alberto Lainez')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Manuel Lopez', 'General', t.id, 'Alberto Lainez', 'Oscar Torlacoff / Omar Montaldo', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Manuel Lopez')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Manuel Lopez')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Jorge Sierra', 'General', t.id, 'Rober Gernat', 'Valentin Mejia / Jose Vijil', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Jorge Sierra')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Jorge Sierra')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Rober Gernat', 'General', t.id, 'Jorge Sierra', 'Valentin Mejia / Jose Vijil', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Rober Gernat')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Rober Gernat')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Valentin Mejia', 'General', t.id, 'Jose Vijil', 'Jorge Sierra / Rober Gernat', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Valentin Mejia')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Valentin Mejia')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Jose Vijil', 'General', t.id, 'Valentin Mejia', 'Jorge Sierra / Rober Gernat', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Jose Vijil')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Jose Vijil')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Maria Gabriela Pineda', 'General', t.id, 'Maria Fernandez', 'Ana Paula Romano / Sofia Pineda', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Maria Gabriela Pineda')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Maria Gabriela Pineda')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Maria Fernandez', 'General', t.id, 'Maria Gabriela Pineda', 'Ana Paula Romano / Sofia Pineda', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Maria Fernandez')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Maria Fernandez')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Ana Paula Romano', 'General', t.id, 'Sofia Pineda', 'Maria Gabriela Pineda / Maria Fernandez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Ana Paula Romano')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Ana Paula Romano')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Sofia Pineda', 'General', t.id, 'Ana Paula Romano', 'Maria Gabriela Pineda / Maria Fernandez', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Sofia Pineda')
where t.slug = 'pch-jetstereo-slam-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Sofia Pineda')
      and e.category = 'General' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Omar Montaldo', '+40 Masters (Equipos)', t.id, 'Oscar Torlacoff (Navitek)', 'Miguel Flores / Fito Raquel (4 A Solutions)', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Omar Montaldo')
where t.slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Omar Montaldo')
      and e.category = '+40 Masters (Equipos)' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Oscar Torlacoff (Navitek)', '+40 Masters (Equipos)', t.id, 'Omar Montaldo', 'Miguel Flores / Fito Raquel (4 A Solutions)', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Oscar Torlacoff (Navitek)')
where t.slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Oscar Torlacoff (Navitek)')
      and e.category = '+40 Masters (Equipos)' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Miguel Flores', '+40 Masters (Equipos)', t.id, 'Fito Raquel (4 A Solutions)', 'Omar Montaldo / Oscar Torlacoff (Navitek)', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Miguel Flores')
where t.slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Miguel Flores')
      and e.category = '+40 Masters (Equipos)' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Fito Raquel (4 A Solutions)', '+40 Masters (Equipos)', t.id, 'Miguel Flores', 'Omar Montaldo / Oscar Torlacoff (Navitek)', 'Ajuste', 0, 'Finalista verificado · resultado por confirmar · asigna los puntos en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Fito Raquel (4 A Solutions)')
where t.slug = 'pch-40-masters-team-cup-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Fito Raquel (4 A Solutions)')
      and e.category = '+40 Masters (Equipos)' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Nacho Aranda', 'Avanzado Masculino', t.id, 'Gabriel Zúniga', 'Denis Novello / Marcos Junco', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Nacho Aranda')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Nacho Aranda')
      and e.category = 'Avanzado Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gabriel Zúniga', 'Avanzado Masculino', t.id, 'Nacho Aranda', 'Denis Novello / Marcos Junco', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gabriel Zúniga')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gabriel Zúniga')
      and e.category = 'Avanzado Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Denis Novello', 'Avanzado Masculino', t.id, 'Marcos Junco', 'Nacho Aranda / Gabriel Zúniga', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Denis Novello')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Denis Novello')
      and e.category = 'Avanzado Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Marcos Junco', 'Avanzado Masculino', t.id, 'Denis Novello', 'Nacho Aranda / Gabriel Zúniga', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Marcos Junco')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Marcos Junco')
      and e.category = 'Avanzado Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pedro Pineda', 'Avanzado Masculino', t.id, 'Raúl Banegas', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pedro Pineda')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pedro Pineda')
      and e.category = 'Avanzado Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Raúl Banegas', 'Avanzado Masculino', t.id, 'Pedro Pineda', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Raúl Banegas')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Raúl Banegas')
      and e.category = 'Avanzado Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Sebastián Funes', 'Intermedio Masculino', t.id, 'Mario Richmagui', 'Diego Palacios / Roberto Figueroa', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Sebastián Funes')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Sebastián Funes')
      and e.category = 'Intermedio Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Mario Richmagui', 'Intermedio Masculino', t.id, 'Sebastián Funes', 'Diego Palacios / Roberto Figueroa', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Mario Richmagui')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Mario Richmagui')
      and e.category = 'Intermedio Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Diego Palacios', 'Intermedio Masculino', t.id, 'Roberto Figueroa', 'Sebastián Funes / Mario Richmagui', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Diego Palacios')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Diego Palacios')
      and e.category = 'Intermedio Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Roberto Figueroa', 'Intermedio Masculino', t.id, 'Diego Palacios', 'Sebastián Funes / Mario Richmagui', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Roberto Figueroa')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Roberto Figueroa')
      and e.category = 'Intermedio Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Andrés Nazar', 'Intermedio Masculino', t.id, 'Christian Castillo', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Andrés Nazar')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Andrés Nazar')
      and e.category = 'Intermedio Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Christian Castillo', 'Intermedio Masculino', t.id, 'Andrés Nazar', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Christian Castillo')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Christian Castillo')
      and e.category = 'Intermedio Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'José Bueso', 'Principiante Masculino', t.id, 'Pavel Vasquez', 'David Rivas / Nick Hernandez', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('José Bueso')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('José Bueso')
      and e.category = 'Principiante Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pavel Vasquez', 'Principiante Masculino', t.id, 'José Bueso', 'David Rivas / Nick Hernandez', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pavel Vasquez')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pavel Vasquez')
      and e.category = 'Principiante Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'David Rivas', 'Principiante Masculino', t.id, 'Nick Hernandez', 'José Bueso / Pavel Vasquez', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('David Rivas')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('David Rivas')
      and e.category = 'Principiante Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Nick Hernandez', 'Principiante Masculino', t.id, 'David Rivas', 'José Bueso / Pavel Vasquez', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Nick Hernandez')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Nick Hernandez')
      and e.category = 'Principiante Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Jeremy Galo', 'Principiante Masculino', t.id, 'Marlon Duarte', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Jeremy Galo')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Jeremy Galo')
      and e.category = 'Principiante Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Marlon Duarte', 'Principiante Masculino', t.id, 'Jeremy Galo', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Marlon Duarte')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Marlon Duarte')
      and e.category = 'Principiante Masculino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pamela Sierra', 'Avanzado Femenino', t.id, 'Arianne Chinchilla', 'Eloísa Sarmiento / Gloria Cruz', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pamela Sierra')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pamela Sierra')
      and e.category = 'Avanzado Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Arianne Chinchilla', 'Avanzado Femenino', t.id, 'Pamela Sierra', 'Eloísa Sarmiento / Gloria Cruz', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Arianne Chinchilla')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Arianne Chinchilla')
      and e.category = 'Avanzado Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Eloísa Sarmiento', 'Avanzado Femenino', t.id, 'Gloria Cruz', 'Pamela Sierra / Arianne Chinchilla', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Eloísa Sarmiento')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Eloísa Sarmiento')
      and e.category = 'Avanzado Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Gloria Cruz', 'Avanzado Femenino', t.id, 'Eloísa Sarmiento', 'Pamela Sierra / Arianne Chinchilla', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Gloria Cruz')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Gloria Cruz')
      and e.category = 'Avanzado Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Pia Sierra', 'Avanzado Femenino', t.id, 'Anita Larios', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Pia Sierra')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Pia Sierra')
      and e.category = 'Avanzado Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Anita Larios', 'Avanzado Femenino', t.id, 'Pia Sierra', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Anita Larios')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Anita Larios')
      and e.category = 'Avanzado Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Nelly Pineda', 'Intermedio Femenino', t.id, 'Martha Zavala', 'Isabella Juarez / Miriam Khury', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Nelly Pineda')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Nelly Pineda')
      and e.category = 'Intermedio Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Martha Zavala', 'Intermedio Femenino', t.id, 'Nelly Pineda', 'Isabella Juarez / Miriam Khury', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Martha Zavala')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Martha Zavala')
      and e.category = 'Intermedio Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Isabella Juarez', 'Intermedio Femenino', t.id, 'Miriam Khury', 'Nelly Pineda / Martha Zavala', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Isabella Juarez')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Isabella Juarez')
      and e.category = 'Intermedio Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Miriam Khury', 'Intermedio Femenino', t.id, 'Isabella Juarez', 'Nelly Pineda / Martha Zavala', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Miriam Khury')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Miriam Khury')
      and e.category = 'Intermedio Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Lorenza Lara', 'Intermedio Femenino', t.id, 'Tatiana Burgos', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Lorenza Lara')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Lorenza Lara')
      and e.category = 'Intermedio Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Tatiana Burgos', 'Intermedio Femenino', t.id, 'Lorenza Lara', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Tatiana Burgos')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Tatiana Burgos')
      and e.category = 'Intermedio Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Andrea Hernández', 'Principiante Femenino', t.id, 'Rocio Díaz', 'Silvia Vallecillos / Alexa Abate', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Andrea Hernández')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Andrea Hernández')
      and e.category = 'Principiante Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Rocio Díaz', 'Principiante Femenino', t.id, 'Andrea Hernández', 'Silvia Vallecillos / Alexa Abate', 'Ajuste', 100, 'Puntos iniciales FNPH · campeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Rocio Díaz')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Rocio Díaz')
      and e.category = 'Principiante Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Silvia Vallecillos', 'Principiante Femenino', t.id, 'Alexa Abate', 'Andrea Hernández / Rocio Díaz', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Silvia Vallecillos')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Silvia Vallecillos')
      and e.category = 'Principiante Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Alexa Abate', 'Principiante Femenino', t.id, 'Silvia Vallecillos', 'Andrea Hernández / Rocio Díaz', 'Ajuste', 60, 'Puntos iniciales FNPH · subcampeón verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Alexa Abate')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Alexa Abate')
      and e.category = 'Principiante Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Mary Lacayo', 'Principiante Femenino', t.id, 'Sarah Serrano', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Mary Lacayo')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Mary Lacayo')
      and e.category = 'Principiante Femenino' and e.source = 'inicial'
  );
insert into ranking_point_entries (
  player_id, player_name, category, tournament_id, partner_name, opponents, result, points_delta, reason, source
)
select p.id, 'Sarah Serrano', 'Principiante Femenino', t.id, 'Mary Lacayo', '', 'Ajuste', 40, 'Puntos iniciales FNPH · tercer lugar verificado · editable en Puntos FNPH', 'inicial'
from tournaments t
left join players p on lower(p.full_name) = lower('Sarah Serrano')
where t.slug = 'copa-atlantida-smash-2025'
  and not exists (
    select 1 from ranking_point_entries e
    where e.tournament_id = t.id and lower(e.player_name) = lower('Sarah Serrano')
      and e.category = 'Principiante Femenino' and e.source = 'inicial'
  );
select setval('tournaments_id_seq', (select max(id) from tournaments));
select setval('players_id_seq', (select max(id) from players));
select setval('clubs_id_seq', (select max(id) from clubs));
