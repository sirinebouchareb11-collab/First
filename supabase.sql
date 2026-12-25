-- FIRST : base de données Supabase
-- 1) Remplacez TON_EMAIL_ICI par l'email de votre compte admin (une seule fois, ligne 8).
-- 2) Collez tout ce fichier dans Supabase > SQL Editor, puis cliquez sur Run.

-- Seule la personne connectée avec cet email peut modifier les produits et les photos.
create or replace function public.is_owner()
returns boolean language sql stable as $$
  select (auth.jwt() ->> 'email') = 'TON_EMAIL_ICI'
$$;

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text not null default '',
  photo_url text not null default '',
  formats jsonb not null default '[]'::jsonb, -- liste de {n: nom, d: description, p: prix en DA}
  hidden boolean not null default false,
  position bigint not null default (extract(epoch from now()) * 1000)::bigint,
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;

-- Les clientes voient les produits visibles ; vous voyez tout.
create policy "Lecture des produits"
  on public.products for select
  using (hidden = false or public.is_owner());

create policy "Ajout par le propriétaire"
  on public.products for insert to authenticated
  with check (public.is_owner());

create policy "Modification par le propriétaire"
  on public.products for update to authenticated
  using (public.is_owner()) with check (public.is_owner());

create policy "Suppression par le propriétaire"
  on public.products for delete to authenticated
  using (public.is_owner());

-- Dossier des photos (public en lecture)
insert into storage.buckets (id, name, public)
values ('photos', 'photos', true)
on conflict (id) do nothing;

create policy "Photos visibles par tous"
  on storage.objects for select
  using (bucket_id = 'photos');

create policy "Photos gérées par le propriétaire"
  on storage.objects for all to authenticated
  using (bucket_id = 'photos' and public.is_owner())
  with check (bucket_id = 'photos' and public.is_owner());

-- Produits de départ (vous pourrez les modifier dans admin.html)
insert into public.products (name, description, formats, position) values
('Cookies fourrés', 'Croustillants dehors, fondants au cœur.',
 '[{"n":"Coffret de 6","d":"Six cookies fourrés, en boîte.","p":0}]', 1),
('Tiramisu', 'Crémeux et délicat, préparé à la commande.',
 '[{"n":"Portion individuelle","d":"Pour une personne.","p":0},{"n":"Format familial","d":"Le grand format, à partager autour de la table.","p":0}]', 2),
('Cake Dubaï', 'Chocolat, pistache et kunafa croustillante.',
 '[{"n":"Format à partager","d":"Pour quelques personnes.","p":0},{"n":"Grand format familial","d":"Présenté en coffret, pour toute la famille.","p":0}]', 3);
