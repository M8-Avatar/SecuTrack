# CASE-AUTH-03 — Création centralisée des comptes

**Spec couverte :** SPEC-AUTH-01
**Exigences :** REQ-009, REQ-010, REQ-103
**Version :** 2.3

## Conditions d'exécution

Les tests sont réalisés dans un environnement isolé.

Chaque test repart d'un jeu de données réinitialisé.

Les nouveaux utilisateurs disposent d'adresses e-mail fictives et de mots de passe conformes à SPEC-AUTH-02.

Les tests de concurrence doivent permettre un traitement simultané effectif des opérations, et non une simple exécution séquentielle.

Les contrôles portent sur l'interface, l'API, l'état des comptes persistés et les événements métier produits.

## Jeu de données de référence

| Utilisateur | Rôle | État | Adresse e-mail |
|---|---|---|---|
| Julien | ADMIN | Actif | julien@example.test |
| Pierre | ADMIN | Actif | pierre@example.test |
| Thomas | CONTRIBUTOR | Actif | thomas@example.test |
| Paul | CONTRIBUTOR | Désactivé | paul@example.test |

Marc et les autres utilisateurs créés pendant les tests ne sont pas présents initialement.

Lorsqu'un test nécessite un seul administrateur actif, le jeu de données est préparé avec Pierre désactivé.

## TC-01 — Création d'un compte contributeur

**Scénario source :** SC-01.

**Données d'entrée :**
- Julien authentifié.
- Prénom : Marc.
- Nom : Test.
- Adresse e-mail : marc@example.test.
- Rôle : CONTRIBUTOR.
- Mot de passe provisoire conforme.

**Étapes :**
1. Julien crée le compte.
2. Consulter la fiche du nouvel utilisateur.
3. Vérifier les données persistées.
4. Consulter l'historique du compte.

**Résultat attendu :**
- Le compte de Marc est créé.
- Son rôle est CONTRIBUTOR.
- Son compte est actif.
- Le changement obligatoire de mot de passe est requis.
- Le mot de passe n'est pas conservé en clair.
- Un événement de création identifie Julien comme auteur et Marc comme compte concerné.
- Aucun e-mail automatique n'est envoyé.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Création d'un compte administrateur

**Scénario source :** SC-02.

**Données d'entrée :**
- Julien est le seul administrateur actif.
- Pierre est désactivé dans ce jeu d'essai.
- Nouveau compte avec une adresse e-mail unique et le rôle ADMIN.

**Étapes :**
1. Julien crée le nouveau compte administrateur.
2. Vérifier le nombre d'administrateurs actifs.
3. Vérifier les permissions des deux administrateurs actifs.
4. Consulter l'historique du compte créé.

**Résultat attendu :**
- Le compte administrateur est créé.
- Deux administrateurs actifs existent.
- Le compte administrateur désactivé n'est pas comptabilisé parmi eux.
- Après initialisation de son mot de passe, le nouvel administrateur dispose des mêmes permissions administratives que Julien.
- Un événement de création est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Refus de création d'un troisième administrateur

**Scénario source :** SC-03.

**Données d'entrée :**
- Julien et Pierre sont administrateurs actifs.
- Nouveau compte proposé avec le rôle ADMIN.

**Étapes :**
1. Julien tente de créer le nouveau compte.
2. Vérifier le refus côté serveur.
3. Vérifier le nombre d'administrateurs actifs et les événements de compte.
4. Créer ensuite un compte contributeur avec une adresse disponible.

**Résultat attendu :**
- La création du troisième administrateur est refusée.
- Le nombre d'administrateurs actifs reste égal à deux.
- Un message explique la limite métier.
- Aucun événement de création administrative réussie n'est produit pour l'opération refusée.
- La création du compte contributeur reste autorisée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Refus de création par un contributeur

**Scénario source :** SC-04.

**Données d'entrée :** Thomas authentifié en tant que contributeur.

