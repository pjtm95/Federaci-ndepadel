create table if not exists ranking_point_entries (
  id serial primary key,
  player_id integer references players(id) on delete set null,
  player_name text not null,
  category text not null,
  tournament_id integer references tournaments(id) on delete set null,
  match_id integer references matches(id) on delete set null,
  partner_name text not null default '',
  opponents text not null default '',
  result text not null default 'Ajuste',
  points_delta numeric not null default 0,
  reason text not null default '',
  source text not null default 'manual',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_ranking_points_player on ranking_point_entries(player_name);
create index if not exists idx_ranking_points_match on ranking_point_entries(match_id);
create index if not exists idx_ranking_points_category on ranking_point_entries(category);
