create table if not exists tournaments (
  id serial primary key,
  slug text unique not null,
  name text not null,
  city text not null,
  venue text not null,
  start_date date not null,
  end_date date not null,
  status text not null default 'upcoming',
  featured boolean not null default false,
  registration_open boolean not null default false,
  description text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists categories (
  id serial primary key,
  tournament_id integer not null references tournaments(id) on delete cascade,
  name text not null,
  slug text not null,
  sort_order integer not null default 0,
  max_pairs integer not null default 16,
  prize_first integer not null default 0,
  prize_second integer not null default 0,
  accent text not null default 'lime',
  unique (tournament_id, slug)
);

create table if not exists courts (
  id serial primary key,
  tournament_id integer not null references tournaments(id) on delete cascade,
  name text not null,
  sort_order integer not null default 0
);

create table if not exists sponsors (
  id serial primary key,
  tournament_id integer references tournaments(id) on delete cascade,
  name text not null,
  tier text not null default 'oficial',
  accent text not null default '#14b8a6',
  sort_order integer not null default 0
);

create table if not exists groups (
  id serial primary key,
  tournament_id integer not null references tournaments(id) on delete cascade,
  category_id integer not null references categories(id) on delete cascade,
  name text not null,
  sort_order integer not null default 0
);

create table if not exists pairs (
  id serial primary key,
  tournament_id integer not null references tournaments(id) on delete cascade,
  category_id integer not null references categories(id) on delete cascade,
  player1_name text not null,
  player2_name text not null,
  phone text not null default '',
  club text not null default '',
  city text not null default '',
  notes text not null default '',
  payment_status text not null default 'pendiente',
  group_id integer references groups(id) on delete set null,
  seed integer,
  created_at timestamptz not null default now()
);

create table if not exists matches (
  id serial primary key,
  tournament_id integer not null references tournaments(id) on delete cascade,
  category_id integer not null references categories(id) on delete cascade,
  group_id integer references groups(id) on delete set null,
  phase text not null,
  round_label text not null default '',
  match_order integer not null default 0,
  court_id integer references courts(id) on delete set null,
  day_number integer not null default 1,
  scheduled_time text not null default '',
  pair1_id integer references pairs(id) on delete set null,
  pair2_id integer references pairs(id) on delete set null,
  pair1_label text not null default '',
  pair2_label text not null default '',
  set1_p1 integer,
  set1_p2 integer,
  set2_p1 integer,
  set2_p2 integer,
  tb_p1 integer,
  tb_p2 integer,
  winner_pair_id integer references pairs(id) on delete set null,
  status text not null default 'scheduled',
  next_match_id integer,
  next_slot integer,
  loser_next_match_id integer,
  loser_next_slot integer
);

create table if not exists app_kv (
  key text primary key,
  value text not null
);

create index if not exists idx_categories_tournament on categories(tournament_id);
create index if not exists idx_pairs_tournament on pairs(tournament_id);
create index if not exists idx_pairs_category on pairs(category_id);
create index if not exists idx_matches_tournament on matches(tournament_id);
create index if not exists idx_matches_category on matches(category_id);
create index if not exists idx_groups_category on groups(category_id);
