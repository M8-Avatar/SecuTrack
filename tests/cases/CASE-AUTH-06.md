# CASE-AUTH-06 — Historique des événements de compte

**Spec couverte :** SPEC-AUTH-06
**Exigences :** REQ-009, REQ-013, REQ-014
**Version :** 2.3

## Conditions d'exécution

Les tests utilisent des utilisateurs, des actions et des événements fictifs dans un environnement isolé.

Les dates et heures du jeu d'essai sont exprimées dans le fuseau horaire Indian/Reunion.

L'horloge est simulée lorsque cela est nécessaire à la vérification des horodatages.

Chaque test repart d'un jeu de données réinitialisé ou d'une préparation spécifique.

Le support physique de persistance des événements de compte n'est pas imposé par ce CASE.

Les contrôles de persistance seront adaptés au choix effectué lors de la révision d'ADR-003.

## Jeu de données de référence

### Utilisateurs

| Utilisateur | Rôle final | État final |
|---|---|---|
| Julien | ADMIN | Actif |
| Pierre | ADMIN | Désactivé |
| Thomas | CONTRIBUTOR | Désactivé |
| Marc | CONTRIBUTOR | Actif |

### Historique de référence de Thomas

| ID | Date et heure | Événement | Auteur | Compte concerné | Ancienne valeur | Nouvelle valeur |
|---|---|---|---|---|---|---|
| E1 | 10/09/2026 09:00 | Création | Julien | Thomas | Non applicable | CONTRIBUTOR, actif |
| E2 | 12/09/2026 10:00 | Changement de rôle | Julien | Thomas | CONTRIBUTOR | ADMIN |
| E3 | 15/09/2026 11:00 | Changement de rôle | Julien | Thomas | ADMIN | CONTRIBUTOR |
| E4 | 18/09/2026 14:00 | Désactivation | Pierre | Thomas | Actif | Désactivé |

Pour la cohérence du jeu de données :

- Pierre est désactivé avant la promotion de Thomas.
- Pierre dispose de nouveau d'un rôle administrateur actif lors de E4, dans un état historique préparé pour le test.
- Pierre est désactivé après E4.

Ces états historiques sont des données préparées pour vérifier la conservation et l'attribution des événements. Ils ne constituent pas un scénario de validation de la réactivation des comptes.

Les tests d'opérations effectives décrits ci-dessous utilisent des préparations indépendantes respectant les règles actuelles de SPEC-AUTH-01 et SPEC-AUTH-05.

### Données complémentaires

- Marc possède un événement de création distinct, E5.
- Thomas possède une action terminée A et un historique d'action associé.
- Les événements du jeu de données sont encore compris dans leur durée de conservation.

## TC-01 — Traçabilité de la création d'un compte

**Scénario source :** SC-01.

**Données d'entrée :**
- Julien administrateur actif.
- Nouveau compte contributeur avec une adresse e-mail unique.

**Étapes :**
1. Julien crée le compte.
2. Consulter son historique de compte.
3. Vérifier les données persistées de l'événement.

**Résultat attendu :**
- Un événement de création est enregistré.
- L'auteur est Julien.
- Le compte concerné est le nouvel utilisateur.
- La date et l'heure correspondent à l'opération effectuée.
- Le rôle initial CONTRIBUTOR et l'état initial actif sont conservés.
- Aucun mot de passe ni résultat de hachage n'est présent.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Traçabilité d'un changement de rôle

**Scénario source :** SC-02.

**Préparation :**
- Julien est le seul administrateur actif.
- Thomas est contributeur actif.

**Étapes :**
1. Julien promeut Thomas vers ADMIN.
2. Julien rétrograde ensuite Thomas vers CONTRIBUTOR.
3. Consulter l'historique de compte de Thomas.
4. Examiner les données persistées.

**Résultat attendu :**
- Deux événements distincts de changement de rôle sont enregistrés.
- Chaque événement concerne Thomas.
- Julien est identifié comme auteur de chacun.
- Le premier événement conserve CONTRIBUTOR comme ancien rôle et ADMIN comme nouveau rôle.
- Le second conserve ADMIN comme ancien rôle et CONTRIBUTOR comme nouveau rôle.
- Les deux opérations possèdent leur propre horodatage.
- Le second changement ne modifie pas le premier événement.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Traçabilité d'une désactivation

**Scénario source :** SC-03.

**Préparation :** Thomas possède un compte contributeur actif.

