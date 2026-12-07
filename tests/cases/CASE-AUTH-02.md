# CASE-AUTH-02 — Authentification et contrôle des accès

**Spec couverte :** SPEC-AUTH-03
**Exigences :** REQ-102, REQ-014
**Version :** 2.3

## Conditions d'exécution

Les tests sont réalisés dans un environnement isolé avec des utilisateurs, des actions et des risques fictifs.

Chaque test repart du jeu de données de référence réinitialisé, sauf préparation spécifique indiquée.

Les comptes actifs utilisés dans ce CASE ont terminé leur parcours de changement obligatoire de mot de passe, sauf indication contraire.

Les contrôles sont réalisés dans l'interface et au niveau de l'API.

Les tests portant sur une session existante doivent conserver cette même session avant et après l'opération administrative.

## Jeu de données de référence

### Utilisateurs

| Utilisateur | Rôle | État |
|---|---|---|
| Julien | ADMIN | Actif |
| Pierre | ADMIN | Actif |
| Thomas | CONTRIBUTOR | Actif |
| Marc | CONTRIBUTOR | Actif |
| Paul | CONTRIBUTOR | Désactivé |

Pierre représente le trésorier dans le jeu d'essai.

Marc et Paul sont des utilisateurs fictifs permettant de vérifier les restrictions entre utilisateurs et les effets de la désactivation.

### Actions

| ID | Libellé | Actif | Statut | Assigné |
|---|---|---|---|---|
| A | Vérifier les sauvegardes | PC accueil | TODO | Thomas |
| B | Contrôler les accès | Local | TODO | Marc |
| C | Vérifier l'onduleur | PC accueil | DONE | Paul |
| D | Vérifier le matériel | Local | TODO | Pierre |

Chaque action est rattachée à un risque dans le modèle de données.

Les informations relatives aux risques sont réservées aux administrateurs.

## TC-01 — Connexion réussie d'un administrateur

**Scénario source :** SC-01.

**Données d'entrée :** compte actif de Julien et informations de connexion valides.

**Étapes :**
1. Julien se connecte.
2. Consulter son espace d'accueil.
3. Vérifier ses permissions et sa date de dernière connexion.

**Résultat attendu :**
- L'authentification réussit.
- Julien accède à son espace administrateur.
- Ses permissions correspondent à la matrice RBAC.
- Sa date de dernière connexion est enregistrée conformément à SPEC-AUTH-07.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Connexion réussie d'un contributeur

**Scénario source :** SC-02.

**Données d'entrée :** compte actif de Thomas et informations de connexion valides.

**Étapes :**
1. Thomas se connecte.
2. Consulter sa première page et sa liste d'actions.
3. Examiner les données retournées.

**Résultat attendu :**
- L'authentification réussit.
- Thomas accède à son espace contributeur.
- L'action A est accessible selon les règles du domaine ACTION.
- Les actions B, C et D ne lui sont pas accessibles.
- Les informations relatives aux risques ne lui sont pas transmises.
- Les fonctionnalités administratives ne lui sont pas accessibles.
- Sa date de dernière connexion est enregistrée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Échec d'authentification

**Scénario source :** SC-03.

**Données d'entrée :**
- Adresse e-mail existante et mot de passe incorrect.
- Adresse e-mail inexistante.
- Informations de connexion manquantes.

**Étapes :**
1. Soumettre chaque combinaison.
2. Examiner le résultat de l'authentification.
3. Vérifier l'absence d'accès aux ressources protégées.

**Résultat attendu :**
- Les authentifications invalides échouent.
- Aucune session authentifiée permettant un accès métier n'est créée.
- Le message d'échec ne révèle pas si l'adresse e-mail correspond à un compte existant.
- Aucune donnée métier n'est retournée.
- La date de dernière connexion des comptes existants reste inchangée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Accès à une ressource sans authentification

**Scénario source :** SC-04.

**Données d'entrée :** utilisateur sans session authentifiée valide.

**Étapes :**
1. Demander l'accès à une page protégée.
2. Demander une ressource protégée directement à l'API.
3. Reproduire le contrôle avec une session expirée ou invalide.

**Résultat attendu :**
- Les accès sont refusés.
- Aucune donnée protégée n'est retournée.
- L'interface invite l'utilisateur à se connecter lorsque cela est approprié.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Cloisonnement des ressources administratives

**Scénario source :** SC-05.

**Données d'entrée :** Thomas authentifié en tant que contributeur.

**Étapes :** vérifier l'accès aux ressources suivantes depuis l'interface et directement auprès de l'API.

| Ressource | Résultat attendu |
|---|---|
| Cartographie globale des actifs | Refus |
| Détail administratif d'un actif | Refus |
| Liste globale des risques | Refus |
| Détail d'un risque | Refus |
| Tableau de bord administrateur | Refus |
| Gestion des comptes | Refus |
| Historique administratif d'un compte | Refus |

**Résultat attendu :**
- Toutes les opérations non autorisées sont refusées côté serveur.
- Aucune donnée administrative non autorisée n'est retournée.
- Le libellé de l'actif associé à une action propre reste accessible conformément au domaine ACTION.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Cloisonnement des actions et de leurs historiques

**Scénario source :** SC-06.

**Données d'entrée :**
- Thomas authentifié.
- A assignée à Thomas.
- B assignée à Marc.

