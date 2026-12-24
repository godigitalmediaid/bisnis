create table if not exists public.products (
  id bigint primary key,
  name text not null,
  category text not null check (category in ('Atasan','Bawahan','Aksesori')),
  price integer not null check (price >= 0),
  stock integer not null default 0 check (stock >= 0),
  image text not null default '',
  tag text not null default ''
);
alter table public.products enable row level security;
-- Public storefront can read catalog. Writes should be done only through a trusted server/admin function.
create policy "products are readable" on public.products for select using (true);
