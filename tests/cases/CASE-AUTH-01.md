# CASE-AUTH-01 — Politique de mots de passe et minimisation des données

**Spec couverte :** SPEC-AUTH-02
**Exigences :** REQ-104, REQ-105
**Version :** 2.2

## Conditions d'exécution

Les tests sont réalisés dans un environnement isolé, avec des comptes et des données fictifs.

Chaque test repart d'un jeu de données réinitialisé.

Les contrôles de validation sont réalisés côté serveur, indépendamment des contrôles présents dans l'interface.

Les mots de passe utilisés sont exclusivement des données de test. Ils ne doivent pas être réutilisés pour des comptes réels.

Les paramètres techniques nécessaires aux tests de limitation des tentatives et de rejet des mots de passe prévisibles seront fournis par ADR-005.

## Jeu de données de référence

| Utilisateur | Rôle | État |
|---|---|---|
| Julien | ADMIN | Actif |
| Thomas | CONTRIBUTOR | Actif |

Les comptes possèdent des informations d'identification fictives.

Les mots de passe de test sont générés ou sélectionnés dans l'environnement de test selon les propriétés demandées par chaque scénario.

## TC-01 — Refus d'un mot de passe trop court

**Scénario source :** SC-01.

**Données d'entrée :**
- Mot de passe vide.
- Mot de passe de 8 caractères.
- Mot de passe de 12 caractères.
- Mot de passe de 13 caractères.

**Étapes :**
1. Julien tente de créer un compte avec chacun des mots de passe.
2. Thomas tente de définir chacun de ces mots de passe lors d'un changement obligatoire.
3. Vérifier les résultats côté serveur.

**Résultat attendu :**
- Chaque mot de passe est refusé.
- La longueur minimale annoncée est de 14 caractères.
- Aucun compte invalide n'est créé.
- Le mot de passe existant reste inchangé en cas de refus.
- L'obligation de changement de mot de passe demeure lorsqu'elle était applicable.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Acceptation sans composition imposée

**Scénario source :** SC-02.

**Données d'entrée :** mots de passe de test non prévisibles, ne figurant pas parmi les mots de passe interdits.

| Jeu | Longueur | Composition |
|---|---|---|
| P1 | 14 caractères | Lettres minuscules uniquement |
| P2 | 14 caractères | Lettres majuscules et minuscules |
| P3 | 14 caractères | Lettres et chiffres |
| P4 | 20 caractères | Lettres uniquement |
| P5 | 20 caractères | Lettres, chiffres et caractères spéciaux |

**Étapes :**
1. Soumettre chaque mot de passe dans le cadre d'une opération autorisée.
2. Vérifier le résultat de la validation côté serveur.

**Résultat attendu :**
- Tous les mots de passe satisfont la condition minimale de longueur.
- Aucun n'est refusé uniquement pour absence de majuscule, de chiffre ou de caractère spécial.
- Les autres critères de sécurité restent applicables.
- Aucun message n'impose une composition contraire à SPEC-AUTH-02.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Protection du mot de passe enregistré

**Scénario source :** SC-03.

**Données d'entrée :**
- Julien crée un compte utilisateur.
- Thomas dispose d'un compte permettant un changement de mot de passe.

**Étapes :**
1. Créer un compte avec un mot de passe conforme.
2. Examiner les données persistées.
3. Effectuer un changement de mot de passe autorisé.
4. Examiner de nouveau les données persistées.
5. Consulter les données de compte retournées par l'API.
6. Examiner les événements métier produits.

**Résultat attendu :**
- Le mot de passe n'est pas conservé en clair.
- Le stockage repose sur un mécanisme de hachage adapté aux mots de passe.
- Le mot de passe et son résultat de hachage ne sont pas retournés dans les données de compte.
- Aucun événement métier ne contient le mot de passe ni son résultat de hachage.
- Après changement réussi, l'ancien mot de passe ne permet plus de s'authentifier.

