-- Crear la taula raw per emmagatzemar les dades originals del CSV --

USE lstaste_track;

CREATE TABLE comandes_raw (
    id_comanda      INT,
    id_taula        INT,
    data_comanda    DATE,
    hora_comanda    TIME,
    nom_plat        VARCHAR(150),
    categoria_plat  VARCHAR(50),
    preu            DECIMAL(6,2),
    quantitat       INT,
    id_cambrer      INT,
    valoracio       INT
);