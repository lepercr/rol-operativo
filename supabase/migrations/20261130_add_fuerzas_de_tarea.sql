-- Campos de las Fuerzas de Tarea en las asignaciones operativas.
alter table public.asignaciones
  add column if not exists encargado_id uuid references public.personal(id) on delete set null,
  add column if not exists acompanantes_ids uuid[] not null default '{}',
  add column if not exists personal_apoyo_ids uuid[] not null default '{}',
  add column if not exists hora_trabajo_inicio time,
  add column if not exists hora_trabajo_fin time;
