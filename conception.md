# Conception de la base

## Regles de gestion
1. Une tournee est faite par un seul livreur, une seule moto et un seul trajet.
2. Un trajet relie un depot a une zone, avec une distance (aller). La tournee fait aller + retour.
3. Un livreur peut changer de moto d'un jour a l'autre, jamais en cours de tournee.
4. Hypothese : une moto a un seul livreur par jour, et inversement.
5. Benefice = recette - carburant.
6. Versement = total des recettes d'une moto sur une journee.
7. Salaire = versement x pct_superieur si versement >= minimum, sinon x pct_inferieur.
8. Le minimum et les pourcentages utilises sont ceux en vigueur le jour de la tournee.

## MLD (# = cle etrangere)
- moto(id_moto, immatriculation)
- livreur(id_livreur, nom, prenom)
- depot(id_depot, nom)
- zone(id_zone, nom)
- trajet(id_trajet, #id_depot, #id_zone, distance_km)
- tournee(id_tournee, #id_moto, #id_livreur, #id_trajet, debut, fin, recette, carburant)
- panne(id_panne, #id_moto, date_debut, date_fin)
- versement_minimum(id_versement, #id_moto, montant, date_application)
- parametre_salaire(id_parametre, date_application, pct_superieur, pct_inferieur)


