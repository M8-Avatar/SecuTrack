# CASE-AUTH-05 — Gestion des comptes et des départs

**Spec couverte :** SPEC-AUTH-05
**Exigences :** REQ-009, REQ-010, REQ-014
**Version :** 2.3

## Conditions d'exécution

Les tests utilisent un environnement isolé contenant des comptes et des actions fictifs.

Chaque test repart du jeu de données de référence réinitialisé, sauf préparation spécifique.

Les comptes actifs utilisés ont terminé leur parcours d'initialisation du mot de passe.

Les opérations administratives sont vérifiées côté serveur.

Les tests de concurrence nécessitent un traitement simultané effectif des opérations.

Les tests de réassignation réutilisent les règles d'acceptation de SPEC-ACTION-01 et SPEC-ACTION-03.

## Jeu de données de référence

### Utilisateurs

| Utilisateur | Rôle | État |
|---|---|---|
| Julien | ADMIN | Actif |
| Pierre | ADMIN | Actif |
| Thomas | CONTRIBUTOR | Actif |
| Marc | CONTRIBUTOR | Actif |
| Paul | CONTRIBUTOR | Désactivé |

### Actions

| ID | Libellé | Statut | Assigné |
|---|---|---|---|
| A | Vérifier les sauvegardes | TODO | Thomas |
| B | Mettre à jour l'antivirus | IN_PROGRESS | Thomas |
| C | Vérifier l'onduleur | DONE | Thomas |
| D | Contrôler les accès | TODO | Pierre |
| E | Vérifier le matériel | DONE | Pierre |
| F | Vérifier les postes | TODO | Marc |

Chaque action possède un risque traité, une échéance et un historique de référence.

Les historiques sont considérés comme encore compris dans leur durée de conservation.

## TC-01 — Consultation des comptes par un administrateur

**Scénario source :** SC-01.

**Données d'entrée :** Julien authentifié.

**Étapes :**
1. Consulter la gestion des comptes.
2. Ouvrir les fiches de comptes actifs et désactivés.
3. Examiner les informations disponibles.

**Résultat attendu :**
- Julien peut identifier tous les utilisateurs du jeu d'essai.
- Les rôles et les états des comptes sont visibles.
- Les comptes désactivés restent identifiables.
- Les opérations administratives disponibles respectent la matrice RBAC.
- Aucun mot de passe ni résultat de hachage n'est affiché.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Promotion d'un contributeur vers administrateur

**Scénario source :** SC-02.

**Préparation :** Pierre est désactivé, Julien est le seul administrateur actif.

**Données d'entrée :** Thomas possède un compte contributeur actif.

**Étapes :**
1. Julien modifie le rôle de Thomas vers ADMIN.
2. Vérifier le rôle du compte.
3. Vérifier le nombre d'administrateurs actifs.
4. Vérifier les permissions actuelles de Thomas.
5. Consulter son historique de compte.

**Résultat attendu :**
- Thomas devient administrateur.
- Son compte reste actif.
- Deux administrateurs actifs existent.
- Thomas dispose des permissions administratives après vérification de son identité et de ses droits actuels.
- Un événement indique l'ancien rôle CONTRIBUTOR, le nouveau rôle ADMIN, Julien comme auteur et la date.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Refus de promotion au-delà de deux administrateurs

**Scénario source :** SC-03.

**Données d'entrée :**
- Julien et Pierre sont administrateurs actifs.
- Thomas est contributeur actif.

**Étapes :**
1. Julien tente de promouvoir Thomas vers ADMIN.
2. Vérifier le résultat et les données persistées.
3. Consulter l'historique du compte de Thomas.

**Résultat attendu :**
- L'opération est refusée.
- Thomas reste contributeur.
- Deux administrateurs actifs existent toujours.
- Aucun événement ne présente cette promotion comme réussie.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Rétrogradation d'un administrateur sortant

**Scénario source :** SC-04.

**Données d'entrée :**
- Pierre quitte le bureau mais reste bénévole.
- Pierre possède une session administrateur ouverte.
- Julien reste administrateur.
- D et E sont assignées à Pierre.

**Étapes :**
1. Julien modifie le rôle de Pierre vers CONTRIBUTOR.
2. Vérifier le rôle et l'état du compte.
3. Vérifier les permissions avec la session précédemment ouverte.
4. Consulter les actions de Pierre.
5. Consulter son historique de compte.

**Résultat attendu :**
- Pierre devient contributeur.
- Son compte reste actif.
- Ses droits administratifs prennent fin immédiatement.
- Il ne dispose que des permissions correspondant à son rôle actuel.
- Ses actions assignées restent accessibles selon les règles du domaine ACTION.
- Son historique de compte contient le changement de rôle.
- Ses événements historiques antérieurs restent conservés.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Désactivation d'un administrateur sortant

**Scénario source :** SC-05.

**Données d'entrée :**
- Pierre quitte le bureau et ne doit plus utiliser SecuTrack.
- Pierre possède une session administrateur ouverte.
- Julien reste administrateur.

