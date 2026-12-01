-- Almacena funcionarios asignados a comisión dentro de cada rol.
create table if not exists public.comisiones (
  id uuid primary key default gen_random_uuid(),
  rol_id uuid not null references public.roles(id) on delete cascade,
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  funcionario_id uuid not null references public.personal(id) on delete restrict,
  destino text not null check (btrim(destino) <> ''),
  created_at timestamptz not null default now(),
  unique (rol_id, funcionario_id)
);

alter table public.comisiones enable row level security;

drop policy if exists "comisiones_owner_all" on public.comisiones;
create policy "comisiones_owner_all"
  on public.comisiones for all to authenticated
  using (auth.uid() = owner_id)
  with check (auth.uid() = owner_id);

grant select, insert, update, delete on public.comisiones to authenticated;
