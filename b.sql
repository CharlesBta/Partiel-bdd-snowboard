SELECT A.nom, A.prenom FROM athlete as A
JOIN participation ON A.id_athlete = participation.id_athlete
GROUP BY A.id_athlete, A.nom, A.prenom
HAVING COUNT(participation.id_epreuve) >= 2