**Étapes :**
1. Julien désactive le compte de Pierre.
2. Vérifier l'état du compte.
3. Vérifier l'accès de Pierre avec sa session antérieure.
4. Vérifier le nombre d'administrateurs actifs.
5. Consulter les historiques antérieurs.

**Résultat attendu :**
- Pierre est désactivé.
- Son compte n'est pas physiquement supprimé.
- Ses accès protégés sont refusés.
- Julien reste administrateur actif.
- Un événement de désactivation identifie Julien comme auteur.
- Les événements historiques antérieurs restent conservés.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Désactivation d'un bénévole sortant

**Scénario source :** SC-06.

**Données d'entrée :**
- Thomas quitte l'association.
- Thomas possède une session authentifiée.
- A et B sont actives.
- C est terminée.

**Étapes :**
1. Julien désactive le compte de Thomas.
2. Vérifier immédiatement les accès de Thomas.
3. Consulter son historique de compte.
4. Consulter C et son historique en tant qu'administrateur.

**Résultat attendu :**
- Thomas ne peut plus accéder à l'application.
- Sa session précédemment ouverte ne permet plus d'accéder aux ressources protégées.
- Son compte reste présent pour les besoins de traçabilité.
- La désactivation est enregistrée avec son auteur et sa date.
- C reste terminée et assignée à Thomas.
- Le nom de Thomas reste associé aux opérations réalisées.
- Les actions A et B ne sont pas supprimées du fait de sa désactivation.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Traitement des actions actives d'un utilisateur sortant

**Scénario source :** SC-07.

**Données d'entrée :**
- Thomas quitte l'association.
- A et B sont actives.
- C est terminée.
- Marc est contributeur actif.

**Étapes :**
1. Julien désactive Thomas.
2. Vérifier que Thomas a immédiatement perdu ses droits d'accès.
3. Julien identifie les actions actives A et B restant à réassigner.
4. Réassigner A et B à Marc.
5. Vérifier les données et historiques concernés.

**Résultat attendu :**
- La désactivation ne dépend pas de l'achèvement préalable des réassignations.
- A et B sont réassignées à Marc.
- Leurs libellés, échéances, risques traités et statuts restent inchangés.
- La trace de Thomas comme ancien assigné est conservée.
- Chaque réassignation génère un événement distinct.
- C reste terminée et assignée à Thomas.
- F reste inchangée.
- Aucune action n'est supprimée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Refus d'administration des comptes par un contributeur

**Scénario source :** SC-08.

**Données d'entrée :** Thomas authentifié en tant que contributeur.

**Étapes :** vérifier côté serveur le refus des opérations administratives suivantes.

| Opération | Compte concerné |
|---|---|
| Modification du rôle | Thomas |
| Modification du rôle | Marc |
| Désactivation | Thomas |
| Désactivation | Marc |
| Modification de l'état vers actif | Paul |

**Résultat attendu :**
- Toutes les opérations sont refusées.
- Les rôles et états des comptes restent inchangés.
- Aucun événement métier de modification réussie n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Respect de la limite lors d'opérations concurrentes

**Scénario source :** SC-09.

**Préparation :** Julien est le seul administrateur actif.

### TC-09-A — Promotions concurrentes

**Données d'entrée :**
- Demande de promotion de Thomas.
- Demande de promotion de Marc.

**Étapes :**
1. Soumettre simultanément les deux opérations autorisées dans l'environnement de test.
2. Vérifier les rôles et le nombre d'administrateurs actifs.
3. Vérifier les historiques correspondants.

**Résultat attendu :**
- Au maximum une promotion supplémentaire réussit.
- Le nombre d'administrateurs actifs ne dépasse jamais deux.
- Les événements de changement de rôle correspondent uniquement aux opérations réussies.

**Résultat obtenu :** à remplir à l'exécution.

### TC-09-B — Création et promotion concurrentes

**Données d'entrée :**
- Demande de création d'un compte ADMIN avec une adresse e-mail unique.
- Demande de promotion de Thomas vers ADMIN.

**Étapes :**
1. Soumettre simultanément les deux opérations.
2. Vérifier les comptes et leurs rôles.
3. Vérifier les événements produits.

**Résultat attendu :**
- Au maximum une attribution supplémentaire de droits administratifs réussit.
- Le nombre d'administrateurs actifs ne dépasse jamais deux.
- La règle métier reste applicable entre les opérations de création et de promotion.
- Aucun événement de réussite fictif n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Opérations sans changement effectif

**Scénario source :** cas limites.

**Données d'entrée :**
- Thomas possède déjà le rôle CONTRIBUTOR.
- Paul est déjà désactivé.

**Étapes :**
1. Julien demande d'attribuer de nouveau le rôle CONTRIBUTOR à Thomas.
2. Julien demande de désactiver de nouveau Paul.
3. Examiner les états et les historiques.

