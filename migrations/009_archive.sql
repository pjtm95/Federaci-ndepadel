alter table tournaments add column if not exists dates_text text not null default '';
alter table tournaments add column if not exists prize_notes text not null default '';
alter table tournaments add column if not exists prize_purse_cash integer;
alter table tournaments add column if not exists format_text text not null default '';
alter table tournaments add column if not exists organizer text not null default '';
alter table tournaments add column if not exists archive boolean not null default false;

create table if not exists tournament_links (
  id serial primary key,
  tournament_id integer not null references tournaments(id) on delete cascade,
  label text not null,
  url text not null,
  sort_order integer not null default 0
);

create table if not exists tournament_results (
  id serial primary key,
  tournament_id integer not null references tournaments(id) on delete cascade,
  category text not null default '',
  round_label text not null default '',
  place text not null default '',
  pair_label text not null default '',
  opponent_label text not null default '',
  score_text text not null default '',
  result_status text not null default 'por_confirmar',
  match_date date,
  court text not null default '',
  notes text not null default '',
  sort_order integer not null default 0
);

create index if not exists idx_tournament_links_tournament on tournament_links(tournament_id);
create index if not exists idx_tournament_results_tournament on tournament_results(tournament_id);

insert into clubs (name, slug, city, affiliated) values
  ('Padel Club Honduras', 'padel-club-honduras', 'Tegucigalpa', true),
  ('PadelHaus', 'padelhaus', 'San Pedro Sula', true),
  ('Bounce Moderna', 'bounce-moderna', 'San Pedro Sula', true)
on conflict (slug) do nothing;
