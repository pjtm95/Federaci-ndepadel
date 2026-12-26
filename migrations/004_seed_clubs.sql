insert into clubs (id, name, slug, city, affiliated) values
  (1, 'Smash Padel Club', 'smash-padel-club', 'Tegucigalpa', true),
  (2, 'OG Padel Club', 'og-padel-club', 'Tegucigalpa', true),
  (3, 'Atrium Sports', 'atrium-sports', 'Tegucigalpa', true),
  (4, 'Sportia Padel Club', 'sportia-padel-club', 'San Pedro Sula', true),
  (5, 'Pádel City', 'padel-city', 'San Pedro Sula', true),
  (6, 'Club Hondureño', 'club-hondureno', 'Tegucigalpa', true),
  (7, 'Altia Padel', 'altia-padel', 'Tegucigalpa', true)
on conflict (slug) do nothing;

select setval('clubs_id_seq', (select max(id) from clubs));

insert into players (id, email, password_hash, full_name, phone, city, club_name, category, status, carnet_number, club_id, federated_at) values
  (1, null, null, 'José Carlos Ochoa', '99880001', 'Tegucigalpa', 'Smash Padel Club', 'Avanzado', 'federado', 'FNPH-2026-0001', 1, '2026-02-10'),
  (2, null, null, 'Andrés Mejía', '99880002', 'Tegucigalpa', 'Smash Padel Club', 'Avanzado', 'federado', 'FNPH-2026-0002', 1, '2026-02-10'),
  (3, null, null, 'Cristian Banegas', '99880003', 'Tegucigalpa', 'Atrium Sports', 'Avanzado', 'federado', 'FNPH-2026-0003', 3, '2026-03-04'),
  (4, null, null, 'Luis Fernando Pineda', '99880004', 'Tegucigalpa', 'Atrium Sports', 'Avanzado', 'federado', 'FNPH-2026-0004', 3, '2026-03-04'),
  (5, null, null, 'Mario Roberto Zelaya', '99880005', 'San Pedro Sula', 'Sportia Padel Club', 'Avanzado', 'federado', 'FNPH-2026-0005', 4, '2026-03-18'),
  (6, null, null, 'Ana Lucía Reyes', '99880006', 'Tegucigalpa', 'OG Padel Club', 'Intermedio', 'federado', 'FNPH-2026-0006', 2, '2026-04-02'),
  (7, null, null, 'Diego Cordero', '99880007', 'Tegucigalpa', 'Smash Padel Club', 'Intermedio', 'federado', 'FNPH-2026-0007', 1, '2026-04-02'),
  (8, null, null, 'Lucía Lobo', '99880008', 'Tegucigalpa', 'OG Padel Club', 'Principiante', 'federado', 'FNPH-2026-0008', 2, '2026-05-11'),
  (9, null, null, 'Riley Núñez', '99880009', 'Comayagua', 'Smash Padel Club', 'Principiante', 'normal', null, null, null),
  (10, null, null, 'Kevin Andino', '99880010', 'San Pedro Sula', 'Sportia Padel Club', 'Avanzado', 'normal', null, null, null)
on conflict (id) do nothing;

select setval('players_id_seq', (select greatest(max(id), 10) from players));
