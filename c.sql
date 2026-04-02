SELECT DISTINCT A.nom, A.prenom
FROM athlete A
JOIN participation P ON A.id_athlete = P.id_athlete
JOIN epreuve E ON P.id_epreuve = E.id_epreuve
LEFT JOIN run R ON A.id_athlete = R.id_athlete AND P.id_epreuve = R.id_epreuve
WHERE R.id_athlete IS NULL and E.id_epreuve = 1
