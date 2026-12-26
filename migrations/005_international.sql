alter table tournaments add column if not exists scope text not null default 'nacional';
alter table tournaments add column if not exists country text not null default 'Honduras';
alter table tournaments add column if not exists currency text not null default 'HNL';
alter table tournaments add column if not exists external_url text not null default '';
alter table tournaments add column if not exists federated_required boolean not null default false;

update tournaments
set scope = 'nacional', country = 'Honduras', currency = 'HNL'
where slug in (
  'copa-de-campeones-fnph-2026',
  'copa-independencia-fnph-2026',
  'open-verano-fnph-2027'
);

insert into tournaments (
  id, slug, name, city, venue, start_date, end_date, status, featured, registration_open, description,
  scope, country, currency, external_url, federated_required
) values
  (
    4,
    'copa-centroamericana-2027',
    'Copa Centroamericana de Pádel 2027',
    'San José',
    'Costa Rica Country Club · San José',
    '2027-02-12',
    '2027-02-14',
    'upcoming',
    false,
    true,
    'Major regional de Centroamérica. La FNPH prioriza a jugadores federados para la delegación hondureña. Premios en dólares.',
    'internacional',
    'Costa Rica',
    'USD',
    'https://www.fip-padel.org',
    true
  ),
  (
    5,
    'open-regional-guatemala-2027',
    'Open Regional Guatemala 2027',
    'Ciudad de Guatemala',
    'Pádel Cayalá · Ciudad de Guatemala',
    '2027-04-09',
    '2027-04-11',
    'upcoming',
    false,
    true,
    'Torneo internacional abierto a parejas de Honduras y la región. Inscripción local FNPH y enlace oficial del organizador.',
    'internacional',
    'Guatemala',
    'USD',
    'https://www.fip-padel.org',
    false
  )
on conflict (slug) do nothing;

select setval('tournaments_id_seq', (select max(id) from tournaments));

insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent)
select t.id, c.name, c.cat_slug, c.sort_order, 16, c.prize_first, c.prize_second, c.accent
from tournaments t
join (
  values
    ('copa-centroamericana-2027', 'Avanzado', 'avanzado', 1, 2500, 800, 'lime'),
    ('copa-centroamericana-2027', 'Intermedio', 'intermedio', 2, 1200, 400, 'teal'),
    ('copa-centroamericana-2027', 'Principiante', 'principiante', 3, 600, 200, 'navy'),
    ('open-regional-guatemala-2027', 'Avanzado', 'avanzado', 1, 1800, 600, 'lime'),
    ('open-regional-guatemala-2027', 'Intermedio', 'intermedio', 2, 900, 300, 'teal'),
    ('open-regional-guatemala-2027', 'Principiante', 'principiante', 3, 400, 150, 'navy')
) as c(slug, name, cat_slug, sort_order, prize_first, prize_second, accent)
  on c.slug = t.slug
where not exists (
  select 1 from categories existing
  where existing.tournament_id = t.id and existing.slug = c.cat_slug
);

insert into courts (tournament_id, name, sort_order)
select t.id, 'Cancha ' || n.n, n.n
from tournaments t
cross join (values (1), (2), (3), (4)) as n(n)
where t.slug in ('copa-centroamericana-2027', 'open-regional-guatemala-2027')
  and not exists (
    select 1 from courts existing
    where existing.tournament_id = t.id and existing.name = 'Cancha ' || n.n
  );

insert into sponsors (tournament_id, name, tier, accent, sort_order)
select t.id, s.name, s.tier, s.accent, s.sort_order
from tournaments t
join (
  values
    ('copa-centroamericana-2027', 'FNPH', 'organizador', '#f8fafc', 1),
    ('copa-centroamericana-2027', 'Delegación Honduras', 'oficial', '#c6f135', 2),
    ('open-regional-guatemala-2027', 'FNPH', 'organizador', '#f8fafc', 1),
    ('open-regional-guatemala-2027', 'Pádel Cayalá', 'sede', '#14b8a6', 2)
) as s(slug, name, tier, accent, sort_order)
  on s.slug = t.slug
where not exists (
  select 1 from sponsors existing
  where existing.tournament_id = t.id and existing.name = s.name
);

insert into pairs (
  tournament_id, category_id, player1_name, player2_name, phone, club, city, notes, payment_status
)
select t.id, c.id, p.p1, p.p2, p.phone, p.club, p.city, '', p.payment
from tournaments t
join categories c on c.tournament_id = t.id
join (
  values
    ('copa-centroamericana-2027', 'avanzado', 'José Carlos Ochoa', 'Andrés Mejía', '99880001', 'Smash Padel Club', 'Tegucigalpa', 'pagado'),
    ('copa-centroamericana-2027', 'intermedio', 'Ana Lucía Reyes', 'María José Pineda', '99880006', 'OG Padel Club', 'Tegucigalpa', 'pendiente'),
    ('open-regional-guatemala-2027', 'avanzado', 'Cristian Banegas', 'Luis Fernando Pineda', '99880003', 'Atrium Sports', 'Tegucigalpa', 'pagado'),
    ('open-regional-guatemala-2027', 'principiante', 'Lucía Lobo', 'Nohelia Euceda', '99880008', 'OG Padel Club', 'Tegucigalpa', 'pagado')
) as p(slug, cat_slug, p1, p2, phone, club, city, payment)
  on p.slug = t.slug and p.cat_slug = c.slug
where not exists (
  select 1 from pairs existing
  where existing.tournament_id = t.id
    and existing.player1_name = p.p1
    and existing.player2_name = p.p2
);
