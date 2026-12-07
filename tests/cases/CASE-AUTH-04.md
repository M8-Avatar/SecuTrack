# CASE-AUTH-04 — Cycle de vie du mot de passe

**Spec couverte :** SPEC-AUTH-04
**Exigences :** REQ-104
**Version :** 2.3

## Conditions d'exécution

Les tests sont réalisés dans un environnement isolé avec des comptes fictifs.

Chaque test repart d'un jeu de données réinitialisé.

Les mots de passe utilisés sont des données de test distinctes, sélectionnées conformément à SPEC-AUTH-02.

Les modalités techniques d'initialisation, de réinitialisation et de révocation des sessions seront précisées dans ADR-005.

Les tests de ce CASE vérifient les comportements fonctionnels attendus, indépendamment du mécanisme technique retenu.

## Jeu de données de référence

| Utilisateur | Rôle | État | Changement obligatoire |
|---|---|---|---|
| Julien | ADMIN | Actif | Non |
| Pierre | ADMIN | Actif | Non |
| Thomas | CONTRIBUTOR | Actif | Non |
| Marc | CONTRIBUTOR | Actif | Oui |
| Paul | CONTRIBUTOR | Désactivé | Non |

Les valeurs des mots de passe provisoires ne sont pas inscrites dans ce document.

## TC-01 — Initialisation du mot de passe provisoire

**Scénario source :** SC-01.

**Données d'entrée :**
- Julien authentifié.
- Nouveau compte contributeur.
- Mot de passe provisoire conforme.

**Étapes :**
1. Créer le compte.
2. Vérifier son état d'initialisation.
3. Examiner les données enregistrées.
4. Vérifier les éventuelles demandes d'envoi d'e-mail.

**Résultat attendu :**
- Le compte est créé.
- Le mot de passe provisoire respecte la politique de SPEC-AUTH-02.
- Le compte nécessite un changement obligatoire de mot de passe.
- Le mot de passe n'est pas enregistré en clair.
- Aucun e-mail automatique n'est envoyé.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Changement obligatoire avant accès métier

**Scénario source :** SC-02.

**Données d'entrée :**
- Marc possède un compte actif.
- Son compte nécessite un changement obligatoire de mot de passe.
- Mot de passe provisoire valide.
- Nouveau mot de passe conforme et distinct du mot de passe provisoire.

**Étapes :**
1. Marc s'authentifie avec son mot de passe provisoire.
2. Vérifier le parcours présenté.
3. Vérifier qu'aucune fonctionnalité métier protégée n'est accessible avant le changement.
4. Marc définit son nouveau mot de passe.
5. Consulter son espace contributeur.
6. Vérifier que l'ancien mot de passe ne permet plus une nouvelle authentification.

**Résultat attendu :**
- Marc est invité à changer son mot de passe.
- Les fonctionnalités métier restent inaccessibles tant que le changement obligatoire n'est pas réalisé.
- Cette restriction est appliquée côté serveur.
- Le nouveau mot de passe est enregistré sous une forme protégée.
- L'obligation de changement est levée.
- Marc accède ensuite aux fonctionnalités correspondant à son rôle.
- L'ancien mot de passe provisoire ne permet plus de se connecter.
- La dernière connexion est enregistrée à l'issue du parcours complet.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Réinitialisation par un administrateur

**Scénario source :** SC-03.

**Données d'entrée :**
- Thomas possède un compte actif.
- Thomas possède une session authentifiée ouverte avant la réinitialisation.
- Julien est administrateur actif.

**Étapes :**
1. Vérifier l'accès initial de Thomas à son espace.
2. Julien réinitialise le mot de passe de Thomas.
3. Vérifier que la session antérieure ne permet plus d'accéder aux fonctionnalités protégées.
4. Vérifier que l'ancien mot de passe ne permet plus de se connecter.
5. Thomas s'authentifie avec le nouveau mot de passe provisoire.
6. Vérifier le changement obligatoire.
7. Terminer le parcours de changement de mot de passe.

**Résultat attendu :**
- La réinitialisation est effectuée.
- L'ancien mot de passe devient inutilisable.
- Les sessions antérieures ne permettent plus d'accéder aux fonctionnalités protégées.
- Thomas doit définir un nouveau mot de passe.
- Le changement obligatoire ne peut pas être contourné.
- Aucun e-mail automatique n'est envoyé.
- À l'issue du parcours, Thomas retrouve uniquement ses permissions actuelles.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Absence de réinitialisation publique autonome

**Scénario source :** SC-04.

**Données d'entrée :** utilisateur non authentifié ayant oublié son mot de passe.

