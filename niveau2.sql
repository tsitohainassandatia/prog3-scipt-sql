-- 4
SELECT e.code_barre, l.titre, c.libelle AS categorie
FROM exemplaire e
JOIN livre l ON e.id_livre = l.id_livre
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE e.etat = 'mauvais';

-- 5 
SELECT l.titre, c.libelle AS categorie
FROM livre l
JOIN ecrire ec ON l.id_livre = ec.id_livre
JOIN auteur a ON ec.id_auteur = a.id_auteur
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE a.nom = 'Camus' AND a.prenom = 'Albert';

-- 6 
SELECT em.date_emprunt, l.titre, em.date_retour
FROM emprunt em
JOIN adherent ad ON em.id_adherent = ad.id_adherent
JOIN exemplaire ex ON em.id_exemplaire = ex.id_exemplaire
JOIN livre l ON ex.id_livre = l.id_livre
WHERE ad.nom = 'Rasoanaivo' AND ad.prenom = 'Lova'
ORDER BY em.date_emprunt DESC;

-- 7
SELECT filleul.nom, filleul.prenom, filleul.email
FROM adherent filleul
JOIN adherent parrain ON filleul.id_parrain = parrain.id_adherent
WHERE parrain.nom = 'Rakotomalala' AND parrain.prenom = 'Andrianina';
