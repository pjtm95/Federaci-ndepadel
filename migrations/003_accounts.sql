create table if not exists clubs (
  id serial primary key,
  name text not null,
  slug text unique not null,
  city text not null default '',
  affiliated boolean not null default true,
  access_code_hash text,
  created_at timestamptz not null default now()
);

create table if not exists players (
  id serial primary key,
  email text unique,
  password_hash text,
  full_name text not null,
  phone text not null default '',
  city text not null default '',
  club_name text not null default '',
  category text not null default 'Intermedio',
  status text not null default 'normal',
  carnet_number text unique,
  club_id integer references clubs(id) on delete set null,
  federated_at timestamptz,
  created_at timestamptz not null default now()
);

alter table pairs add column if not exists player1_account_id integer references players(id) on delete set null;
alter table pairs add column if not exists player2_account_id integer references players(id) on delete set null;

create table if not exists sessions (
  id text primary key,
  kind text not null,
  subject_id integer not null,
  expires_at timestamptz not null,
  created_at timestamptz not null default now()
);

create index if not exists idx_players_status on players(status);
create index if not exists idx_players_name on players(full_name);
create index if not exists idx_sessions_expires on sessions(expires_at);
