-- 9
SELECT a.nom, a.prenom, COUNT(ec.id_livre) AS nb_livres
FROM auteur a
JOIN ecrire ec ON a.id_auteur = ec.id_auteur
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING COUNT(ec.id_livre) >= 2
ORDER BY nb_livres DESC;

-- 10
SELECT l.titre, COUNT(em.id_emprunt) AS nb_emprunts
FROM livre l
JOIN exemplaire ex ON l.id_livre = ex.id_livre
JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
GROUP BY l.id_livre, l.titre
ORDER BY nb_emprunts DESC
LIMIT 5;


-- 11
SELECT ad.nom, ad.prenom, COUNT(em.id_emprunt) AS nb_retards
FROM adherent ad
JOIN emprunt em ON ad.id_adherent = em.id_adherent
WHERE em.date_retour > em.date_retour_prevue
GROUP BY ad.id_adherent, ad.nom, ad.prenom
ORDER BY nb_retards DESC;


-- 12
SELECT parrain.nom, parrain.prenom, COUNT(filleul.id_adherent) AS nb_filleuls
FROM adherent parrain
JOIN adherent filleul ON parrain.id_adherent = filleul.id_parrain
GROUP BY parrain.id_adherent, parrain.nom, parrain.prenom
ORDER BY nb_filleuls DESC;
