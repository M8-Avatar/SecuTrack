# Analyse d'impact — passage v1.2 → v2.2

**Date :** 6 décembre 2026
**Objet :** documenter ce qui change entre la référence v1.2 et la v2.2, et ce que ces changements touchent dans les livrables existants. Ce document ne remplace pas le cahier des charges ; il sert à relire les SPEC, CASE, UML, MCD et ADR avant l'étape 4.

## 1. Référence et périmètre

- **Référence :** v1.2 du cahier des charges, présentée au client le 18 novembre 2026 et validée sous réserve de deux points (notifications in-app visibles dès la connexion, parcours mobile contributeur).
- **Cible :** v2.2, première version officielle de la refonte.
- **Sources de vérité pour l'existant :** le dépôt `M8-Avatar/SecuTrack`, en particulier `specs/action.md`, `specs/risk.md`, `docs/matrice-rbac.md`, `docs/uml/use-cases.puml`, `tests/cases/CASE-ACTION-02.md`.

## 2. Règle de numérotation

À compter de la v2.2, **un identifiant retiré n'est jamais réattribué ni réutilisé**. Cette règle s'applique aux exigences fonctionnelles, aux exigences non fonctionnelles, aux contraintes (CT-) et aux règles métier (R-). Elle protège les SPEC, CASE et ADR qui citent un identifiant.

**Identifiant formellement retiré :**

| Identifiant | Motif du retrait | Successeur |
|---|---|---|
| REQ-008 | Rôle « consultation seule », dépriorisé par le client (CR-01/Q16). | Aucun en V1 (hors périmètre, §6 du cahier des charges). |

**Identifiant laissé vacant par choix :**

| Identifiant | Statut | Raison |
|---|---|---|
| REQ-107 | Vacant | Aucune exigence ne porte ce numéro. Le saut de REQ-106 à REQ-108 est volontaire ; il ne sera pas comblé. |

Les identifiants apparus dans les brouillons internes 2.0 et 2.1 ne figurent dans aucune de ces tables : ces brouillons n'ont jamais été diffusés ni soumis au client, leurs identifiants n'ont donc jamais été figés.

## 3. Identifiants restaurés ou écartés

**REQ-007 — restaurée et élargie.**

- Commit `408ed8e` (18 août 2026) : REQ-007 est une exigence **Should**, pour **Thomas**, sourcée **CR-01/Q07**, limitée à un **badge visuel** dans la liste des actions.
- Commit `90a87b4` (18 août 2026) : REQ-007 et REQ-008 sont retirées, sans changement de numéro de version.
- v2.2 : REQ-007 est restaurée **et élargie**. Elle devient **Must**, pour **Julien**, sourcée **CR-02/Q22 et CR-02/Q24**, et couvre le **marquage automatique** du retard ainsi que l'**affichage sur le tableau de bord administrateur**, en plus de la vue des tâches. Pour le contributeur, le retard est visible sur sa première page via **REQ-011**.

**Conséquence :** SPEC-ACTION-02, qui ne couvre aujourd'hui qu'un badge dans la liste, n'est pas cohérente sans retouche. Elle doit être enrichie de scénarios pour le marquage automatique et le tableau de bord (voir §7.1).

## 4. Exigences modifiées par rapport à v1.2

| ID | Modification | Source |
|---|---|---|
| REQ-003 | Ajout de la **majoration de criticité** associée à la présence de données personnelles/sensibles. La case à cocher ne sert plus seulement à signaler : elle pondère le calcul. | CR-01/Q10, CR-01/Q12 |
| REQ-005 | Ajout du **libellé de l'actif concerné** et de la possibilité d'**ajouter un commentaire**. Le contributeur ne modifie toujours pas le contenu de la tâche. | CR-02/Q43, CR-02/Q44 |
| REQ-105 | Passage d'une formulation générale à une **liste explicite** : nom, prénom, e-mail, date de dernière connexion. **Exclusion de l'adresse IP** et des données superflues. Source élargie à CR-02/Q42. | CR-02/Q42, CR-01/Q06 |
| R-03 | Le contributeur voit désormais le **libellé du matériel** concerné par sa tâche, sans voir le risque associé. La règle n'est plus « aucun contexte », mais « contexte limité au matériel ». | CR-02/Q43 |

Les autres exigences de la v1.2 (REQ-001, REQ-002, REQ-004, REQ-006, REQ-101 à REQ-104) sont inchangées dans leur intention.

## 5. Exigences nouvelles par rapport à v1.2

- **CU 2 :** REQ-007 (restaurée et élargie).
- **CU 3 :** REQ-011, REQ-012, REQ-018, REQ-019.
- **CU 4 :** REQ-009, REQ-010, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017.
- **Non fonctionnelles :** REQ-106, REQ-108, REQ-109, REQ-110, REQ-111.

## 6. Règles nouvelles par rapport à v1.2