**Étapes :**
1. Consulter les possibilités de récupération proposées sur la page de connexion.
2. Vérifier l'absence de mécanisme public de réinitialisation autonome.
3. Vérifier qu'aucune modification de mot de passe n'est autorisée sans les droits nécessaires.

**Résultat attendu :**
- L'utilisateur est invité à contacter un administrateur.
- Aucun mécanisme public ne permet de réinitialiser directement le mot de passe.
- Les informations d'authentification des comptes restent inchangées.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Refus de réinitialisation par un contributeur

**Scénario source :** SC-05.

**Données d'entrée :**
- Thomas authentifié.
- Marc possède un compte actif.

**Étapes :**
1. Vérifier que Thomas ne dispose pas de fonctionnalité administrative de réinitialisation du compte de Marc.
2. Vérifier le refus de cette opération au niveau de l'API.
3. Comparer les informations d'authentification de Marc avant et après la demande.

**Résultat attendu :**
- La réinitialisation est refusée.
- Les informations d'authentification de Marc restent inchangées.
- L'état de changement obligatoire de Marc reste inchangé.
- Aucun droit d'accès supplémentaire n'est attribué à Thomas.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Réinitialisation d'un compte désactivé

**Scénario source :** SC-06.

**Données d'entrée :**
- Julien authentifié.
- Paul possède un compte désactivé.

**Étapes :**
1. Julien demande une réinitialisation du mot de passe de Paul.
2. Vérifier le résultat.
3. Vérifier l'état du compte.
4. Vérifier qu'aucun accès à l'application n'est rétabli.

**Résultat attendu :**
- La réinitialisation est refusée.
- Le compte reste désactivé.
- Les informations d'authentification existantes ne sont pas remplacées.
- Aucune nouvelle possibilité d'accès n'est créée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Nouveau mot de passe non conforme

**Scénario source :** SC-02 et cas limites.

**Données d'entrée :**
- Marc utilise un mot de passe provisoire valide.
- Nouveau mot de passe de 13 caractères.
- Nouveau mot de passe appartenant aux mots de passe interdits par la politique de sécurité.

**Étapes :**
1. Marc commence son changement obligatoire.
2. Soumettre chaque mot de passe non conforme.
3. Vérifier l'état du parcours et les droits d'accès.

**Résultat attendu :**
- Chaque mot de passe non conforme est refusé.
- Le mot de passe provisoire n'est pas remplacé par une valeur invalide.
- L'obligation de changement demeure.
- Les fonctionnalités métier restent inaccessibles.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Réutilisation du mot de passe provisoire

**Scénario source :** SC-02 et cas limites.

**Données d'entrée :** Marc tente de définir comme nouveau mot de passe son mot de passe provisoire actuel.

**Étapes :**
1. Marc commence son changement obligatoire.
2. Il soumet le même mot de passe.
3. Vérifier le résultat.

**Résultat attendu :**
- Le changement est refusé.
- L'obligation de changement demeure.
- Les fonctionnalités métier restent inaccessibles.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Réinitialisation du mot de passe d'un administrateur

**Scénario source :** SC-03 et cas limites.

**Données d'entrée :**
- Julien et Pierre sont administrateurs actifs.
- Pierre ne dispose plus de son mot de passe.

**Étapes :**
1. Julien réinitialise le mot de passe de Pierre.
2. Pierre effectue son parcours de changement obligatoire.
3. Vérifier ses permissions après initialisation.

**Résultat attendu :**
- Julien peut réinitialiser le mot de passe de Pierre.
- Pierre doit définir un nouveau mot de passe.
- Les anciennes sessions de Pierre ne permettent plus d'accéder aux fonctionnalités protégées.
- Son rôle reste ADMIN.
- Le nombre d'administrateurs actifs reste inchangé.
- Pierre retrouve ses permissions administratives après réalisation du parcours complet.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Expiration du mot de passe provisoire

**Scénario source :** SC-07.

**Préparation :**
- Julien réinitialise le mot de passe de Thomas ; un mot de passe provisoire est généré.
- L'horloge est simulée.

**Étapes :**
1. Thomas ouvre le parcours de changement obligatoire avant l'expiration.
2. Simuler l'instant exact d'expiration du mot de passe provisoire.
3. Thomas tente de finaliser le changement, puis de s'authentifier avec le mot de passe provisoire.
4. Julien renouvelle l'accès provisoire de Thomas.
5. Tenter d'utiliser l'ancien mot de passe provisoire.

**Résultat attendu :**
- Le mot de passe provisoire expiré est refusé côté serveur, y compris si le parcours d'initialisation était déjà ouvert.
- Thomas doit demander un nouvel accès provisoire à un administrateur.
- Le renouvellement invalide immédiatement l'ancien mot de passe provisoire et les sessions antérieures.

**Résultat obtenu :** à remplir à l'exécution.
