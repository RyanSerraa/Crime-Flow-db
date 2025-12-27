-- DROP TYPE public.genero_enum;

CREATE TYPE public.genero_enum AS ENUM (
	'MASCULINO',
	'FEMININO',
	'DESCONHECIDO',
	'OUTROS');