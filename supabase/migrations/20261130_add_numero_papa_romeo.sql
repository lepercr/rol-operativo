-- Guarda un número de 00 a 99 para las unidades Papa Romeo.
alter table public.asignaciones
  add column if not exists numero_pareja text;

-- Asigna números a las parejas de roles anteriores para conservar su identificación.
with parejas_numeradas as (
  select id,
         lpad((row_number() over (partition by rol_id order by created_at, id) - 1)::text, 2, '0') as numero
  from public.asignaciones
  where tipo_unidad = 'pareja'
    and (numero_pareja is null or btrim(numero_pareja) = '')
)
update public.asignaciones as a
set numero_pareja = p.numero
from parejas_numeradas as p
where a.id = p.id;