La validation de l'algorithme et de ses paramètres dépend des décisions prises dans ADR-005.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Minimisation des données lors de la création

**Scénario source :** SC-04.

**Données d'entrée :**
- Julien authentifié.
- Formulaire de création de compte.
- Données fictives supplémentaires : téléphone, adresse postale, date de naissance et adresse IP.

**Étapes :**
1. Consulter les champs demandés dans le formulaire.
2. Créer un compte avec les informations nécessaires.
3. Soumettre également des données personnelles non prévues par le modèle.
4. Examiner les informations effectivement enregistrées.

**Résultat attendu :**
- Les champs demandés sont limités aux informations nécessaires à la création du compte.
- Les données personnelles supplémentaires ne sont pas enregistrées.
- Aucune adresse IP n'est conservée comme donnée du compte.
- Les éventuels identifiants et champs techniques nécessaires restent distincts des données personnelles superflues.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Minimisation des données dans les historiques

**Scénario source :** SC-05.

**Données d'entrée :** opérations fictives de création de compte, d'authentification, de changement de rôle et de désactivation.

**Étapes :**
1. Réaliser les opérations prévues.
2. Examiner les événements métier effectivement produits.
3. Vérifier les informations enregistrées dans les données de suivi.

**Résultat attendu :**
- Les informations nécessaires à la compréhension des événements sont conservées.
- Aucun mot de passe n'est présent.
- Aucun résultat de hachage de mot de passe n'est présent.
- Aucun secret de session n'est présent.
- Aucune adresse IP n'est enregistrée dans le journal métier.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Limitation des tentatives d'authentification

**Scénario source :** SC-06.

**Prérequis :** paramètres de limitation et modalités de reprise définis dans ADR-005.

**Données d'entrée :**
- Compte actif dédié au test.
- Informations de connexion incorrectes.
- Paramètres de limitation retenus dans ADR-005.

**Étapes :**
1. Exécuter le scénario de tentatives échouées prévu par la politique de sécurité dans l'environnement de test.
2. Vérifier l'application de la restriction au seuil prévu.
3. Vérifier que cette restriction est appliquée côté serveur.
4. Vérifier le comportement de reprise conformément aux paramètres retenus.

**Résultat attendu :**
- La restriction définie dans ADR-005 est effectivement appliquée.
- Les tentatives suivantes respectent les conditions prévues par cette restriction.
- Le contrôle ne dépend pas uniquement de l'interface.
- Aucune authentification refusée ne donne accès aux ressources protégées.
- Les modalités de reprise correspondent à la politique de sécurité validée.

Les contrôles relatifs au risque de blocage abusif seront précisés à partir d'ADR-005.

**Résultat obtenu :** à remplir à l'exécution.
**État de préparation :** paramètres techniques en attente d'ADR-005.

## TC-07 — Refus d'un mot de passe prévisible

**Scénario source :** SC-07.

**Prérequis :** critères de rejet définis dans ADR-005.

**Données d'entrée :**
- Mot de passe de 14 caractères ou plus appartenant aux mots de passe interdits.
- Mot de passe de 14 caractères ou plus satisfaisant la politique retenue.

**Étapes :**
1. Tenter de définir le premier mot de passe.
2. Vérifier le refus côté serveur.
3. Tenter de définir le second mot de passe.
4. Vérifier le résultat de la validation.

**Résultat attendu :**
- Le premier mot de passe est refusé malgré sa longueur suffisante.
- Le message invite l'utilisateur à choisir un autre mot de passe.
- Le second mot de passe est accepté s'il satisfait l'ensemble des critères.
- Aucun refus ne repose uniquement sur l'absence d'une catégorie de caractères.
- Le mot de passe existant reste inchangé en cas de refus.

**Résultat obtenu :** à remplir à l'exécution.
**État de préparation :** critères techniques en attente d'ADR-005.
