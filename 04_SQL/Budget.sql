-- Aissatou Diallo / Ateliers Nova
-- Ateliers Nova. Les coûts proviennent de relevés mensuels par atelier.
-- Script SQLite autonome sur une copie de Production.sqlite.
DROP VIEW IF EXISTS v_lecture;
DROP VIEW IF EXISTS v_ecarts;
DROP VIEW IF EXISTS v_motifs;
CREATE VIEW v_ecarts AS
WITH reel AS (
    SELECT *, 1.0 * "Budget" * "Produites" / NULLIF("Prévues",0) AS flexible
    FROM production
)
SELECT *, "Produites" - "Rebuts" AS conformes, "Coût" - "Budget" AS ecart,
       flexible - "Budget" AS effet_volume, "Coût" - flexible AS effet_cout
FROM reel;

CREATE VIEW v_motifs AS
SELECT Site, OrdreMois, 'Dimension' AS motif, Dimension AS quantite FROM production
UNION ALL SELECT Site, OrdreMois, 'Surface', Surface FROM production
UNION ALL SELECT Site, OrdreMois, 'Assemblage', Assemblage FROM production;

-- Le LAG ne traverse ni les sites ni les exercices.
CREATE VIEW v_lecture AS
WITH taux AS (
 SELECT *, 100.0*Rebuts/NULLIF(Produites,0) AS taux_pct FROM v_ecarts
)
SELECT Site,Mois,OrdreMois,Produites,Rebuts,taux_pct,
       taux_pct - LAG(taux_pct) OVER(PARTITION BY Site ORDER BY OrdreMois) AS variation_points,
       SUM(Produites) OVER(PARTITION BY Site ORDER BY OrdreMois) AS cumul_production,
       DENSE_RANK() OVER(PARTITION BY OrdreMois ORDER BY taux_pct DESC) AS rang_rebut
FROM taux;

SELECT Site, SUM(Produites) AS pieces, SUM(conformes) AS bonnes,
       ROUND(100.0*SUM(Rebuts)/SUM(Produites),3) AS taux_pct,
       SUM(ecart) AS ecart_eur, SUM(effet_volume) AS volume_eur, SUM(effet_cout) AS cout_eur
FROM v_ecarts GROUP BY Site ORDER BY cout_eur DESC;

WITH objectifs(points_base) AS (VALUES(200),(250),(300),(350),(400)),
site AS (SELECT Site,SUM(Produites) AS volume, SUM(Rebuts) AS rejets FROM production GROUP BY Site)
SELECT points_base/100.0 AS cible_pct,
       MAX(0,SUM(rejets)-CAST(SUM(volume)*points_base/10000 AS INTEGER)) AS effort_consolide,
       SUM(MAX(0,rejets-CAST(volume*points_base/10000 AS INTEGER))) AS effort_local
FROM site CROSS JOIN objectifs GROUP BY points_base ORDER BY points_base;

-- Zéro ligne attendue.
SELECT * FROM v_ecarts WHERE Dimension + Surface + Assemblage <> Rebuts
  OR Rebuts > Produites OR ABS(ecart - effet_volume - effet_cout)>0.005;
SELECT * FROM v_lecture WHERE OrdreMois = 8 ORDER BY rang_rebut;
