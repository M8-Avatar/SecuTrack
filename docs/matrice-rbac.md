# Matrice de contrôle d'accès (RBAC) — SecuTrack

**Version :** 2.2

**Sources :** CR-01/Q05, CR-01/Q13, CR-01/Q14, CR-01/Q16, CR-02/Q25, CR-02/Q26, CR-02/Q27, CR-02/Q28, CR-02/Q30, CR-02/Q31, CR-02/Q33, CR-02/Q38, CR-02/Q42, CR-02/Q43, CR-02/Q44, CR-02/Q54, CR-02/Q55, CR-02/Q56

**Règles métier :** R-01, R-02, R-03, R-08, R-09, R-10, R-11, R-12, R-14, R-17

**Rôles V1 :** Administrateur, Contributeur.

Le rôle « consultation seule » est hors périmètre V1 (CR-01/Q16).

## Convention

- ✓ = autorisé, sous réserve d'une authentification valide et des règles métier applicables.
- ✗ = interdit ; le serveur refuse l'opération et ne transmet aucune donnée non autorisée.
- △ = autorisé sous conditions, précisées dans la colonne Restrictions.

Les permissions du tableau supposent un compte actif ayant terminé son parcours d'initialisation du mot de passe.

Les permissions sont déterminées à partir de l'identité authentifiée, du rôle actuel, de l'état actuel du compte et, lorsque nécessaire, de l'assignation actuelle de la ressource.

La désactivation d'un compte entraîne la perte de tous ses droits d'accès, indépendamment du rôle précédemment détenu.

## Matrice

### Domaine AUTH — Authentification et gestion des comptes

| Ressource / Action | Administrateur | Contributeur | Restrictions | Règle / Spec |
|---|---|---|---|---|
| Se connecter avec un compte actif | ✓ | ✓ | Informations de connexion valides et politique de sécurité respectée | SPEC-AUTH-02, SPEC-AUTH-03 |
| Se déconnecter | ✓ | ✓ | Session personnelle | SPEC-AUTH-03 |
| Effectuer un changement obligatoire de mot de passe | ✓ | ✓ | Compte personnel | SPEC-AUTH-04 |
| Consulter la liste des comptes | ✓ | ✗ | Comptes actifs et désactivés | SPEC-AUTH-05 |
| Consulter la fiche administrative d'un compte | ✓ | ✗ | Données nécessaires à l'administration | SPEC-AUTH-05 |
| Créer un compte contributeur | ✓ | ✗ | Adresse e-mail unique et données obligatoires valides | R-01, SPEC-AUTH-01 |
| Créer un compte administrateur | △ | ✗ | Maximum deux administrateurs actifs | R-02, SPEC-AUTH-01 |
| Promouvoir un contributeur actif vers ADMIN | △ | ✗ | Maximum deux administrateurs actifs | R-02, SPEC-AUTH-05 |
| Rétrograder un autre administrateur vers CONTRIBUTOR | △ | ✗ | Décision administrative au cas par cas | R-09, R-11, SPEC-AUTH-05 |
| Désactiver un autre compte actif | ✓ | ✗ | Conservation des traces historiques | R-08, R-09, R-10, SPEC-AUTH-05 |
| Se rétrograder soi-même | ✗ | ✗ | Restriction provisoire en attente de la décision sur la reprise de la main | SPEC-AUTH-05 |
| Se désactiver soi-même | ✗ | ✗ | Restriction provisoire en attente de la décision sur la reprise de la main | SPEC-AUTH-05 |
| Promouvoir un compte désactivé | ✗ | ✗ | Restriction provisoire | SPEC-AUTH-05 |
| Réactiver un compte désactivé | ✗ | ✗ | Aucune fonctionnalité ordinaire spécifiée à ce stade | SPEC-AUTH-05 |
| Supprimer physiquement un compte dans la gestion ordinaire | ✗ | ✗ | Désactivation privilégiée ; purge réglementaire distincte | SPEC-AUTH-05 |
| Réinitialiser administrativement le mot de passe d'un compte actif | ✓ | ✗ | Application du parcours provisoire et révocation des sessions antérieures | SPEC-AUTH-04 |
| Réinitialiser le mot de passe d'un compte désactivé | ✗ | ✗ | Aucune récupération d'accès sans traitement distinct du compte | SPEC-AUTH-04 |
| Consulter la date de dernière connexion des utilisateurs | ✓ | ✗ | Consultation administrative | SPEC-AUTH-07 |
| Consulter l'historique administratif d'un compte | ✓ | ✗ | Y compris les comptes désactivés | SPEC-AUTH-06 |
| Modifier individuellement un événement de compte | ✗ | ✗ | Journal métier en lecture seule | SPEC-AUTH-06 |
| Supprimer individuellement un événement de compte | ✗ | ✗ | Journal métier en lecture seule ; purge réglementaire distincte | SPEC-AUTH-06 |
| Consulter un mot de passe enregistré ou son résultat de hachage | ✗ | ✗ | Informations non exposées par les fonctionnalités de l'application | SPEC-AUTH-02 |

