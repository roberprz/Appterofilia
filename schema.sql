-- =========================================================
-- Modelo E-C: App de planificación y entrenamiento en halterofilia
-- Todas las relaciones son 1:N (Regla 4): la clave del lado 1
-- pasa a la entidad del lado N y la relación no genera tabla.
-- =========================================================

create table public.atleta (
  dni text primary key,
  nombre_apellidos text not null,
  foto text,
  fecha_nacimiento date
);

-- ATLETA 1 -- PADECE -- N LESIÓN
create table public.lesion (
  dni text not null references public.atleta(dni) on delete cascade,
  fecha_lesion date not null,
  tipo_lesion text not null,
  primary key (dni, fecha_lesion)
);

-- ATLETA 1 -- REALIZA -- N PESAJE
create table public.pesaje (
  dni text not null references public.atleta(dni) on delete cascade,
  fecha_pesaje date not null,
  peso numeric(5,2) not null,
  primary key (dni, fecha_pesaje)
);

-- ATLETA 1 -- REALIZA -- N EJERCICIOS
create table public.ejercicios (
  id_ejercicio bigint generated always as identity primary key,
  dni text not null references public.atleta(dni) on delete cascade,
  movimientos_olimpicos text,
  basicos_accesorios text,
  rpe smallint check (rpe between 1 and 10)
);

-- EJERCICIOS 1 -- CONTIENE -- N SESIONES
create table public.sesiones (
  id_sesion bigint generated always as identity primary key,
  dni text not null references public.atleta(dni) on delete cascade,
  id_ejercicio bigint references public.ejercicios(id_ejercicio) on delete set null,
  dia date not null,
  asistencia boolean not null default true,
  duracion integer,
  orientacion text
);

-- ATLETA 1 -- REALIZA -- N TOMA DE MARCAS
create table public.toma_marcas (
  dni text not null references public.atleta(dni) on delete cascade,
  fecha_realizacion date not null,
  max_carga_sentadilla numeric(6,2),
  n_intentos_sentadilla smallint,
  max_carga_peso_muerto numeric(6,2),
  n_intentos_peso_muerto smallint,
  max_carga_press_banca numeric(6,2),
  n_intentos_press_banca smallint,
  primary key (dni, fecha_realizacion)
);

-- TOMA DE MARCAS 1 -- INCLUYE -- N SENTADILLA / PESO MUERTO / PRESS DE BANCA
create table public.sentadilla (
  dni text not null, fecha_realizacion date not null,
  n_intento smallint not null, carga numeric(6,2) not null, validez boolean not null,
  primary key (dni, fecha_realizacion, n_intento),
  foreign key (dni, fecha_realizacion) references public.toma_marcas(dni, fecha_realizacion) on delete cascade
);
create table public.peso_muerto (
  dni text not null, fecha_realizacion date not null,
  n_intento smallint not null, carga numeric(6,2) not null, validez boolean not null,
  primary key (dni, fecha_realizacion, n_intento),
  foreign key (dni, fecha_realizacion) references public.toma_marcas(dni, fecha_realizacion) on delete cascade
);
create table public.press_banca (
  dni text not null, fecha_realizacion date not null,
  n_intento smallint not null, carga numeric(6,2) not null, validez boolean not null,
  primary key (dni, fecha_realizacion, n_intento),
  foreign key (dni, fecha_realizacion) references public.toma_marcas(dni, fecha_realizacion) on delete cascade
);
