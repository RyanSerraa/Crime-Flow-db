-- DROP TYPE public.tipo_de_pessoa_enum;

CREATE TYPE public.tipo_de_pessoa_enum AS ENUM (
	'POLICIAL',
	'VÍTIMA',
	'CRIMINOSO');