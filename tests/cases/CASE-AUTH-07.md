# CASE-AUTH-07 — Date de dernière connexion

**Spec couverte :** SPEC-AUTH-07
**Exigences :** REQ-017
**Version :** 2.3
**Version cible :** V1 pour la collecte ; ultérieure pour l'affichage.

## Conditions d'exécution

Les tests utilisent un environnement isolé avec des utilisateurs fictifs.

L'horloge est simulée afin que les résultats ne dépendent pas de la date réelle d'exécution.

Les dates affichées sont exprimées dans le fuseau horaire Indian/Reunion.

Chaque test repart du jeu de données de référence réinitialisé, sauf préparation spécifique.

La date de dernière connexion est distincte de la date de création du compte, de la date de modification du compte et de la dernière activité de l'utilisateur.

Pour les tests de collecte, la donnée persistée est vérifiée directement, sans dépendre de l'existence de l'interface administrative de consultation.

| Test | Collecte V1 | Affichage ultérieur |
|---|---|---|
| TC-01 — Jamais connecté | ✓ | ✓ |
| TC-02 — Connexion réussie | ✓ | |
| TC-03 — Remplacement de la date | ✓ | |
| TC-04 — Échec d'authentification | ✓ | |
| TC-05 — Consultation administrative | | ✓ |
| TC-06 — Compte désactivé | ✓ | |
| TC-07 — Navigation | ✓ | |
| TC-08 — Première connexion | ✓ | |
| TC-09 — Renouvellement de session | ✓ | |
| TC-10 — Conservation après désactivation | ✓ | |
| TC-11 — Connexions concurrentes | ✓ | |

## Jeu de données de référence

| Utilisateur | Rôle | État | Dernière connexion | Changement obligatoire |
|---|---|---|---|---|
| Julien | ADMIN | Actif | 14/09/2026 08:00 | Non |
| Thomas | CONTRIBUTOR | Actif | 10/09/2026 14:00 | Non |
| Marc | CONTRIBUTOR | Actif | Aucune | Oui |
| Paul | CONTRIBUTOR | Désactivé | 05/09/2026 09:00 | Non |

Date de référence : 15/09/2026 à 09:00, heure locale de La Réunion.

## TC-01 — Compte jamais connecté

**Scénario source :** SC-01.

**Données d'entrée :**
- Julien authentifié.
- Nouveau compte utilisateur.
- Aucune connexion effectuée par le nouvel utilisateur.

**Étapes :**
1. Julien crée le compte.
2. Vérifier la donnée persistée de dernière connexion du nouvel utilisateur (V1).
3. Consulter la gestion des comptes (version ultérieure).

**Résultat attendu :**
- Aucune date de dernière connexion n'est enregistrée (V1).
- L'interface affiche « Jamais connecté » ou un libellé équivalent (version ultérieure).
- La date de création du compte n'est pas utilisée comme dernière connexion.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Enregistrement d'une connexion réussie

**Scénario source :** SC-02.

**Données d'entrée :**
- Thomas possède un compte actif.
- Son parcours d'initialisation du mot de passe est terminé.
- Date simulée : 15/09/2026 à 09:00.

**Étapes :**
1. Thomas effectue une authentification valide.
2. Vérifier qu'il accède normalement à son espace.
3. Vérifier la donnée persistée de dernière connexion de Thomas.

**Résultat attendu :**
- La connexion réussit.
- La dernière connexion de Thomas est enregistrée au 15/09/2026 à 09:00.
- La date correspond à la connexion effectivement réalisée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Remplacement de la dernière connexion

**Scénario source :** SC-03.

**Données d'entrée :**
- Thomas possède une dernière connexion au 10/09/2026 à 14:00.
- Première nouvelle connexion simulée le 15/09/2026 à 09:00.
- Deuxième nouvelle connexion simulée le 16/09/2026 à 10:00.

**Étapes :**
1. Thomas se connecte le 15/09/2026.
2. Vérifier la date enregistrée.
3. Thomas se déconnecte.
4. Thomas effectue une nouvelle connexion le 16/09/2026.
5. Vérifier la date enregistrée.

**Résultat attendu :**
- La première connexion remplace la date du 10/09/2026.
- La deuxième connexion remplace la date du 15/09/2026.
- La dernière connexion finale correspond au 16/09/2026 à 10:00.
- La gestion des comptes ne présente pas un historique exhaustif des connexions.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Échec d'authentification

**Scénario source :** SC-04.

**Données d'entrée :**
- Thomas possède une dernière connexion au 10/09/2026 à 14:00.
- Tentative d'authentification invalide le 15/09/2026 à 09:00.

**Étapes :**
1. Thomas effectue une tentative d'authentification invalide.
2. Vérifier la donnée persistée de dernière connexion de Thomas.

**Résultat attendu :**
- L'authentification échoue.
- La dernière connexion reste au 10/09/2026 à 14:00.
- La date de tentative échouée ne remplace pas la dernière connexion réussie.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Consultation par un administrateur