### Domaine ASSET — Cartographie des actifs

| Ressource / Action | Administrateur | Contributeur | Restrictions | Règle / Spec |
|---|---|---|---|---|
| Cartographier un actif (créer, modifier) | ✓ | ✗ | Fonctionnalité administrative | REQ-102, R-03 |
| Marquer un actif sensible | ✓ | ✗ | Fonctionnalité administrative | REQ-003 |
| Consulter la liste globale des actifs | ✓ | ✗ | Fonctionnalité administrative | REQ-102, R-03 |

### Domaine RISK — Évaluation des risques

| Ressource / Action | Administrateur | Contributeur | Restrictions | Règle / Spec |
|---|---|---|---|---|
| Évaluer un risque | ✓ | ✗ | Fonctionnalité administrative | REQ-002 |
| Consulter la liste globale des risques | ✓ | ✗ | Fonctionnalité administrative | REQ-102, R-03 |
| Consulter le détail d'un risque | ✓ | ✗ | Fonctionnalité administrative | REQ-102, R-03 |
| Consulter le tableau de bord global | ✓ | ✗ | Fonctionnalité administrative | SPEC-RISK-02, R-03 |

### Domaine ACTION — Actions correctives et historique

| Ressource / Action | Administrateur | Contributeur | Restrictions | Règle / Spec |
|---|---|---|---|---|
| Créer et assigner une action corrective | ✓ | ✗ | Assigné actif | SPEC-ACTION-01 |
| Modifier le contenu d'une action | ✓ | ✗ | Fonctionnalité administrative | REQ-005, SPEC-ACTION-01 |
| Réassigner une action active | ✓ | ✗ | Nouvel assigné actif | REQ-015, SPEC-ACTION-01 |
| Consulter toutes les actions | ✓ | ✗ | Vue administrative | R-03 |
| Consulter ses actions assignées | ✓ | △ | Assignation actuelle pour le contributeur | REQ-005, SPEC-ACTION-01 |
| Consulter le libellé de l'actif associé à une action | ✓ | △ | Assignation actuelle pour le contributeur | REQ-005, CR-02/Q43 |
| Consulter les informations du risque traité par une action | ✓ | ✗ | Fonctionnalité administrative | R-03, CR-02/Q43 |
| Passer une action de TODO à DONE | ✓ | △ | Assignation actuelle pour le contributeur | SPEC-ACTION-01 |
| Passer une action de IN_PROGRESS à DONE | ✓ | △ | Assignation actuelle pour le contributeur | SPEC-ACTION-01 |
| Effectuer les autres transitions de statut | ✓ | ✗ | Règle provisoire relative aux transitions contributeur | SPEC-ACTION-01 |
| Ajouter un commentaire | ✓ | △ | Assignation actuelle pour le contributeur | REQ-005, SPEC-ACTION-01 |
| Consulter l'historique d'une action | ✓ | △ | Assignation actuelle et données autorisées | REQ-006, REQ-018, SPEC-ACTION-03 |
| Consulter les commentaires d'autres utilisateurs dans l'historique | ✓ | ✗ | Restriction provisoire en attente de QO-ACTION-03-01 | SPEC-ACTION-03 |
| Modifier individuellement un événement d'historique | ✗ | ✗ | Journal métier en lecture seule | SPEC-ACTION-03 |
| Supprimer individuellement un événement d'historique | ✗ | ✗ | Journal métier en lecture seule ; purge réglementaire distincte | SPEC-ACTION-03 |

