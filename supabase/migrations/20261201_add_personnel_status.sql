alter table public.comisiones add column if not exists tipo_situacion text not null default 'Comisión' check (tipo_situacion in ('Comisión','Vacaciones','Incapacidad'));
