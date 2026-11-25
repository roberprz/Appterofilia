-- =========================================================
-- Modelo E-C corregido: Deportista, Competición, Participación, Tramo
-- Pegar entero en Supabase > SQL Editor > Run
-- =========================================================

-- DEPORTISTA
create table deportista (
  dni              text primary key,
  nombre           text not null,
  apellidos        text,
  fecha_nacimiento date,
  sexo             text
);

-- COMPETICIÓN
create table competicion (
  id_comp bigint generated always as identity primary key,
  nombre  text,
  fecha   date not null,
  tipo    text
);

-- PARTICIPACIÓN (Deportista 1:N Participación N:1 Competición)
create table participacion (
  id_dep       text   not null references deportista(dni)       on delete cascade,
  id_comp      bigint not null references competicion(id_comp) on delete cascade,
  dorsal       int,
  posicion     int,
  hora_inicio  timestamptz,
  hora_fin     timestamptz,
  tiempo_total interval generated always as (hora_fin - hora_inicio) stored,
  primary key (id_dep, id_comp),
  unique (id_comp, dorsal)          -- no se repite dorsal en la misma competición
);

-- TRAMO (Participación 1:N Tramo)
create table tramo (
  id_dep       text   not null,
  id_comp      bigint not null,
  nombre_ej    text   not null,
  hora_entrada timestamptz,
  hora_salida  timestamptz,
  tiempo_ej    interval generated always as (hora_salida - hora_entrada) stored,
  primary key (id_dep, id_comp, nombre_ej),
  foreign key (id_dep, id_comp)
    references participacion(id_dep, id_comp) on delete cascade
);

-- =========================================================
-- Seguridad (RLS): solo usuarios con sesión iniciada pueden leer/escribir
-- =========================================================
alter table deportista    enable row level security;
alter table competicion   enable row level security;
alter table participacion enable row level security;
alter table tramo         enable row level security;

create policy "autenticados" on deportista    for all to authenticated using (true) with check (true);
create policy "autenticados" on competicion   for all to authenticated using (true) with check (true);
create policy "autenticados" on participacion for all to authenticated using (true) with check (true);
create policy "autenticados" on tramo         for all to authenticated using (true) with check (true);