## Restrictions applicables aux comptes désactivés

| Ressource / Action | Utilisateur désactivé | Règle |
|---|---|---|
| Se connecter | ✗ | R-12, SPEC-AUTH-03 |
| Utiliser une session ouverte avant la désactivation | ✗ | R-09, R-12, SPEC-AUTH-03 |
| Consulter une action précédemment assignée | ✗ | R-12, SPEC-AUTH-03 |
| Consulter un historique d'action, y compris celui de ses anciennes actions | ✗ | R-12, CR-02/Q33, SPEC-ACTION-03 |
| Consulter un historique administratif de compte | ✗ | SPEC-AUTH-06 |
| Effectuer une opération métier protégée | ✗ | SPEC-AUTH-03 |

Ces restrictions s'appliquent indépendamment du rôle détenu avant la désactivation.

## Restrictions avant changement obligatoire du mot de passe

| Ressource / Action | Utilisateur soumis au changement obligatoire | Règle |
|---|---|---|
| Effectuer le changement obligatoire du mot de passe | ✓ | SPEC-AUTH-04 |
| Se déconnecter | ✓ | SPEC-AUTH-03 |
| Consulter les ressources métier protégées | ✗ | SPEC-AUTH-04 |
| Effectuer une modification métier | ✗ | SPEC-AUTH-04 |
| Administrer les comptes | ✗ | SPEC-AUTH-04 |

Les droits métier ordinaires ne deviennent utilisables qu'après réalisation complète du parcours d'initialisation ou de récupération de l'accès.

## Règles transversales

### Égalité des permissions administratives

Les administrateurs actifs disposent des mêmes permissions.

Aucun rôle de super-administrateur distinct n'est introduit dans la V1.

Les restrictions relatives aux opérations réalisées sur son propre compte s'appliquent de la même manière à tous les administrateurs.

**Références :** CR-01/Q14, SPEC-AUTH-01, SPEC-AUTH-05.

### Limite de deux administrateurs

Le nombre d'administrateurs actifs disposant d'un accès total est limité à deux.

Cette limite s'applique à la création des comptes administrateurs et aux promotions de comptes existants.

Elle doit également être respectée lorsque plusieurs opérations sont traitées simultanément.

Les comptes administrateurs désactivés ne disposent plus de droits d'accès et ne sont pas comptabilisés parmi les administrateurs actifs.

**Références :** R-02, REQ-010, SPEC-AUTH-01, SPEC-AUTH-05, CASE-AUTH-03, CASE-AUTH-05.

### Absence d'inscription publique

Les comptes sont créés uniquement par un administrateur.

Aucun mécanisme public d'inscription n'est accessible.

L'autorisation est contrôlée côté serveur, indépendamment des routes et fonctionnalités visibles dans l'interface.

**Références :** R-01, REQ-009, REQ-103, SPEC-AUTH-01, CASE-AUTH-03.

### Étanchéité serveur

Chaque opération protégée est autorisée côté serveur (API), à partir de l'identité authentifiée, du rôle actuel, de l'état du compte et, lorsque nécessaire, de l'assignation actuelle de l'action.

L'identité de l'utilisateur ne doit pas être déterminée à partir d'une valeur librement transmise par le client.

L'état actif du compte est vérifié à chaque requête protégée.

Les permissions correspondent au rôle actuel, et non uniquement au rôle détenu lors de la connexion.

Pour un contributeur, l'accès aux actions est restreint à celles dont il est actuellement l'assigné.

Les restrictions concernent aussi bien la consultation que les opérations de modification du statut et d'ajout de commentaire.

