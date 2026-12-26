create table if not exists products (
  id serial primary key,
  name text not null,
  slug text unique not null,
  category text not null,
  description text not null default '',
  image_url text not null default '',
  price integer not null default 0,
  federated_price integer,
  stock integer not null default 0,
  active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists orders (
  id serial primary key,
  customer_name text not null,
  whatsapp text not null,
  city text not null default '',
  fulfillment text not null default 'pickup',
  club_pickup text not null default '',
  payment_method text not null default 'contra_entrega',
  status text not null default 'pendiente',
  player_id integer references players(id) on delete set null,
  notes text not null default '',
  total integer not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists order_items (
  id serial primary key,
  order_id integer not null references orders(id) on delete cascade,
  product_id integer references products(id) on delete set null,
  name text not null,
  unit_price integer not null,
  quantity integer not null
);

insert into app_kv (key, value) values ('store_whatsapp', '+504 9546-4985')
on conflict (key) do nothing;

insert into products (id, name, slug, category, description, image_url, price, federated_price, stock, active, sort_order) values
  (1, 'Tubo de pelotas económicas', 'tubo-pelotas-economicas', 'pelotas', 'Tubo de 3 pelotas de pádel para entrenamiento y partidos de club. Buen rebote y precio accesible.', '/tienda/pelotas.svg', 180, 150, 40, true, 1),
  (2, 'Pack 3 tubos de pelotas', 'pack-3-tubos', 'combos', 'Tres tubos de pelotas económicas. Ideal para academias, retas y fines de semana de torneo.', '/tienda/pack-pelotas.svg', 480, 420, 18, true, 2),
  (3, 'Overgrips x3', 'overgrips-x3', 'accesorios', 'Pack de 3 overgrips absorbentes. Mejor agarre en canchas techadas de Tegucigalpa y San Pedro Sula.', '/tienda/overgrips.svg', 150, 120, 55, true, 3),
  (4, 'Pala de iniciación FNPH', 'pala-iniciacion', 'palas', 'Pala redonda, ligera y tolerante. Recomendada para jugadores principiantes e intermedios.', '/tienda/pala-inicio.svg', 1850, 1650, 8, true, 4),
  (5, 'Pala avanzada carbono', 'pala-avanzada', 'palas', 'Pala de carbono con balance medio-alto para jugadores avanzados que buscan potencia y control.', '/tienda/pala-avanzada.svg', 4200, 3850, 5, true, 5),
  (6, 'Muñequeras FNPH', 'munequeras-fnph', 'accesorios', 'Par de muñequeras con los colores de la federación. Útiles en partidos largos y clima húmedo.', '/tienda/munequeras.svg', 220, 180, 24, true, 6)
on conflict (slug) do nothing;

select setval('products_id_seq', (select max(id) from products));
