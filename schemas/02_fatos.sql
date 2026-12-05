create table fconfrontosfatais
(
    id_pessoa        uuid        not null
        constraint ffatalencounters_pkey
            primary key,
    id_faixa_etaria  bigint      not null,
    id_causa_morte   uuid        not null
        constraint ffatalencounters_iddeathcause_fkey
            references dcausamorte,
    id_arma          uuid        not null
        constraint ffatalencounters_idweapon_fkey
            references darma,
    id_departamento  uuid        not null
        constraint ffatalencounters_iddept_fkey
            references ddepartamento,
    id_localidade    uuid        not null
        constraint ffatalencounters_idlocal_fkey
            references dlocalidade,
    status_de_ameaca ameaca_enum not null,
    fuga             fuga_enum   not null,
    camera_corporal  boolean,
    ano              bigint,
    mes              bigint,
    dia              bigint,
    constraint ffatalencounters_idperson_idgroupage_fkey
        foreign key (id_pessoa, id_faixa_etaria) references dpessoa
);


create table fcrime
(
    id_crime        uuid   not null
        constraint fcrime_idcrime_fkey
            references dcrime,
    id_pessoa       uuid   not null,
    id_faixa_etaria bigint not null,
    id_arma         uuid   not null
        constraint fcrime_idweapon_fkey
            references darma,
    id_localidade   uuid   not null
        constraint fcrime_idlocal_fkey
            references dlocalidade,
    ano             bigint not null,
    dia             bigint not null,
    mes             bigint not null,
    primary key (id_crime, id_pessoa, id_faixa_etaria, id_arma, id_localidade, dia, mes, ano),
    constraint fcrime_idperson_idgroupage_fkey
        foreign key (id_pessoa, id_faixa_etaria) references dpessoa
);

create table fmortepolicial
(
    id_pessoa       uuid   not null
        constraint fdeathpolice_pkey
            primary key,
    id_faixa_etaria bigint not null,
    id_causa_morte  uuid   not null
        constraint fdeathpolice_iddeathcause_fkey
            references dcausamorte,
    id_departamento uuid   not null
        constraint fdeathpolice_iddept_fkey
            references ddepartamento,
    id_localidade   uuid   not null
        constraint fdeathpolice_idlocal_fkey
            references dlocalidade,
    ano             bigint,
    mes             bigint,
    dia             bigint,
    constraint fdeathpolice_idperson_idgroupage_fkey
        foreign key (id_pessoa, id_faixa_etaria) references dpessoa
);

create table fprisao
(
    id_crime        uuid   not null
        constraint farrest_idcrime_fkey
            references dcrime,
    id_localidade   uuid   not null
        constraint farrest_idlocal_fkey
            references dlocalidade,
    id_pessoa       uuid   not null,
    id_faixa_etaria bigint not null,
    id_arma         uuid   not null
        constraint farrest_idweapon_fkey
            references darma,
    id_droga        uuid   not null
        constraint farrest_iddrug_fkey
            references ddroga,
    ano             bigint not null,
    dia             bigint not null,
    mes             bigint not null,
    constraint farrest_pkey
        primary key (id_crime, id_localidade, id_pessoa, id_faixa_etaria, id_arma, id_droga, dia, mes, ano),
    constraint farrest_idperson_idgroupage_fkey
        foreign key (id_pessoa, id_faixa_etaria) references dpessoa
);

create table ftiroteio
(
    id_pessoa        uuid        not null
        constraint fshootings_pkey
            primary key,
    id_arma          uuid        not null
        constraint fshootings_idweapon_fkey
            references darma,
    id_faixa_etaria  bigint      not null,
    id_localidade    uuid        not null
        constraint fshootings_idlocal_fkey
            references dlocalidade,
    id_causa_morte   uuid        not null
        constraint fshootings_idcausedeath_fkey
            references dcausamorte,
    status_de_ameaca ameaca_enum not null,
    fuga             fuga_enum   not null,
    camera_corporal  boolean,
    ano              bigint,
    mes              bigint,
    dia              bigint,
    constraint fshootings_idperson_idgroupage_fkey
        foreign key (id_pessoa, id_faixa_etaria) references dpessoa
);