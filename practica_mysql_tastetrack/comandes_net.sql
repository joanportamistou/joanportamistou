-- Creacio de la taula comandes_net --
CREATE TABLE comandes_net (
    id_comanda        INT             PRIMARY KEY,
    id_taula          INT             NOT NULL,
    data_comanda      DATE            NOT NULL,
    hora_comanda      TIME            NOT NULL,
    nom_plat          VARCHAR(150)    NOT NULL,
    categoria_plat    VARCHAR(50)     NOT NULL,
    preu              DECIMAL(6,2)    NOT NULL,
    quantitat         INT             NOT NULL,
    id_cambrer        INT             NOT NULL,
    valoracio         INT             NOT NULL DEFAULT 0,
    es_cap_de_setmana BOOLEAN         NOT NULL,
    import_total      DECIMAL(8,2)    NOT NULL
);