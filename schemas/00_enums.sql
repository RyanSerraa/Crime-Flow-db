-- DROP TYPE public.ameaca_enum;

CREATE TYPE public.ameaca_enum AS ENUM (
	'ATAQUE',
	'OUTRO',
	'DESCONHECIDO');

-- DROP TYPE public.fuga_enum;

CREATE TYPE public.fuga_enum AS ENUM (
	'VEÍCULO',
	'A PÉ',
	'DESCONHECIDO',
	'NÃO FUGIU',
	'OTHER');
    
-- DROP TYPE public.tipo_de_pessoa_enum;

CREATE TYPE public.tipo_de_pessoa_enum AS ENUM (
	'POLICIAL',
	'VÍTIMA',
	'CRIMINOSO');

-- DROP TYPE public.raca_enum;

CREATE TYPE public.raca_enum AS ENUM (
	'BRANCO',
	'NEGRO',
	'ASIÁTICO',
	'DESCONHECIDO',
	'HISPÂNICO',
	'OUTROS');
-- DROP TYPE public.genero_enum;

CREATE TYPE public.genero_enum AS ENUM (
	'MASCULINO',
	'FEMININO',
	'DESCONHECIDO',
	'OUTROS');