La restriction ne repose jamais uniquement sur le masquage d'un écran, d'un bouton ou d'un élément de navigation.

Lorsque le serveur ne peut pas vérifier les droits actuels, l'opération protégée est refusée.

**Références :** R-03, REQ-102, SPEC-AUTH-03, CASE-AUTH-02, SPEC-ACTION-01.

### Sécurité de l'authentification

La définition des mots de passe et les opérations d'authentification respectent SPEC-AUTH-02.

Les tentatives d'authentification sont soumises aux restrictions définies par la politique de sécurité.

Un utilisateur soumis à un changement obligatoire de mot de passe ne peut pas utiliser ses permissions métier avant d'avoir réalisé ce changement.

Les mots de passe et leurs résultats de hachage ne sont pas exposés dans les données retournées aux utilisateurs.

Les paramètres techniques de sécurité seront définis dans ADR-005.

**Références :** SPEC-AUTH-02, SPEC-AUTH-03, SPEC-AUTH-04, CASE-AUTH-01, CASE-AUTH-04.

### Confidentialité du risque traité

L'administrateur peut consulter le risque traité et l'actif auquel ce risque est rattaché.

Le contributeur peut uniquement consulter le libellé de l'actif associé à sa propre tâche.

L'identifiant, le libellé, la description et l'évaluation du risque traité ne doivent pas être transmis au contributeur, notamment dans :

- la liste de ses actions ;
- le détail de ses actions ;
- les événements d'historique ;
- les réponses de l'API.

**Références :** R-03, REQ-005, REQ-102, CR-02/Q43, CR-02/Q56.

### Transitions de statut du contributeur

Le contributeur actif peut provisoirement effectuer uniquement les transitions TODO vers DONE et IN_PROGRESS vers DONE sur ses propres actions.

Les autres transitions sont réservées aux administrateurs.

Cette restriction est déduite du parcours simplifié décrit dans CR-01/Q05, CR-02/Q38 et CR-02/Q44.

Elle reste à confirmer dans QO-ACTION-01-01.

**Référence :** SPEC-ACTION-01.

### Consultation restreinte de l'historique des actions

Les administrateurs peuvent consulter l'historique des actions.

Un contributeur actif peut uniquement consulter les événements autorisés de l'historique des actions qui lui sont actuellement assignées.

Les événements métier autorisés antérieurs à son assignation restent consultables, à condition de ne pas exposer d'information relative aux risques ou aux points faibles du club.

Les documents bruts du journal ne sont pas transmis directement au contributeur. Le serveur construit une représentation limitée aux informations autorisées.

Dans l'attente de la réponse à QO-ACTION-03-01, seuls les commentaires rédigés par le contributeur lui-même lui sont accessibles. Les autres commentaires restent réservés aux administrateurs.

Le contrôle est effectué côté serveur à chaque demande.

**Références :** R-03, REQ-006, REQ-018, CR-02/Q43, CR-02/Q56, SPEC-ACTION-03.

### Consultation des historiques administratifs de compte

Les administrateurs peuvent consulter les événements administratifs des comptes utilisateurs, y compris ceux des comptes désactivés.

Un contributeur ne dispose d'aucun accès à ces historiques administratifs, même lorsqu'il est lui-même le compte concerné.

Les permissions relatives aux historiques d'action et aux historiques de compte sont distinctes.

Le support physique de stockage des événements de compte ne doit pas modifier ces règles d'autorisation.

**Références :** R-08, R-12, REQ-013, SPEC-AUTH-06, CASE-AUTH-06.

### Perte des droits après réassignation

Lorsqu'une action est réassignée à un autre utilisateur, l'ancien assigné ne peut plus consulter son détail ni son historique.

Cette restriction s'applique immédiatement, y compris si l'ancien assigné possède une session ouverte avant la réassignation.

Les événements antérieurs restent conservés dans l'historique de l'action.

**Références :** R-03, R-14, REQ-015, CR-02/Q55, SPEC-ACTION-01, SPEC-ACTION-03.

