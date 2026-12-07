# Matrice de contrôle d'accès (RBAC) — SecuTrack

**Sources :** CR-01/Q05, CR-01/Q13, CR-01/Q14, CR-01/Q16, CR-02/Q25, CR-02/Q33, CR-02/Q38, CR-02/Q43, CR-02/Q44, CR-02/Q55, CR-02/Q56, R-01, R-02, R-03, R-12, R-14

**Références :** REQ-005, REQ-006, REQ-015, REQ-018, REQ-102, REQ-103, SPEC-AUTH-01, SPEC-AUTH-03, SPEC-ACTION-01, SPEC-ACTION-03

**Rôles V1 :** Administrateur, Contributeur.

Le rôle « consultation seule » est hors périmètre V1 (CR-01/Q16).

## Convention

- ✓ = autorisé.
- ✗ = interdit ; le serveur refuse l'opération et ne transmet aucune donnée non autorisée.
- △ = autorisé sous conditions, uniquement dans le périmètre des actions actuellement assignées à l'utilisateur.

Les permissions du tableau supposent un compte actif.

La désactivation d'un compte entraîne la perte de tous ses droits d'accès, indépendamment du rôle précédemment détenu.

## Matrice

| Ressource / Action | Administrateur | Contributeur | Règle / Spec |
|---|---|---|---|
| Se connecter avec un compte actif | ✓ | ✓ | Domaine AUTH |
| Créer un compte utilisateur | ✓ | ✗ | R-01, R-02 |
| Désactiver un compte utilisateur | ✓ | ✗ | R-01 |
| Modifier le rôle d'un utilisateur | ✓ | ✗ | R-01, R-02 |
| Cartographier un actif (créer, modifier) | ✓ | ✗ | REQ-102, R-03 |
| Marquer un actif sensible | ✓ | ✗ | REQ-003 |
| Consulter la liste globale des actifs | ✓ | ✗ | REQ-102, R-03 |
| Évaluer un risque | ✓ | ✗ | REQ-002 |
| Consulter la liste globale des risques | ✓ | ✗ | REQ-102, R-03 |
| Consulter le détail d'un risque | ✓ | ✗ | REQ-102, R-03 |
| Consulter le tableau de bord global | ✓ | ✗ | SPEC-RISK-02, R-03 |
| Créer et assigner une action corrective | ✓ | ✗ | SPEC-ACTION-01 |
| Modifier le contenu d'une action | ✓ | ✗ | REQ-005, SPEC-ACTION-01 |
| Réassigner une action active | ✓ | ✗ | REQ-015, SPEC-ACTION-01 |
| Consulter toutes les actions | ✓ | ✗ | R-03 |
| Consulter ses actions assignées | ✓ | △ | REQ-005, SPEC-ACTION-01 |
| Consulter le libellé de l'actif associé à une action | ✓ | △ | REQ-005, CR-02/Q43 |
| Consulter les informations du risque traité par une action | ✓ | ✗ | R-03, CR-02/Q43 |
| Passer une action de TODO à DONE | ✓ | △ | SPEC-ACTION-01 |
| Passer une action de IN_PROGRESS à DONE | ✓ | △ | SPEC-ACTION-01 |
| Effectuer les autres transitions de statut | ✓ | ✗ | SPEC-ACTION-01, règle provisoire |
| Ajouter un commentaire | ✓ | △ | REQ-005, SPEC-ACTION-01 |
| Consulter l'historique d'une action | ✓ | △ | REQ-006, REQ-018, SPEC-ACTION-03 |
| Modifier individuellement un événement d'historique | ✗ | ✗ | SPEC-ACTION-03 |
| Supprimer individuellement un événement d'historique | ✗ | ✗ | SPEC-ACTION-03 |

## Restrictions applicables aux comptes désactivés