**Étapes :**
1. Vérifier l'absence de fonctionnalité administrative de création de compte dans son interface.
2. Soumettre une demande de création à l'API avec son identité authentifiée.
3. Vérifier les comptes et les événements persistés.

**Résultat attendu :**
- L'opération est refusée côté serveur.
- Aucun compte n'est créé.
- Aucun événement de création réussie n'est enregistré.
- Aucune donnée administrative non autorisée n'est retournée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Absence d'inscription publique

**Scénario source :** SC-05.

**Données d'entrée :** visiteur non authentifié.

**Étapes :**
1. Consulter la page de connexion.
2. Vérifier l'absence de formulaire ou de lien d'inscription publique.
3. Vérifier qu'aucune opération publique ne permet de créer un compte.
4. Vérifier les données persistées.

**Résultat attendu :**
- Aucun mécanisme public d'inscription n'est accessible.
- Toute création de compte sans autorisation administrative échoue.
- Aucun compte n'est créé.
- Aucun événement métier de création réussie n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Créations administratives concurrentes

**Scénario source :** SC-06.

**Données d'entrée :**
- Julien est le seul administrateur actif.
- Deux demandes valides de création de compte ADMIN.
- Deux adresses e-mail distinctes et disponibles.

**Étapes :**
1. Soumettre simultanément les deux demandes dans l'environnement de test.
2. Attendre la fin effective des opérations.
3. Vérifier les comptes enregistrés.
4. Vérifier les événements de création correspondants.

**Résultat attendu :**
- Au maximum une création administrative supplémentaire réussit.
- Le nombre d'administrateurs actifs ne dépasse jamais deux.
- Toute création incompatible avec la limite est refusée.
- Aucun événement ne présente une création non aboutie comme réussie.
- Chaque compte effectivement créé dispose de son événement de création.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Unicité de l'adresse e-mail

**Scénario source :** cas limites.

**Données d'entrée :**
- thomas@example.test : compte actif existant.
- paul@example.test : compte désactivé existant.

**Étapes :**
1. Julien tente de créer un compte avec l'adresse de Thomas.
2. Julien tente de créer un compte avec l'adresse de Paul.
3. Vérifier les comptes et leurs historiques.

**Résultat attendu :**
- Les deux créations sont refusées.
- Les comptes existants ne sont ni remplacés ni modifiés.
- Le compte de Paul reste désactivé.
- Aucun doublon d'adresse e-mail n'est créé.
- Aucun événement de création réussie n'est enregistré.
- Le retour d'un ancien bénévole, comme Paul, se traite désormais par la réactivation de son compte existant (SPEC-AUTH-05, SC-10 ; CASE-AUTH-05, TC-14), et non par une nouvelle création.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Données obligatoires manquantes

**Scénario source :** SC-01 et cas limites.

**Données d'entrée :** demandes de création comportant chacune une donnée obligatoire manquante.

| Donnée manquante | Résultat attendu |
|---|---|
| Prénom | Refus |
| Nom | Refus |
| Adresse e-mail | Refus |
| Rôle | Refus |
| Informations nécessaires à l'initialisation du mot de passe | Refus |

**Étapes :**
1. Soumettre chaque demande.
2. Vérifier le résultat côté serveur.
3. Vérifier les données persistées.

**Résultat attendu :**
- Chaque demande incomplète est refusée.
- Aucun compte incomplet n'est créé.
- Aucun événement de création réussie n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Rôle inconnu

**Scénario source :** cas limites.

**Données d'entrée :** demande de création comportant un rôle extérieur à l'énumération Role.

**Étapes :**
1. Julien soumet la demande.
2. Vérifier les comptes persistés.

**Résultat attendu :**
- La demande est refusée côté serveur.
- Aucun compte avec un rôle inconnu n'est créé.
- Aucun rôle supplémentaire n'est introduit.
- Aucun événement de création réussie n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.