**Scénario source :** SC-05.

**Données d'entrée :** jeu de données de référence.

**Étapes :**
1. Julien consulte la gestion des comptes.
2. Vérifier les informations affichées pour Thomas, Marc et Paul.
3. Vérifier la restitution des dates dans le fuseau horaire de La Réunion.

**Résultat attendu :**
- Thomas présente une dernière connexion au 10/09/2026 à 14:00.
- Marc est identifiable comme jamais connecté.
- Paul présente sa dernière connexion historique au 05/09/2026 à 09:00.
- La désactivation de Paul n'empêche pas Julien de consulter cette information.
- Les dates affichées respectent le fuseau horaire local de l'association.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Connexion d'un utilisateur désactivé

**Scénario source :** SC-06.

**Données d'entrée :**
- Paul possède un compte désactivé.
- Sa dernière connexion est au 05/09/2026 à 09:00.
- Ses anciennes informations de connexion sont valides.

**Étapes :**
1. Paul tente de se connecter.
2. Vérifier la donnée persistée de dernière connexion de Paul.

**Résultat attendu :**
- L'authentification de Paul est refusée.
- Sa dernière connexion reste au 05/09/2026 à 09:00.
- Aucune date fictive de connexion réussie n'est enregistrée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Navigation pendant une session existante

**Scénario source :** SC-07.

**Données d'entrée :**
- Thomas effectue une connexion réussie le 15/09/2026 à 09:00.
- Sa session reste valide.

**Étapes :**
1. Actualiser une page à 09:15.
2. Consulter une autre page à 09:30.
3. Effectuer une opération métier autorisée à 10:00.
4. Vérifier la date de dernière connexion.

**Résultat attendu :**
- Les opérations autorisées restent réalisables.
- La dernière connexion reste au 15/09/2026 à 09:00.
- Les activités ultérieures ne remplacent pas cette date.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Première connexion avec changement obligatoire du mot de passe

**Scénario source :** SC-02 et cas limites.

**Données d'entrée :**
- Marc n'a jamais terminé de parcours d'authentification.
- Son compte nécessite un changement obligatoire de mot de passe.
- Authentification initiale simulée le 15/09/2026 à 09:00.
- Changement de mot de passe terminé à 09:05.

**Étapes :**
1. Marc s'authentifie avec son mot de passe provisoire à 09:00.
2. Vérifier sa dernière connexion avant le changement obligatoire.
3. Soumettre un mot de passe conforme à 09:05.
4. Vérifier l'accès normal à son espace.
5. Vérifier la donnée persistée de dernière connexion de Marc.

**Résultat attendu :**
- Avant la fin du changement obligatoire, la dernière connexion n'est pas renseignée.
- Après réalisation complète du parcours, Marc accède normalement à son espace.
- Sa dernière connexion est enregistrée au 15/09/2026 à 09:05.
- La date correspond à la fin du parcours d'authentification complet.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Renouvellement technique d'une session

**Scénario source :** SC-07 et cas limites.

**Prérequis :** mécanisme de session défini dans ADR-005.

**Données d'entrée :**
- Thomas possède une session valide.
- Dernière connexion : 15/09/2026 à 09:00.

**Étapes :**
1. Déclencher le renouvellement technique prévu par le mécanisme de session retenu, s'il existe.
2. Vérifier la date de dernière connexion.

**Résultat attendu :**
- En l'absence de nouvelle authentification complète, la dernière connexion reste inchangée.

Si le mécanisme retenu ne prévoit aucun renouvellement technique, le test sera déclaré non applicable avec justification.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Conservation de la dernière connexion après désactivation

**Scénario source :** cas limites.

**Données d'entrée :**
- Thomas possède une dernière connexion au 10/09/2026 à 14:00.
- Julien désactive son compte le 15/09/2026 à 09:00.

**Étapes :**
1. Désactiver Thomas.
2. Consulter sa fiche de compte.

**Résultat attendu :**
- Thomas est désactivé.
- Sa dernière connexion reste au 10/09/2026 à 14:00.
- La date de désactivation est conservée dans son historique administratif.
- La date de désactivation ne remplace pas la date de dernière connexion.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Connexions concurrentes

**Scénario source :** cas limites.

**Données d'entrée :**
- Deux authentifications complètes valides du même compte.
- Une authentification terminée à 09:00:00.
- Une authentification terminée à 09:00:01.
- Ordre de finalisation des écritures contrôlé dans l'environnement de test.

**Étapes :**
1. Exécuter les deux authentifications dans des conditions concurrentes.
2. Vérifier le résultat final de la mise à jour de la dernière connexion.

**Résultat attendu :**
- La dernière connexion correspond à l'authentification complète la plus récente, soit 09:00:01.
- Une écriture tardive correspondant à la connexion antérieure ne fait pas revenir la date à 09:00:00.

**Résultat obtenu :** à remplir à l'exécution.