R-05 à R-18. R-01 à R-04 existaient déjà en v1.2 ; R-04 est inchangée dans son intention, elle est simplement reliée à REQ-003 dans la v2.2.

## 7. Impact sur les livrables existants

### 7.1 Spécifications (`specs/`)

| SPEC | Impact | Action attendue |
|---|---|---|
| **SPEC-ACTION-01** (création, assignation, gestion) | REQ-005 (commentaire, libellé de l'actif) ; REQ-015 (réassignation avec trace de l'ancien assigné). | Ajouter les scénarios de commentaire et de libellé ; prévoir la réassignation ou la déléguer à une SPEC dédiée. |
| **SPEC-ACTION-02** (échéances) | **N'est pas cohérente sans retouche.** Le seul scénario actuel est un badge dans la liste. REQ-007 exige en plus le marquage automatique et l'affichage sur le tableau de bord administrateur ; REQ-011 exige l'affichage sur la première page du contributeur. | Ajouter des scénarios pour : marquage automatique, tableau de bord administrateur, première page contributeur. CASE-ACTION-02 devra être complété ou doublé. |
| **SPEC-ACTION-03** (historique in-situ) | REQ-018 (le contributeur peut consulter l'historique de sa propre tâche) ; REQ-015 (trace de réassignation). C'est la vraie SPEC concernée, pas SPEC-ACTION-01. | Ajouter les scénarios d'accès contributeur à son propre historique et de trace de réassignation. |
| **SPEC-RISK-02** (feu tricolore) | REQ-007 (les retards doivent apparaître sur le tableau de bord) ; REQ-106 (ne pas dépendre uniquement de la couleur). | Ajouter un scénario d'affichage des retards et vérifier que le feu tricolore possède un libellé, une icône ou un motif en plus de la couleur. |
| **SPEC-AUTH-*** (authentification et comptes) | REQ-009 (création de comptes par les administrateurs), REQ-010 (limite à deux administrateurs), REQ-013 (traces dans la fiche de compte), REQ-014 (transitions), REQ-104, REQ-105. | Ajouter ou ajuster les scénarios de gestion de compte, de trace et de minimisation. |

### 7.2 CASE (`tests/cases/`)

- **CASE-ACTION-02** teste aujourd'hui le badge de retard dans la liste. Il reste valide pour la vue liste, mais il ne couvre ni le marquage automatique, ni le tableau de bord, ni la première page contributeur. **À compléter ou à doubler.**
- Les exigences nouvelles et modifiées doivent être couvertes par un CASE. Point d'attention : **REQ-109 n'est pas testable tant que QO-02 n'est pas tranchée.** Le CASE doit être paramétré (durée non figée) et vérifier la mécanique de purge, pas la valeur.

### 7.3 Modèle de données et MCD

| Élément | État actuel | Action |
|---|---|---|
| `User.isActive` | **Existe déjà** dans le schéma Prisma. | Rien à ajouter pour le statut. |
| Date de dernière connexion | **Absente.** | Ajouter le champ (REQ-017). |
| Commentaire | **Absent.** | Ajouter : texte, auteur, date, rattaché à une action (REQ-005). |
| Libellé de l'actif | **Présent** via la relation action → actif, mais pas nécessairement exposé au contributeur. | Vérifier l'exposition dans la vue contributeur, sans exposer le risque parent (REQ-005, R-03). |
| Trace de réassignation | **Absente.** | Ajouter la donnée : ancien assigné, nouvel assigné, auteur, date (REQ-015). **L'emplacement de stockage (journal ou table dédiée) est à trancher au §7.4.** |
| Historique des rôles | **Absent.** | Ajouter la donnée : auteur, rôle avant, rôle après, date (REQ-013). **L'emplacement de stockage (journal ou table dédiée) est à trancher au §7.4.** |

### 7.4 Journal (`ActionLog`, collection `action_logs`)

Le journal est aujourd'hui **centré sur les actions**. Or :

- **REQ-013** exige des traces de **changement de rôle** et de **désactivation de compte**. Ce sont des événements de **compte**, pas d'action.
- **REQ-015** exige une trace de **réassignation**, qui est un événement d'action mais avec une sémantique nouvelle.

**Conséquence structurelle :** le journal doit évoluer. C'est ici que se tranche l'emplacement des données listées au §7.3 (historique des rôles, trace de réassignation). Deux options :

1. **Étendre `ActionLog`** avec un champ `entityType` (`action` / `account`) et une référence au compte. Les événements de compte et de réassignation vivent dans la même collection.
2. **Créer un journal de compte séparé** et garder `ActionLog` pour les actions. La trace de réassignation peut rester dans `ActionLog` (c'est un événement d'action), tandis que les changements de rôle et désactivations vont dans le journal de compte.

La première option est plus simple à requêter pour la fiche de compte ; la seconde cloisonne mieux les responsabilités. Le choix doit être documenté dans l'ADR de persistance ou une note de conception.

**Rétention :** CT-08 (sauvegarde 30 jours) et REQ-109 (conservation 3 ans ou durée maximale justifiable) sont deux politiques distinctes. La sauvegarde couvre la restauration ; la conservation couvre la purge. Ne pas les confondre dans le schéma.

### 7.5 Maquettes

- **Première page du contributeur :** notifications et tâches dès la connexion, avec échéance à une semaine, jour même et retard (REQ-011).
- **Parcours mobile contributeur :** consulter ses tâches et les marquer comme faites (REQ-012).
- **Gestion des comptes :** création, changement de rôle, désactivation, traces dans la fiche de compte (REQ-009, REQ-013, REQ-014, REQ-017).
- **Impression :** écrans principaux imprimables proprement via la fonction du navigateur (REQ-019).
- **Accessibilité visuelle :** le feu tricolore ne doit pas reposer uniquement sur la couleur (REQ-106).

### 7.6 UML (`docs/uml/`)

- **`use-cases.puml`** : le fichier existe et contient déjà le cas d'usage « Gérer les comptes (créer, désactiver) ». Il faut :
  - ajouter le changement de rôle, la réassignation, la consultation des traces de compte et la reprise de la main (REQ-009, REQ-014, REQ-015, REQ-016) ;
  - relier le contributeur à « Consulter l'historique d'une action » (REQ-018).
- **`domain.puml`** : ajouter les entités ou champs liés aux comptes (date de dernière connexion), aux commentaires et à la réassignation.
- **Diagrammes de séquence :** au moins un pour la reprise de la main (REQ-016) et un pour la réassignation (REQ-015).

### 7.7 Matrice RBAC (`docs/matrice-rbac.md`)

La matrice actuelle indique **« Consulter l'historique d'une action : Administrateur ✓ / Contributeur ✗ »** (REQ-006, R-03). REQ-018 change cela : le contributeur peut voir l'historique de **sa propre tâche**.

À mettre à jour :

- **Le tableau :**
  - Autoriser le contributeur à consulter l'historique de **ses** actions (△, restreint à ses données).
  - Ajouter les lignes pour la gestion des comptes : création (Admin ✓, Contributeur ✗), changement de rôle (Admin ✓), désactivation (Admin ✓), consultation des traces de compte (Admin ✓, Contributeur ✗).
  - Ajouter la limite de deux administrateurs (déjà mentionnée en règle transversale, mais à relier à REQ-010).
- **Le texte de justification (ligne 35 et suivantes) :** la mention « le contributeur n'y a pas accès en V1 » doit être corrigée pour refléter REQ-018 : le contributeur accède à l'historique de ses propres actions, mais pas à celui des autres ni aux risques. Le même texte doit expliquer la nouvelle gestion des comptes et la trace de réassignation.

### 7.8 ADR

- **ADR à produire pour REQ-016** : mécanisme de reprise de la main en cas de double départ des administrateurs, sans compte administrateur permanent supplémentaire et sans accès ouvert en temps normal.
- **Pas d'ADR sur la durée de conservation.** La durée est une réponse réglementaire due au client (engagement CR-02/Q29 et CR-02/Q51). Une fois QO-02 tranchée, elle revient dans le cahier des charges, pas dans un ADR. Le mécanisme de purge peut être décrit dans la conception technique.

## 8. Points laissés ouverts et impact

| # | Question | Impact sur la conception |
|---|---|---|
| QO-01 | Reprise de la main en cas de double départ des administrateurs. | ADR à produire (REQ-016). |
| QO-02 | Durée maximale justifiable de conservation des noms dans l'historique. | CASE de REQ-109 paramétré en attendant ; durée à réintégrer dans le cahier des charges. |
| QO-03 | Obligation d'accessibilité applicable à l'association. | REQ-106 à ajuster si le niveau attendu est plus élevé que la lisibilité et le non-blocage. |
| QO-04 | Confirmation des priorités déduites. | Peut faire passer une exigence de Must (déduit) à Must, ou de Should (déduit) à Should. Pas d'impact sur la numérotation. |
| QO-05 | Emplacement des traces de compte. | REQ-013 propose la fiche de compte ; si le client préfère un autre emplacement, REQ-013 est précisée sans être renumérotée. |
| QO-06 | Vote du budget par le bureau. | Aucun impact sur la conception ; condition de mise en service. |

## 9. Conséquence sur la traçabilité automatique

Après commit de la v2.2, le script signalera les exigences **REQ-009 à REQ-019** comme « non couvertes par une spécification ». C'est attendu : ces exigences relèvent de l'étape 4 (SPEC et CASE).

**SPEC-ACTION-02 doit être enrichie avant de pouvoir couvrir REQ-007 dans son sens v2.2.** REQ-007 n'est pas « cohérente sans retouche » : elle a changé de priorité, de persona, de source et de périmètre.
