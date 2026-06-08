-- PROCEDURE: carregar_comandes_net (versió ampliada) --


DROP PROCEDURE IF EXISTS carregar_comandes_net;

DELIMITER $$
CREATE PROCEDURE carregar_comandes_net(IN p_nom_fitxer VARCHAR(255))
BEGIN
    DECLARE v_files INT DEFAULT 0;

    -- Netejar la taula destí
    TRUNCATE TABLE comandes_net;

    -- Inserir dades transformades
    INSERT INTO comandes_net (
        id_comanda, id_taula, data_comanda, hora_comanda,
        nom_plat, categoria_plat, preu, quantitat, id_cambrer,
        valoracio, es_cap_de_setmana, import_total
    )
    SELECT
        id_comanda,
        id_taula,
        data_comanda,
        hora_comanda,
        TRIM(LOWER(nom_plat)),
        categoria_plat,
        preu,
        quantitat,
        id_cambrer,
        COALESCE(valoracio, 0),
        CASE WHEN DAYOFWEEK(data_comanda) IN (1, 7) THEN TRUE ELSE FALSE END,
        preu * quantitat
    FROM comandes_raw;

    -- Comptar files inserides
    SET v_files = ROW_COUNT();

    -- Registrar l'execució a la taula de control
    INSERT INTO control_carregues (nom_fitxer, files_inserides, data_carrega)
    VALUES (p_nom_fitxer, v_files, NOW());

    SELECT v_files AS files_inserides, p_nom_fitxer AS fitxer_carregat;
END$$
DELIMITER ;