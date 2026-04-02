SELECT
    A.nom as Name,
    A.prenom as Firstname,
    epreuve.nom,
    (
        SELECT AVG(note.valeur * critere.poids)
        FROM run
        JOIN note ON note.id_run = run.id_run
        JOIN critere ON note.id_critere = critere.id_critere
        WHERE run.id_athlete = A.id_athlete
    ) as moyenne_ponderee
FROM athlete as A
JOIN participation ON A.id_athlete = participation.id_athlete
JOIN epreuve ON participation.id_epreuve = epreuve.id_epreuve
JOIN run ON run.id_athlete = A.id_athlete
JOIN note ON note.id_run = run.id_run
JOIN critere ON note.id_critere = critere.id_critere