**Étapes :**
1. Julien désactive Thomas.
2. Consulter l'historique du compte.
3. Examiner les données persistées de l'événement.

**Résultat attendu :**
- Un événement de désactivation est enregistré.
- Julien est l'auteur.
- Thomas est le compte concerné.
- L'ancien état actif et le nouvel état désactivé sont conservés.
- La date correspond à l'opération réalisée.
- Le compte n'est pas physiquement supprimé.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Consultation de l'historique d'un compte

**Scénario source :** SC-04.

**Données d'entrée :**
- Historique de référence de Thomas : E1 à E4.
- Événement E5 appartenant à Marc.
- Julien administrateur actif.

**Étapes :**
1. Julien ouvre la fiche de Thomas.
2. Consulter les événements affichés.
3. Vérifier leur contenu et leur ordre.
4. Ouvrir la fiche de Marc.

**Résultat attendu :**
- L'historique de Thomas affiche E1 à E4 dans l'ordre chronologique.
- Les auteurs, opérations et dates sont identifiables.
- Les anciennes et nouvelles valeurs des changements de rôle sont visibles.
- E5 n'est pas mélangé à l'historique de Thomas.
- L'événement E5 est accessible depuis la fiche de Marc.
- L'emplacement retenu correspond à la présentation provisoire dans la fiche de compte.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Conservation de l'historique après désactivation

**Scénario source :** SC-05.

**Préparation :**
- Thomas est initialement contributeur actif.
- Son compte possède des événements historiques.
- Thomas possède une action terminée A.
- L'historique de A contient des événements attribués à Thomas.

**Étapes :**
1. Enregistrer l'état initial des événements existants.
2. Julien désactive Thomas.
3. Consulter sa fiche de compte.
4. Consulter A et son historique.
5. Comparer les événements avant et après la désactivation.

**Résultat attendu :**
- Le compte de Thomas reste identifiable.
- Ses événements de compte antérieurs sont conservés.
- Ses événements d'action antérieurs sont conservés.
- Le nom de Thomas reste associé aux opérations réalisées.
- Les événements antérieurs ne sont pas réécrits.
- Un nouvel événement de désactivation est ajouté.
- Les administrateurs peuvent consulter les historiques autorisés.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Refus d'accès aux historiques de compte

**Scénario source :** SC-06.

### TC-06-A — Contributeur actif

**Données d'entrée :** Marc possède un compte contributeur actif.

**Étapes :**
1. Vérifier le refus d'accès à l'historique administratif de Thomas.
2. Vérifier le refus d'accès à son propre historique administratif.
3. Examiner les réponses de l'API.

**Résultat attendu :**
- Les deux accès sont refusés.
- Aucune donnée administrative non autorisée n'est retournée.
- Les éventuels droits de consultation de ses historiques d'action restent distincts des droits relatifs aux historiques de compte.

**Résultat obtenu :** à remplir à l'exécution.

### TC-06-B — Utilisateur désactivé avec une session antérieure

**Données d'entrée :**
- Pierre possède initialement un compte administrateur actif.
- Pierre possède une session authentifiée ouverte.
- Julien est un autre administrateur actif.

**Étapes :**
1. Vérifier que Pierre peut initialement consulter un historique de compte.
2. Julien désactive Pierre.
3. Vérifier de nouveau cet accès avec la session antérieure de Pierre.

**Résultat attendu :**
- L'accès était initialement autorisé.
- Après désactivation, l'accès est refusé immédiatement.
- Aucun contenu de l'historique n'est retourné.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Opérations refusées ou non abouties

**Scénario source :** SC-07.

### TC-07-A — Refus métier

**Données d'entrée :**
- Deux administrateurs actifs.
- Une demande de promotion supplémentaire.
- Une demande de création utilisant une adresse e-mail déjà enregistrée.

**Étapes :**
1. Soumettre chaque demande.
2. Vérifier son refus.
3. Examiner les événements métier correspondants.

**Résultat attendu :**
- Les opérations incompatibles avec les règles métier sont refusées.
- Aucun événement ne présente les opérations refusées comme réussies.

**Résultat obtenu :** à remplir à l'exécution.

### TC-07-B — Échec contrôlé de persistance

**Prérequis :** mécanisme de cohérence des écritures défini lors de la révision d'ADR-003.

**Données d'entrée :** demande administrative valide et simulation contrôlée d'un échec empêchant l'aboutissement de l'opération.

