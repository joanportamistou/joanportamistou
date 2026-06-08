-- Pas 2 Verificar resultats --
SELECT COUNT(*) AS total FROM comandes_net;
SELECT * FROM comandes_net LIMIT 5;

-- Verificar cap de setmana
SELECT es_cap_de_setmana, COUNT(*) as total
FROM comandes_net
GROUP BY es_cap_de_setmana;

-- Verificar valoracio nul·la convertida a 0
SELECT COUNT(*) AS valoracions_zero FROM comandes_net WHERE valoracio = 0;