**Résultat attendu :**
- Aucun changement métier effectif n'est réalisé.
- Aucun nouvel événement de changement de rôle n'est produit pour Thomas.
- Aucun nouvel événement de désactivation effective n'est produit pour Paul.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Promotion d'un compte désactivé

**Scénario source :** cas limites.

**Préparation :** Julien est le seul administrateur actif.

**Données d'entrée :** Paul possède un compte contributeur désactivé.

**Étapes :**
1. Julien tente de promouvoir Paul vers ADMIN.
2. Vérifier l'état, le rôle et l'historique du compte.

**Résultat attendu :**
- La promotion est refusée : la réactivation attribue toujours le rôle contributeur, et une promotion relève d'une décision distincte (CR-03/Q64).
- Paul reste désactivé.
- Son rôle reste CONTRIBUTOR.
- Aucun événement de promotion réussie n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Auto-rétrogradation et auto-désactivation

**Scénario source :** cas limites.

**Données d'entrée :**
- Configuration A : Julien et Pierre sont administrateurs actifs.
- Configuration B : Julien est le seul administrateur actif.

**Étapes :** pour chacune des configurations, vérifier que les opérations ordinaires suivantes ne sont pas autorisées.

| Opération effectuée par Julien | Compte concerné |
|---|---|
| Auto-rétrogradation vers CONTRIBUTOR | Julien |
| Auto-désactivation | Julien |

**Résultat attendu :**
- Les opérations ordinaires d'auto-rétrogradation et d'auto-désactivation ne sont pas disponibles ou sont refusées.
- Le rôle et l'état du compte de Julien restent inchangés.
- Aucun événement ne présente ces opérations comme réussies.
- Dans la configuration B, aucun accès administratif n'est perdu du fait de ces demandes.

Ces résultats correspondent à la restriction provisoire de SPEC-AUTH-05.

Ils ne valident pas le futur mécanisme exceptionnel de reprise de la main.

**Résultat obtenu :** à remplir à l'exécution.

## TC-13 — Absence de suppression physique ordinaire d'un compte

**Scénario source :** contexte et cas limites.

**Données d'entrée :**
- Julien authentifié.
- Thomas possède des actions et des événements historiques.

**Étapes :**
1. Vérifier les opérations disponibles dans la gestion du compte de Thomas.
2. Vérifier l'absence d'opération administrative ordinaire de suppression physique.
3. Désactiver Thomas.
4. Vérifier la présence du compte et de ses références historiques.

**Résultat attendu :**
- La gestion ordinaire du départ repose sur la désactivation.
- Le compte n'est pas physiquement supprimé.
- Les actions et événements historiques concernés restent conservés.
- Aucune fonctionnalité de suppression physique ordinaire ne remplace la désactivation.

Ce test ne couvre pas les traitements de purge ou de suppression définitive liés à la politique de conservation des données.

**Résultat obtenu :** à remplir à l'exécution.

## TC-14 — Réactivation explicite d'un compte désactivé

**Scénario source :** SC-10.

**Préparation :**
- Paul possède un compte désactivé, anciennement ADMIN, avec l'adresse paul@example.test.
- Une action terminée lui était assignée avant son départ.
- Aucune action active ne lui est encore assignée.
- Une session ouverte par Paul avant sa désactivation est conservée pour le test.

**Étapes :**
1. Julien ouvre la fiche du compte de Paul et confirme explicitement sa réactivation.
2. Vérifier l'identifiant, l'adresse e-mail, l'état et le rôle du compte.
3. Tenter d'utiliser l'ancienne session de Paul.
4. Paul tente de se connecter avec son ancien mot de passe définitif, puis se connecte avec le nouveau mot de passe provisoire.
5. Vérifier que Paul ne peut pas accéder aux fonctionnalités métier avant le changement obligatoire du mot de passe.
6. Paul définit un nouveau mot de passe conforme.
7. Paul consulte sa liste d'actions.
8. Paul tente d'accéder directement à son ancienne action terminée par l'API.
9. Julien assigne une nouvelle action à Paul.
10. Paul consulte cette nouvelle action.
11. Julien tente de réactiver une seconde fois le même compte.
12. Thomas, contributeur, tente de réactiver un autre compte désactivé par une requête directe à l'API.

**Résultat attendu :**
- Le compte existant est réutilisé avec le même identifiant utilisateur ; aucun doublon d'adresse e-mail n'est créé.
- Le compte est actif, avec le rôle CONTRIBUTOR.
- L'ancienne session reste invalide.
- L'ancien mot de passe définitif est invalide.
- Paul doit changer son mot de passe provisoire avant d'accéder aux fonctionnalités métier.
- L'ancienne action terminée reste inaccessible à Paul après authentification complète, y compris par l'API.
- La nouvelle action assignée est accessible à Paul.
- Les administrateurs conservent l'attribution historique de l'ancienne action.
- Un événement de réactivation est enregistré.
- La seconde réactivation est refusée.
- La demande de Thomas est refusée côté serveur.

**Résultat obtenu :** à remplir à l'exécution.