**Étapes :**
1. Préparer le scénario d'échec prévu par le mécanisme de persistance retenu.
2. Déclencher l'opération administrative.
3. Vérifier son état métier final.
4. Examiner l'historique présenté aux administrateurs.

**Résultat attendu :**
- L'état final du compte est cohérent avec le résultat réel de l'opération.
- Si l'opération n'a pas abouti, aucun événement ne la présente comme réussie.
- Les éventuelles traces techniques d'échec restent distinctes des événements métier réussis.
- Si l'opération a effectivement abouti, son événement de traçabilité doit être disponible selon les garanties définies lors de la conception.

**Résultat obtenu :** à remplir à l'exécution.
**État de préparation :** mécanisme technique en attente de la révision d'ADR-003.

## TC-08 — Historique en lecture seule

**Scénario source :** SC-08.

**Données d'entrée :** historique de référence E1 à E4.

**Étapes :**
1. Enregistrer l'état initial des événements persistés.
2. Julien consulte l'historique.
3. Vérifier l'absence de mécanisme métier d'édition ou de suppression individuelle.
4. Vérifier que les opérations serveur accessibles ne permettent pas de modifier ou supprimer individuellement ces événements.
5. Relire les données persistées.

**Résultat attendu :**
- Les événements sont consultables.
- Aucun mécanisme ordinaire de modification ou de suppression individuelle n'est accessible.
- Les demandes non autorisées sont refusées ou ne correspondent à aucune opération disponible.
- E1 à E4 restent inchangés.

Les traitements réglementaires de purge ne sont pas concernés par ce test.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Auteur ultérieurement désactivé

**Scénario source :** SC-05 et cas limites.

**Données d'entrée :**
- E4 identifie Pierre comme auteur.
- Pierre est désormais désactivé.
- Julien reste administrateur actif.

**Étapes :**
1. Julien consulte l'historique de Thomas.
2. Examiner E4 et ses données persistées.

**Résultat attendu :**
- E4 reste consultable.
- Pierre reste identifiable comme auteur.
- Son état désactivé ne modifie pas l'identité historique de l'auteur.
- L'événement conserve sa date et ses données métier.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Horodatages identiques

**Scénario source :** SC-04 et cas limites.

**Données d'entrée :**
- Compte de test possédant deux changements de rôle effectivement réalisés dans un ordre connu.
- Horodatages identiques à la précision retenue par le mécanisme de stockage.

**Étapes :**
1. Préparer les deux événements selon le mécanisme d'ordonnancement retenu.
2. Consulter plusieurs fois l'historique.
3. Comparer l'ordre affiché avec l'ordre effectif des opérations.

**Résultat attendu :**
- L'ordre de restitution reste stable.
- L'ordre affiché est cohérent avec l'ordre réel des changements.
- Les anciennes et nouvelles valeurs restent compréhensibles.
- Aucun événement n'est perdu ou dupliqué.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Absence d'événement pour une opération sans changement

**Scénario source :** cas limites.

**Données d'entrée :**
- Marc possède déjà le rôle CONTRIBUTOR.
- Thomas est déjà désactivé.

**Étapes :**
1. Julien demande d'attribuer de nouveau le rôle CONTRIBUTOR à Marc.
2. Julien demande de désactiver de nouveau Thomas.
3. Examiner leurs historiques.

**Résultat attendu :**
- Les états métier restent inchangés.
- Aucun événement de changement de rôle effectif n'est ajouté pour Marc.
- Aucun événement de désactivation effective n'est ajouté pour Thomas.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Traçabilité d'une réactivation

**Scénario source :** SC-09.

**Préparation :** Paul possède un compte désactivé, anciennement ADMIN.

**Étapes :**
1. Julien réactive le compte de Paul.
2. Julien consulte la fiche du compte de Paul.
3. Simuler une réactivation refusée sur un compte déjà actif.

**Résultat attendu :**
- L'historique de Paul contient un événement de réactivation indiquant Julien comme auteur et sa date.
- L'ancien état (désactivé), le nouvel état (actif), l'ancien rôle (ADMIN) et le nouveau rôle (CONTRIBUTOR) sont identifiables.
- Les événements précédents restent inchangés.
- Aucun mot de passe, résultat de hachage ou secret de session n'apparaît dans l'événement.
- La réactivation refusée ne génère aucun événement de réactivation réussie.

**Résultat obtenu :** à remplir à l'exécution.