| Ressource / Action | Utilisateur désactivé | Règle |
|---|---|---|
| Se connecter | ✗ | R-12 |
| Utiliser une session ouverte avant la désactivation | ✗ | R-12 |
| Consulter une action précédemment assignée | ✗ | R-12 |
| Consulter un historique, y compris celui de ses anciennes actions | ✗ | R-12, CR-02/Q33 |

Ces restrictions s'appliquent indépendamment du rôle détenu avant la désactivation.

## Règles transversales

### Limite de deux administrateurs

Le nombre d'administrateurs actifs disposant d'un accès total est limité à deux.

La création d'un troisième administrateur actif est refusée par une validation métier côté serveur.

**Références :** R-02, SPEC-AUTH-01, CASE-AUTH-03.

### Absence d'inscription publique

Les comptes sont créés uniquement par un administrateur.

Aucun mécanisme public d'inscription n'est accessible.

**Références :** R-01, REQ-103, SPEC-AUTH-01.

### Étanchéité serveur

Chaque opération est autorisée côté serveur (API), à partir de l'identité authentifiée, du rôle actuel, de l'état du compte et, lorsque nécessaire, de l'assignation actuelle de l'action.

Pour un contributeur, l'accès aux actions est restreint à celles dont il est actuellement l'assigné.

Les restrictions concernent aussi bien la consultation que les opérations de modification du statut et d'ajout de commentaire.

L'identité de l'utilisateur ne doit pas être déterminée à partir d'une valeur librement transmise par le client.

La restriction ne repose jamais uniquement sur le masquage d'un écran, d'un bouton ou d'un élément de navigation.

**Références :** R-03, REQ-102, SPEC-AUTH-03, SPEC-ACTION-01.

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

### Consultation restreinte de l'historique

Les administrateurs peuvent consulter l'historique des actions.

Un contributeur actif peut uniquement consulter les événements autorisés de l'historique des actions qui lui sont actuellement assignées.

Les événements métier autorisés antérieurs à son assignation restent consultables, à condition de ne pas exposer d'information relative aux risques ou aux points faibles du club.

Les documents bruts du journal ne sont pas transmis directement au contributeur. Le serveur construit une représentation limitée aux informations autorisées.

Dans l'attente de la réponse à QO-ACTION-03-01, seuls les commentaires rédigés par le contributeur lui-même lui sont accessibles. Les autres commentaires restent réservés aux administrateurs.

Le contrôle est effectué côté serveur à chaque demande.

**Références :** R-03, REQ-006, REQ-018, CR-02/Q43, CR-02/Q56, SPEC-ACTION-03.

### Perte des droits après réassignation

Lorsqu'une action est réassignée à un autre utilisateur, l'ancien assigné ne peut plus consulter son détail ni son historique.

Cette restriction s'applique immédiatement, y compris si l'ancien assigné possède une session ouverte avant la réassignation.

Les événements antérieurs restent conservés dans l'historique de l'action.

**Références :** R-03, R-14, REQ-015, CR-02/Q55, SPEC-ACTION-01, SPEC-ACTION-03.

### Perte des droits après désactivation

Un contributeur désactivé ne peut plus accéder à l'application, à ses anciennes actions ni à aucun historique.

Une session ouverte avant la désactivation ne doit pas permettre de conserver des droits d'accès.

Les historiques existants restent consultables par les administrateurs, conformément aux règles de conservation applicables.

**Références :** R-12, CR-02/Q33.

### Traçabilité

Les opérations métier effectives de création, de changement de statut, d'ajout de commentaire, de modification d'échéance et de réassignation génèrent un événement d'historique attribué à leur auteur et horodaté.

Le passage en retard constitue une information calculée et ne génère pas d'événement persisté dédié.

Les utilisateurs ne peuvent pas modifier ou supprimer individuellement les événements du journal.

La purge réglementaire du journal relève d'un traitement distinct des opérations métier ordinaires.

**Référence :** SPEC-ACTION-03.