### Perte des droits après changement de rôle

Lorsqu'un administrateur devient contributeur, ses permissions administratives prennent fin immédiatement.

Une session ouverte avant la rétrogradation ne permet pas de conserver les anciennes permissions administratives.

Si le compte reste actif, l'utilisateur ne peut accéder qu'aux ressources autorisées par son nouveau rôle.

Les événements correspondant à ses anciennes responsabilités restent conservés.

**Références :** R-09, R-11, REQ-014, SPEC-AUTH-03, SPEC-AUTH-05, CASE-AUTH-02, CASE-AUTH-05.

### Perte des droits après désactivation

Un utilisateur désactivé ne peut plus accéder à l'application, à ses anciennes actions ni à aucun historique.

Une session ouverte avant la désactivation ne doit pas permettre de conserver des droits d'accès.

L'état actif est contrôlé à chaque nouvelle requête protégée.

Les historiques existants restent consultables par les administrateurs, conformément aux règles de conservation applicables.

**Références :** R-09, R-10, R-12, REQ-014, CR-02/Q33, SPEC-AUTH-03, SPEC-AUTH-05, SPEC-AUTH-06.

### Réinitialisation du mot de passe

La réinitialisation administrative du mot de passe est réservée aux administrateurs.

Elle ne constitue pas une réactivation du compte et ne modifie pas son rôle.

Les sessions antérieures du compte concerné ne permettent plus d'accéder aux fonctionnalités protégées.

L'utilisateur doit terminer son changement obligatoire de mot de passe avant de retrouver ses permissions métier.

**Références :** SPEC-AUTH-04, CASE-AUTH-04.

### Traçabilité des actions

Les opérations métier effectives de création, de changement de statut, d'ajout de commentaire, de modification d'échéance et de réassignation génèrent un événement d'historique attribué à leur auteur et horodaté.

Le passage en retard constitue une information calculée et ne génère pas d'événement persisté dédié.

Les utilisateurs ne peuvent pas modifier ou supprimer individuellement les événements du journal.

La purge réglementaire du journal relève d'un traitement distinct des opérations métier ordinaires.

**Référence :** SPEC-ACTION-03.

### Traçabilité des opérations de compte

Les opérations effectives de création de compte, de changement de rôle et de désactivation génèrent des événements administratifs.

Chaque événement identifie le compte concerné, l'auteur, la nature de l'opération et son horodatage.

Les anciennes et nouvelles valeurs nécessaires à la compréhension de l'événement sont conservées.

Les événements administratifs ne contiennent aucun mot de passe, résultat de hachage ni secret de session.

Aucun événement ne doit présenter comme réussie une opération métier refusée ou non aboutie.

Les événements ne sont ni modifiables ni supprimables individuellement par une fonctionnalité métier ordinaire.

**Références :** R-08, REQ-009, REQ-013, REQ-014, SPEC-AUTH-06.

### Continuité administrative

Les opérations ordinaires d'auto-rétrogradation et d'auto-désactivation ne sont pas autorisées à ce stade.

Cette restriction provisoire ne constitue pas une interdiction métier définitive validée par le client.

Les conditions de reprise de la main et le traitement du dernier administrateur actif seront définis dans une décision d'architecture distincte.

Aucun rôle administrateur permanent supplémentaire n'est introduit dans la matrice.

**Références :** CR-02/Q26, CR-02/Q50, CR-02/Q53, SPEC-AUTH-05.

## Correspondance des spécifications et des cas de test AUTH

| Spécification | Cas de test |
|---|---|
| SPEC-AUTH-01 | CASE-AUTH-03 |
| SPEC-AUTH-02 | CASE-AUTH-01 |
| SPEC-AUTH-03 | CASE-AUTH-02 |
| SPEC-AUTH-04 | CASE-AUTH-04 |
| SPEC-AUTH-05 | CASE-AUTH-05 |
| SPEC-AUTH-06 | CASE-AUTH-06 |
| SPEC-AUTH-07 | CASE-AUTH-07 |
