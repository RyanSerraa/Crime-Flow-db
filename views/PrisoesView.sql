create view vprisao
as
SELECT (f.ano || '-' || f.mes || '-' || f.dia)::DATE AS data_prisao,
       d.nome                                     AS droga,
       c.nome_abreviado                           AS nome_crime,
       a.nome_abreviado                           AS arma_usada,
       p.genero                                   AS sexo_criminoso,
       p.raca                                     AS raca_criminoso,
       p.tipo_pessoa                              AS tipo_criminoso,
       (p.faixa_inf || ' - ') || p.faixa_sup      AS faixa_etaria_criminoso,
       l.estado                                   AS estado,
       l.cidade                                   AS cidade,
       l.latitude                                 AS latitude,
       l.longitude                                AS longitude
FROM fprisao AS f
         JOIN dcrime AS c ON f.id_crime = c.id
         JOIN ddroga AS d ON f.id_droga = d.id
         JOIN darma AS a ON f.id_arma = a.id
         JOIN dpessoa AS p ON (f.id_pessoa = p.id) AND (f.id_faixa_etaria = p.id_faixa_etaria)
         JOIN dlocalidade AS l ON f.id_localidade = l.id;