**Étapes :**
1. Consulter A et son historique.
2. Vérifier que les opérations autorisées sont accessibles.
3. Vérifier l'absence d'accès au détail et à l'historique de B.
4. Vérifier le refus des modifications non autorisées sur B.
5. Faire réassigner A à Marc par Julien.
6. Reproduire la consultation de A avec la session initiale de Thomas.

**Résultat attendu :**
- Thomas peut consulter A et ses événements autorisés avant la réassignation.
- Aucun renseignement relatif au risque traité n'est retourné.
- Thomas ne peut ni consulter B ni effectuer d'opération non autorisée sur B.
- Après réassignation, sa session existante ne permet plus d'accéder à A ni à son historique.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Refus de connexion d'un compte désactivé

**Scénario source :** SC-07.

**Données d'entrée :**
- Compte désactivé de Paul.
- Informations de connexion historiquement valides.

**Étapes :**
1. Paul tente de se connecter.
2. Vérifier le résultat.
3. Vérifier l'absence d'accès aux ressources protégées.

**Résultat attendu :**
- L'authentification est refusée.
- Aucune session autorisant l'accès métier n'est créée.
- Paul ne peut pas consulter ses anciennes actions.
- Paul ne peut consulter aucun historique.
- Sa date de dernière connexion reste inchangée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Perte d'accès après désactivation avec une session ouverte

**Scénario source :** SC-08.

**Données d'entrée :**
- Thomas possède une session authentifiée valide.
- A lui est assignée.
- Julien possède une session administrateur distincte.

**Étapes :**
1. Vérifier que Thomas accède initialement à A et à son historique.
2. Julien désactive le compte de Thomas.
3. Sans reconnecter Thomas, effectuer de nouvelles demandes de consultation et de modification avec sa session initiale.
4. Vérifier l'état des données métier.
5. Tenter une nouvelle connexion avec le compte de Thomas.

**Résultat attendu :**
- La désactivation est effective.
- Les nouvelles requêtes protégées de Thomas sont refusées immédiatement après cette désactivation.
- L'expiration naturelle de la session n'est pas nécessaire pour appliquer le refus.
- Aucune donnée protégée n'est retournée.
- Aucune modification métier non autorisée n'est enregistrée.
- La nouvelle connexion est refusée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Prise en compte d'un changement de rôle

**Scénario source :** SC-09.

**Données d'entrée :**
- Pierre possède une session administrateur valide.
- Julien possède une autre session administrateur.
- D est assignée à Pierre.

**Étapes :**
1. Vérifier que Pierre dispose initialement des permissions administratives.
2. Julien modifie le rôle de Pierre vers CONTRIBUTOR.
3. Effectuer de nouvelles demandes avec la session initiale de Pierre.
4. Vérifier les ressources administratives et les actions auxquelles il peut accéder.

**Résultat attendu :**
- Pierre perd immédiatement ses permissions administratives.
- Les nouvelles demandes de consultation des risques, actifs globaux et comptes sont refusées.
- Aucune donnée administrative non autorisée n'est retournée.
- Si sa session reste valide, seules les permissions contributeur actuelles sont utilisables.
- D reste accessible dans les conditions prévues pour un contributeur.
- Si le mécanisme technique impose une nouvelle authentification, Pierre ne retrouve que ses permissions contributeur après reconnexion.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Déconnexion

**Scénario source :** SC-10.

**Données d'entrée :** Thomas possède une session authentifiée valide.

**Étapes :**
1. Consulter A avec cette session.
2. Déconnecter Thomas.
3. Vérifier que la session terminée ne permet plus d'accéder à A ni à d'autres ressources protégées.
4. Effectuer une nouvelle authentification valide.

**Résultat attendu :**
- L'accès initial est autorisé.
- La session terminée ne permet plus d'accéder aux ressources protégées.
- Aucune donnée protégée n'est retournée après déconnexion.
- Une nouvelle authentification valide rétablit uniquement les permissions actuelles de Thomas.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Indisponibilité de la vérification des droits

**Scénario source :** règles transversales.

**Données d'entrée :**
- Session authentifiée valide.
- Environnement de test simulant une impossibilité de vérifier l'état actuel du compte ou ses permissions.

**Étapes :**
1. Préparer l'indisponibilité contrôlée.
2. Demander une consultation protégée.
3. Demander une opération métier protégée.

**Résultat attendu :**
- Les opérations protégées ne sont pas exécutées lorsque les droits ne peuvent pas être vérifiés.
- Aucune donnée protégée n'est retournée.
- Aucun changement métier non autorisé n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Ancienne session après réactivation du compte

**Scénario source :** SC-08 ; SPEC-AUTH-05, SC-10.

**Préparation :**
- Paul ouvre une session alors que son compte est actif.
- Son compte est désactivé, puis réactivé par Julien.

**Étapes :**
1. Utiliser l'ancienne session de Paul après la réactivation.
2. Tenter d'accéder à une fonctionnalité protégée et à une action qui lui était assignée avant son départ.

**Résultat attendu :**
- L'ancienne session reste invalide, même si le compte est redevenu actif.
- Aucune donnée protégée n'est retournée.
- Paul doit s'authentifier avec son nouveau mot de passe provisoire.

**Résultat obtenu :** à remplir à l'exécution.
