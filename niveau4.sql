-- 14
SELECT ad.nom, ad.prenom, COUNT(em.id_emprunt) AS emprunts_en_cours
FROM adherent ad
JOIN emprunt em ON ad.id_adherent = em.id_adherent
WHERE em.date_retour IS NULL
GROUP BY ad.id_adherent, ad.nom, ad.prenom
HAVING COUNT(em.id_emprunt) > 1
ORDER BY emprunts_en_cours DESC;


-- 15
SELECT 
    c.libelle AS categorie,
    COUNT(DISTINCT l.id_livre) AS nb_livres,
    COUNT(DISTINCT ex.id_exemplaire) AS nb_exemplaires,
    COUNT(em.id_emprunt) AS nb_emprunts
FROM categorie c
LEFT JOIN livre l ON c.id_categorie = l.id_categorie
LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
GROUP BY c.id_categorie, c.libelle
ORDER BY nb_emprunts DESC;
