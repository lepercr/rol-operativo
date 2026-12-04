alter table public.asignaciones
  add column if not exists desayuno_hasta time,
  add column if not exists almuerzo_hasta time,
  add column if not exists cafe_hasta time,
  add column if not exists cena_hasta time;
