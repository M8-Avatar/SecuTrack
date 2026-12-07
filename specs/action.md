# Spécifications Fonctionnelles — Domaine ACTION (Tâches et Traçabilité)

**Domaine :** Assignation, suivi des actions correctives et historique d'audit

**Exigences couvertes :** REQ-004, REQ-005, REQ-006, REQ-007, REQ-011, REQ-015, REQ-018, REQ-102

## SPEC-ACTION-01 — Création, assignation et gestion des actions

**Version :** 2.2

**Exigences couvertes :**
- REQ-004
- REQ-005
- REQ-015
- REQ-102

**Règles métier :** R-03, R-05, R-14
**Contraintes :** CT-02
**Sources :** CR-01/Q05, CR-01/Q07, CR-01/Q12, CR-02/Q18, CR-02/Q20, CR-02/Q38, CR-02/Q39, CR-02/Q43, CR-02/Q44, CR-02/Q55

### Contexte

Cette spécification décrit le cycle de vie d'une action corrective : création par un administrateur, assignation à un utilisateur, suivi du statut, ajout de commentaire et réassignation des actions actives en cas de départ d'un bénévole.

Elle couvre deux vues : la vue administrateur, permettant la gestion complète des actions, et la vue contributeur, limitée aux tâches actuellement assignées à l'utilisateur connecté.

Une action corrective est obligatoirement rattachée à un risque traité, lui-même rattaché à un actif. Cette relation est définie dans le modèle de données par Action.riskId et Risk.assetId.

L'administrateur peut consulter le risque traité et l'actif associé.

Le contributeur ne voit que le libellé de l'actif concerné. Ni le libellé du risque, ni son identifiant, ni sa description, ni son évaluation ne lui sont transmis, y compris dans le détail de l'action et son historique.

Le contributeur peut marquer ses actions comme terminées et ajouter des commentaires. Il ne peut pas modifier leur contenu.

Les restrictions sont appliquées côté serveur (API), indépendamment des contrôles et des éléments affichés dans l'interface.

### Définitions

- **Action corrective :** tâche assignée à un utilisateur, rattachée à un risque traité, possédant un libellé, une échéance et un statut.
- **Risque traité :** risque auquel l'action est rattachée. L'actif concerné est obtenu à partir de ce risque.
- **Assigné :** utilisateur responsable de l'action.
- **Échéance :** date à laquelle l'action doit être terminée.
- **Contenu de la tâche :** libellé, risque traité, échéance et assigné. L'actif concerné découle du risque traité.
- **Réassignation :** changement d'assigné décidé par un administrateur, avec conservation de la trace de l'ancien assigné.
- **Action active :** action au statut TODO ou IN_PROGRESS.
- **Cocher :** opération consistant à passer une action au statut DONE.

Le libellé, le risque traité, l'échéance et l'assigné sont obligatoires.

### Statuts et transitions

Les statuts correspondent à l'énumération ActionStatus du modèle de données.

| Valeur | Libellé | Signification |
|---|---|---|
| TODO | À faire | Action créée et non terminée. |
| IN_PROGRESS | En cours | Action dont le traitement est engagé. |
| DONE | Terminée | Action dont le traitement est terminé. |

Les transitions autorisées sont les suivantes :

| Transition | Administrateur | Contributeur |
|---|---|---|
| TODO vers IN_PROGRESS | Autorisée | Refusée |
| TODO vers DONE | Autorisée | Autorisée sur ses propres actions |
| IN_PROGRESS vers TODO | Autorisée | Refusée |
| IN_PROGRESS vers DONE | Autorisée | Autorisée sur ses propres actions |
| DONE vers TODO | Autorisée | Refusée provisoirement |
| DONE vers IN_PROGRESS | Autorisée | Refusée provisoirement |

Toute modification effective du statut génère un événement dans l'historique de l'action.

**Justification des transitions :**

- Les trois statuts correspondent au modèle de données existant.
- Le contributeur dispose d'un parcours volontairement simplifié : consulter ses tâches et les marquer comme faites (CR-01/Q05, CR-02/Q38, CR-02/Q39, CR-02/Q44).
- Les transitions intermédiaires et la réouverture des actions sont réservées provisoirement aux administrateurs.
- Les transitions administrateur constituent une décision de conception déduite du besoin de gestion complète des actions.

Ces décisions ne constituent pas une validation explicite du workflow par le client. Les possibilités offertes au contributeur restent à confirmer dans QO-ACTION-01-01.

### Scénarios

#### SC-01 — Création d'une action par un administrateur

**Given** un administrateur connecté
**When** il crée une action en renseignant son libellé, le risque traité, l'échéance et un assigné actif
**Then** l'action est créée avec le statut initial TODO
**And** elle est visible dans la liste des actions de l'administrateur, avec le risque traité et son actif
**And** elle est accessible dans la liste des actions de l'assigné
**And** si l'assigné est un contributeur, seul le libellé de l'actif concerné lui est transmis, sans information relative au risque traité
**And** si son échéance correspond à l'une des périodes définies dans SPEC-ACTION-02, elle apparaît dans la section correspondante de la première page du contributeur
**And** l'historique enregistre la création et l'assignation initiale avec l'auteur et la date.

**Source :** CR-01/Q12, CR-02/Q18, CR-02/Q43.

#### SC-02 — Affichage restreint pour le contributeur

**Given** un contributeur actif assigné à une ou plusieurs actions
**When** il consulte sa liste d'actions ou le détail d'une tâche
**Then** il ne voit que les actions qui lui sont actuellement assignées
**And** chaque action affiche le libellé de l'actif concerné
**And** aucune information relative au risque traité ne lui est transmise
**And** la liste globale des risques et des actifs n'est pas accessible
**And** il peut marquer ses actions actives comme terminées et ajouter des commentaires
**And** il ne peut pas modifier le contenu de ses tâches.

**Source :** CR-01/Q05, CR-01/Q07, CR-02/Q43, CR-02/Q44, R-03, CT-02.

#### SC-03 — Le contributeur coche une action

**Given** une action assignée à un contributeur actif, au statut TODO ou IN_PROGRESS
**When** le contributeur coche cette action
**Then** son statut passe à DONE
**And** elle n'apparaît plus dans les sections réservées aux actions actives définies dans SPEC-ACTION-02
**And** elle reste identifiable comme terminée dans la liste de ses actions
**And** l'historique enregistre l'ancien statut, le nouveau statut, l'auteur et la date.

**Source :** CR-01/Q05, CR-02/Q38, CR-02/Q44.

#### SC-04 — Modification du statut par un administrateur

**Given** une action existante
**When** un administrateur modifie son statut conformément aux transitions autorisées
**Then** le nouveau statut est enregistré
**And** si le nouveau statut est TODO ou IN_PROGRESS, l'action est considérée comme active
**And** si le nouveau statut est DONE, l'action est considérée comme terminée
**And** son classement dans les sections d'échéances est recalculé conformément à SPEC-ACTION-02
**And** l'historique enregistre l'ancien statut, le nouveau statut, l'auteur et la date.

**Source :** déduit — CR-01/Q12, CR-02/Q18 ; cohérence avec l'énumération ActionStatus du modèle de données.

#### SC-05 — Ajout d'un commentaire par le contributeur

**Given** une action assignée à un contributeur actif
**When** il ajoute un commentaire, par exemple « fait, mais le disque est presque plein »
**Then** le commentaire est enregistré avec son auteur et sa date
**And** il est visible dans le détail de la tâche selon les règles de consultation de SPEC-ACTION-03
**And** l'historique enregistre l'ajout du commentaire.

**Source :** CR-02/Q44.

#### SC-06 — Refus des opérations non autorisées du contributeur

**Given** un contributeur actif authentifié
**When** il envoie directement une requête au serveur pour modifier le libellé, le risque traité, l'actif associé, l'échéance ou l'assigné de sa propre action
**Then** l'API refuse la modification
**And** le contenu de l'action reste inchangé
**And** aucun événement métier de modification n'est enregistré dans son historique.

**Given** ce même contributeur
**When** il tente de modifier le statut de sa propre action selon une transition qui ne lui est pas autorisée
**Then** l'API refuse la modification
**And** le statut et l'historique métier restent inchangés.

**Given** ce même contributeur
**When** il tente de consulter le détail d'une action assignée à un autre utilisateur, de modifier son statut ou d'y ajouter un commentaire
**Then** l'API refuse l'opération
**And** aucune donnée relative à cette action n'est retournée
**And** aucune modification ni aucun événement métier de modification ne sont enregistrés.

Les contrôles sont appliqués côté serveur à partir de l'identité authentifiée et de l'assignation actuelle. Une restriction uniquement graphique ne constitue pas une protection suffisante.

**Source :** CR-01/Q05, CR-02/Q38, CR-02/Q43, CR-02/Q44, R-03, CT-02.

#### SC-07 — Réassignation d'une action active par un administrateur

**Given** une action active assignée à Thomas
**When** un administrateur la réassigne à Marc, utilisateur actif
**Then** l'assigné devient Marc
**And** le statut, le risque traité, le libellé et l'échéance restent inchangés
**And** la trace de l'ancien assigné Thomas est conservée
**And** l'historique enregistre la réassignation avec l'auteur, la date, l'ancien assigné et le nouvel assigné
**And** l'action devient accessible dans la liste des actions de Marc
**And** si son échéance correspond à une période définie dans SPEC-ACTION-02, elle apparaît dans la section correspondante de sa première page
**And** Thomas ne peut plus accéder à cette action ni à son historique.

**Source :** CR-02/Q43, CR-02/Q55, R-03, R-14.

#### SC-08 — Réassignation des actions actives d'un bénévole sortant

**Given** un bénévole sortant possédant plusieurs actions aux statuts TODO ou IN_PROGRESS
**When** un administrateur choisit un nouvel assigné actif pour chacune de ces actions
**Then** toutes les actions actives concernées sont réassignées
**And** leurs statuts, risques traités, libellés et échéances restent inchangés
**And** la trace de l'ancien assigné est conservée pour chacune
**And** l'historique de chaque action enregistre sa réassignation
**And** les actions déjà terminées du bénévole sortant conservent leur assigné et leur historique.

La spécification n'impose pas de mécanisme de réassignation en masse. Les modalités d'interface seront définies lors de la conception.

**Source :** CR-02/Q31, CR-02/Q55, R-14.
**Décision déduite :** conserver l'assigné des actions déjà terminées afin de préserver la trace du travail réalisé.

#### SC-09 — Aucun envoi par e-mail

**Given** l'un quelconque des scénarios précédents
**Then** aucun e-mail n'est envoyé à l'administrateur ni au contributeur
**And** les notifications relatives aux actions sont uniquement visibles dans l'application.

**Source :** CR-01/Q07, CR-02/Q20, R-05.

### Cas limites

- **Création avec une échéance au jour même :** l'action est créée au statut TODO et classée « Aujourd'hui ».
- **Création avec une échéance déjà dépassée :** l'action est créée au statut TODO et immédiatement classée « En retard ».
- **Échéance au-delà des sept prochains jours :** l'action reste accessible dans la liste des actions de l'assigné, sans apparaître dans les sections d'échéances définies dans SPEC-ACTION-02.
- **Plusieurs actions concernant le même actif :** chaque action est affichée séparément, avec le libellé de l'actif répété.
- **Action terminée d'un bénévole sortant :** elle n'est pas concernée par la réassignation des actions actives prévue lors de son départ. Son assigné et son historique sont conservés. Déduit — CR-02/Q31, CR-02/Q55.
- **Réassignation vers un utilisateur désactivé :** elle est refusée. Déduit — CR-02/Q30, CR-02/Q55 : une action active doit être confiée à une personne disposant d'un accès à l'application.

### Ce que la spec ne couvre pas

- L'affichage détaillé des échéances et le marquage des retards.
- Le contenu détaillé et la reconstitution de l'historique.
- La gestion des comptes, leur désactivation et les modalités de changement de rôle.
- Les modalités techniques de l'API.
- Les notifications par e-mail, hors périmètre.

### Questions ouvertes

- **QO-ACTION-01-01 — Transitions accessibles au contributeur.** Le contributeur doit-il uniquement pouvoir marquer une action comme terminée, ou doit-il également pouvoir la passer au statut IN_PROGRESS et rouvrir une action terminée ? CR-01/Q05, CR-02/Q38 et CR-02/Q44 décrivent un parcours simplifié reposant sur la consultation des tâches et leur clôture, sans préciser les transitions intermédiaires ou le retour arrière. Dans l'attente de la confirmation de M. Payet lors du CR-03, le contributeur peut uniquement effectuer les transitions TODO vers DONE et IN_PROGRESS vers DONE. Les autres transitions sont réservées aux administrateurs.

### Specs liées

- SPEC-ACTION-02 — Marquage et affichage des actions en retard.
- SPEC-ACTION-03 — Historique in-situ des actions.
- SPEC-RISK-02 — Tableau de bord et feu tricolore de criticité.
- Domaine AUTH — Authentification, comptes et transitions.

## SPEC-ACTION-02 — Marquage et affichage des actions en retard

**Version :** 2.2
**Exigences couvertes :**
- REQ-007
- REQ-011

**Règles métier :** R-05, R-06, R-07
**Contraintes :** CT-06
**Sources :** CR-01/Q07, CR-01/Q11, CR-02/Q17, CR-02/Q21, CR-02/Q22, CR-02/Q23, CR-02/Q24

### Contexte

Cette spécification décrit comment l'application identifie, marque et affiche les actions correctives dont l'échéance approche, est atteinte le jour même, ou est dépassée. Elle couvre trois surfaces d'affichage : la liste des actions (administrateur), le tableau de bord (administrateur) et la première page (contributeur).

**Décision de conception — retard calculé, non stocké.** Le retard est un état calculé à l'affichage, pas un état stocké. Aucun traitement planifié n'écrit d'événement de passage en retard. Cette décision s'appuie sur `docs/uml/domain.puml`, où `isOverdue()` est marqué `<<DÉDUIT>>` et où la criticité est calculée à la volée.

**Conséquence pour l'historique.** CR-01/Q11 demande de pouvoir savoir « que telle action a été cochée ou mise en retard par telle personne à telle date ». L'historique des passages en retard est reconstitué conformément à SPEC-ACTION-03, à partir des échéances, statuts et assignés successivement en vigueur.

Dans le cas nominal d'une action existante et active avant son échéance, le passage en retard intervient le lendemain de cette échéance à 00:00, dans le fuseau horaire local de l'association.

Ce calcul ne doit pas être effectué systématiquement à partir de l'échéance actuelle. Il tient compte de l'existence de l'action, de son statut et de son échéance au moment considéré.

Une action créée avec une échéance déjà dépassée devient en retard dès sa création. Une action rouverte après son échéance devient en retard dès sa réouverture, lorsque cette transition est autorisée.

Une modification d'échéance ou une réassignation ne doit pas effacer un passage en retard antérieur.

Le responsable historique est l'assigné en vigueur au moment du passage en retard. Aucun utilisateur n'est présenté comme auteur du calcul automatique.

Le scénario SC-09 formalise la conservation de cette information après la clôture de l'action.

Le schéma Prisma confirme que `dueDate` est une `DateTime @db.Date` obligatoire et que `assigneeId` est obligatoire. Les cas d'action sans échéance ou sans assigné sont donc hors modèle et ne sont pas spécifiés.

Aucune notification n'est envoyée par e-mail. Toutes les notifications sont visibles uniquement dans l'application (R-05).

### Définitions

- **Échéance** : date à laquelle l'action doit être terminée. L'échéance est une **date sans heure** (`dueDate` de type `DATE` dans le schéma Prisma et le MLD). Elle est obligatoire.
- **Assigné** : utilisateur responsable de l'action. L'assigné est obligatoire.
- **Action active** : action au statut TODO ou IN_PROGRESS.
- **Jour même (J-0)** : la date du jour est égale à l'échéance, et l'action est active.
- **Cette semaine (J-1 à J-7)** : l'échéance est comprise entre demain et dans sept jours inclus, et l'action est active.
- **En retard (J+1 et au-delà)** : l'échéance est strictement antérieure à la date du jour, et l'action est active.
- **Échéance éloignée** : l'échéance d'une action active est située au-delà des sept prochains jours. L'action reste accessible dans la liste des actions, mais n'appartient à aucune des trois sections d'échéances.

La date du jour est évaluée dans le fuseau horaire local de l'association.

### Scénarios

#### SC-01 — Marquage automatique du retard à J+1

**Given** une action active dont l'échéance est fixée au 15 décembre 2026
**When** le système atteint le 16 décembre 2026 à 00:00 (heure locale de l'association)
**Then** l'action est automatiquement marquée « en retard », sans intervention manuelle
**And** le marquage est visible dans la liste des actions (SC-02)
**And** le marquage est visible sur le tableau de bord administrateur (SC-03)
**And** le marquage est visible sur la première page du contributeur assigné (SC-06)
**And** aucun e-mail n'est envoyé (SC-11)

**Source :** CR-02/Q22, R-06

#### SC-02 — Badge « En retard » dans la liste des actions

**Given** une action marquée « en retard »
**When** l'administrateur consulte la liste des actions
**Then** un badge « En retard » est visible sur la ligne de l'action
**And** le badge ne dépend pas uniquement de la couleur pour être compris : il comporte un libellé texte et, si possible, une icône (REQ-106, CT-06)

**Source :** CR-01/Q07, CR-02/Q22, REQ-106

#### SC-03 — Section « Retards » sur le tableau de bord administrateur

**Given** une ou plusieurs actions marquées « en retard »
**When** l'administrateur ouvre son tableau de bord
**Then** une section dédiée liste ces actions, avec pour chacune : le libellé de l'action, l'actif concerné, l'assigné (CR-02/Q19), la date d'échéance dépassée et le nombre de jours de retard (déduit)
**And** un compteur indique le nombre total d'actions en retard (déduit)
**And** chaque action est cliquable pour accéder à son détail (déduit)

**Source :** CR-02/Q24, CR-02/Q19 (assigné), déduit (compteur, nombre de jours, lien cliquable)

#### SC-04 — Section « Cette semaine » sur la première page du contributeur

**Given** un contributeur assigné à une ou plusieurs actions actives dont l'échéance est comprise entre demain et dans sept jours
**When** le contributeur se connecte
**Then** sa première page affiche une section « Cette semaine » listant ces actions
**And** pour chaque action, le libellé de l'actif concerné est affiché, sans le risque parent (R-03, REQ-005)
**And** le contributeur peut marquer l'action comme faite depuis cette page

**Source :** CR-02/Q21, CR-02/Q23, REQ-011

#### SC-05 — Section « Aujourd'hui » sur la première page du contributeur (cas limite de l'échéance au jour même)

**Given** un contributeur assigné à une action active dont l'échéance est fixée à la date du jour
**When** le contributeur se connecte, à tout moment de la journée, y compris après 18:00
**Then** sa première page affiche l'action dans une section « Aujourd'hui »
**And** l'action **n'est pas** marquée « en retard » tant que la date du jour n'est pas dépassée
**And** la transition vers « en retard » n'a lieu qu'à 00:00 le lendemain (SC-07)

**Source :** CR-02/Q21, REQ-011

#### SC-06 — Section « En retard » sur la première page du contributeur

**Given** un contributeur assigné à une ou plusieurs actions actives dont l'échéance est strictement antérieure à la date du jour
**When** le contributeur se connecte
**Then** sa première page affiche une section « En retard » listant ces actions
**And** pour chaque action, le libellé de l'actif concerné est affiché, sans le risque parent (R-03, REQ-005)
**And** le contributeur peut marquer l'action comme faite depuis cette page

**Source :** CR-02/Q17, CR-02/Q23, REQ-011

#### SC-07 — Transition « Aujourd'hui » → « En retard »

**Given** une action active dont l'échéance est fixée à la date du jour
**When** le système atteint 00:00 le lendemain (heure locale de l'association)
**Then** l'action bascule automatiquement de la section « Aujourd'hui » à la section « En retard »
**And** la bascule est visible sans action manuelle de l'administrateur ou du contributeur
**And** la bascule est purement calculée à l'affichage : aucun événement n'est stocké et aucun traitement planifié n'est nécessaire

**Source :** CR-02/Q22, R-06

#### SC-08 — Action terminée avant ou le jour de l'échéance

**Given** une action terminée avant ou le jour de son échéance en vigueur
**When** cette échéance est dépassée
**And** l'action n'a pas été rouverte
**Then** l'action n'est pas marquée « en retard »
**And** elle n'apparaît dans aucune section « En retard »
**And** aucun passage en retard n'est calculé pour cette période
**And** les éventuels passages en retard réellement survenus pendant des périodes antérieures restent consultables dans son historique.

**Source :** déduit — R-06, CR-02/Q24.
**Justification :** une action terminée ne devient pas automatiquement en retard lorsque son échéance est dépassée. Cette règle ne doit toutefois pas effacer les retards historiques survenus pendant d'autres périodes.

#### SC-09 — Action terminée après l'échéance

**Given** une action active actuellement marquée « en retard »
**When** le contributeur assigné ou un administrateur la marque « terminée »
**Then** le statut de l'action devient DONE
**And** l'action disparaît des sections « En retard »
**And** elle n'est plus comptabilisée parmi les actions actuellement en retard
**And** l'historique de l'action enregistre le changement de statut vers DONE avec son auteur et son horodatage
**And** les passages en retard réellement survenus restent consultables dans l'historique de l'action
**And** ces passages sont reconstitués à partir des échéances, statuts et assignés successivement en vigueur, conformément à SPEC-ACTION-03
**And** chaque passage en retard indique le responsable de l'action à l'instant considéré, sans attribuer le calcul automatique à un auteur utilisateur
**And** aucun événement dédié au passage en retard n'est persisté
**And** aucun e-mail n'est envoyé à l'administrateur pour signaler la complétion.

Lorsque l'action a connu plusieurs périodes distinctes de retard, leur reconstitution ne se limite pas à l'échéance applicable au moment de la clôture.

La clôture met fin au retard courant, mais ne supprime pas les retards historiques.

**Source :** CR-02/Q24, CR-01/Q11.
**Justification de conception :** assurer la cohérence entre le classement courant des actions et la reconstitution de leur historique.

#### SC-10 — Modification de l'échéance

**Given** une action active marquée « en retard »
**When** l'administrateur modifie son échéance
**And** la modification est effectivement enregistrée
**Then** le classement courant est recalculé à partir de la nouvelle échéance et de la date du jour.

Le classement de l'action respecte les règles suivantes :

| Nouvelle échéance | Classement |
|---|---|
| Antérieure à la date du jour | En retard |
| Égale à la date du jour | Aujourd'hui |
| Comprise entre demain et dans sept jours inclus | Cette semaine |
| Située au-delà des sept prochains jours | Aucune des trois sections d'échéances |

**And** si la nouvelle échéance est égale ou postérieure à la date du jour, l'action disparaît des sections « En retard »
**And** si la nouvelle échéance est toujours dépassée, l'action reste marquée « en retard »
**And** l'action reste accessible dans la liste des actions, quel que soit son classement
**And** l'historique de l'action enregistre l'auteur, la date de modification, l'ancienne échéance et la nouvelle échéance
**And** les passages en retard réellement survenus avant la modification restent consultables dans l'historique
**And** aucun nouveau passage en retard n'est calculé si l'action reste continuellement en retard.

La modification de l'échéance change le classement courant de l'action, mais ne réécrit pas son historique.

Les règles de reconstitution des périodes historiques de retard sont définies dans SPEC-ACTION-03.

**Source :** déduit — REQ-004, R-06, CR-02/Q21, CR-02/Q22.
**Justification :** appliquer de manière cohérente les bornes des sections d'échéances et préserver les informations historiques.

#### SC-11 — Aucun envoi par e-mail

**Given** l'un quelconque des scénarios ci-dessus
**Then** aucun e-mail n'est envoyé à l'administrateur ni au contributeur
**And** toutes les notifications sont visibles uniquement dans l'application

**Source :** CR-01/Q07, CR-02/Q20, R-05

### Cas limites

- **Échéance fixée au jour même de la création** : l'action est immédiatement classée « Aujourd'hui », pas « En retard ».
- **Échéance fixée à une date déjà passée lors de la création** : l'action est immédiatement classée « En retard ». Le passage en retard historique correspond à l'instant de création de l'action.
- **Échéance située exactement dans sept jours** : l'action appartient à la section « Cette semaine ».
- **Échéance située dans huit jours ou davantage** : l'action n'appartient à aucune des trois sections d'échéances, mais reste accessible dans la liste des actions.
- **Modification d'échéance mettant fin au retard courant** : le classement est recalculé sans effacer le retard historique.
- **Modification d'échéance maintenant le retard courant** : aucun nouveau passage en retard n'est calculé tant que l'action reste continuellement en retard.
- **Contributeur assigné à plusieurs actions du même actif** : chaque action est affichée séparément, avec le libellé de l'actif répété.

### Ce que la spec ne couvre pas

- Le détail de l'affichage du feu tricolore de criticité : voir la spec de tableau de bord et de criticité.
- Les règles détaillées de reconstitution des périodes historiques de retard : voir la spec d'historique in-situ.
- L'assignation et la réassignation des actions : voir la spec de création et de gestion des actions.
- La création et la modification des actions : voir la spec de création et de gestion des actions.
- Les notifications e-mail : hors périmètre (CR-01/Q07, CR-02/Q20).

### Questions ouvertes

- **QO-ACTION-02-01** — Le tableau de bord administrateur doit-il aussi afficher les actions « Aujourd'hui » et « Cette semaine », ou seulement les retards ? CR-02/Q21 suggère que l'administrateur veut voir « de son côté » les échéances à une semaine et le jour même, mais CR-02/Q24 ne mentionne explicitement que les retards. À confirmer avec M. Payet (CR-03).

### Specs liées

- SPEC-ACTION-01 — Création, assignation et gestion des actions
- SPEC-ACTION-03 — Historique in-situ des actions
- SPEC-RISK-02 — Tableau de bord et feu tricolore de criticité

## SPEC-ACTION-03 — Historique in-situ des actions

**Version :** 2.2

**Exigences couvertes :**
- REQ-006
- REQ-015
- REQ-018
- REQ-102

**Règles métier :** R-03, R-05, R-12, R-14
**Contraintes :** CT-02
**Sources :** CR-01/Q05, CR-01/Q07, CR-01/Q11, CR-02/Q18, CR-02/Q20, CR-02/Q22, CR-02/Q31, CR-02/Q33, CR-02/Q43, CR-02/Q44, CR-02/Q55, CR-02/Q56

### Contexte

Cette spécification décrit l'historique textuel affiché dans le détail de chaque action corrective.

L'historique répond à la question « qui a fait quoi, quand ». Il permet de retracer la création de l'action, son assignation initiale, ses changements de statut, ses commentaires, ses modifications d'échéance et ses réassignations.

Les administrateurs peuvent consulter l'historique des actions.

Un contributeur actif peut consulter uniquement l'historique des actions qui lui sont actuellement assignées. Il peut consulter des événements antérieurs à son assignation, sous réserve de respecter le cloisonnement des informations.

Le contributeur ne doit jamais recevoir d'information relative au risque traité, y compris dans l'événement de création de l'action. Seul le libellé de l'actif concerné peut lui être communiqué.

Les documents bruts du journal ne sont pas transmis directement au contributeur. Le serveur contrôle les droits d'accès et construit une représentation de l'historique adaptée aux informations autorisées.

La visibilité des commentaires libres potentiellement sensibles reste à confirmer dans QO-ACTION-03-01.

Un contributeur désactivé ne dispose plus d'aucun accès à l'application ni à ses anciens historiques (R-12).

### Définitions

- **Événement persisté :** entrée enregistrée dans le journal d'activité à la suite d'une opération métier effective.
- **Événement calculé :** information historique reconstituée à partir des données et événements persistés, sans enregistrement dédié dans le journal.
- **Auteur :** utilisateur ayant réalisé une opération métier.
- **Assigné en vigueur :** utilisateur responsable de l'action au moment considéré.
- **Échéance en vigueur :** date d'échéance applicable au moment considéré.
- **Statut en vigueur :** statut de l'action applicable au moment considéré.
- **Passage en retard :** instant auquel une action existante et active devient en retard selon les règles de SPEC-ACTION-02.

L'auteur d'un événement et l'assigné en vigueur sont deux informations distinctes. Un administrateur peut réaliser une opération sur une action assignée à un contributeur.

Un passage en retard est un événement calculé automatiquement. Il ne possède pas d'auteur utilisateur, mais identifie le responsable de l'action au moment où le retard est survenu.

### Événements et données nécessaires

Les événements persistés contiennent au minimum l'identifiant de l'action, l'identité de l'auteur, le type d'événement, son horodatage et les données métier nécessaires à sa compréhension.

| Type d'événement | Données métier nécessaires |
|---|---|
| Création et assignation initiale | Assigné initial, échéance initiale, statut initial |
| Changement de statut | Ancien statut, nouveau statut |
| Ajout de commentaire | Contenu du commentaire |
| Modification d'échéance | Ancienne échéance, nouvelle échéance |
| Réassignation | Ancien assigné, nouvel assigné |

La création de l'action et son assignation initiale constituent un seul événement.

La complétion d'une action correspond à un changement de statut vers DONE et ne nécessite pas d'événement supplémentaire.

Le passage en retard ne constitue pas un événement persisté.

Les données nécessaires à la reconstitution historique sont conservées sous une forme structurée. Les libellés d'affichage ne constituent pas l'unique source permettant de reconstituer les changements.

Le format physique des documents MongoDB sera précisé lors de la conception technique.

### Reconstitution historique des retards

Le passage en retard est calculé, conformément à SPEC-ACTION-02.

Un passage en retard est reconstitué uniquement si l'action existait et était active au moment considéré.

La reconstitution s'appuie sur les valeurs successives de l'échéance, du statut et de l'assigné, obtenues à partir de l'événement de création et des événements métier suivants.

La date de passage en retard correspond au premier instant d'une période pendant laquelle l'action est active et son échéance est dépassée.

Dans le cas nominal d'une action active avant son échéance, cet instant correspond au lendemain de l'échéance à 00:00, dans le fuseau horaire local de l'association.

Une action créée avec une échéance déjà dépassée devient en retard dès sa création.

Une action terminée avant ou le jour de son échéance ne génère pas de passage en retard pour cette période.

Une modification d'échéance ou une réassignation ne doit pas effacer un retard survenu précédemment.

Chaque période distincte de retard peut être reconstituée. Un nouveau passage en retard n'est calculé que lorsque l'action passe effectivement d'une situation sans retard à une situation de retard.

Les événements persistés doivent conserver l'ancienne et la nouvelle échéance, ainsi que l'ancien et le nouveau statut ou assigné selon l'opération réalisée.

La reconstitution utilise uniquement les informations correspondant à des opérations métier effectivement réalisées. Les traces de tentatives non abouties ne doivent pas être interprétées comme des modifications réussies de l'action.

### Scénarios

#### SC-01 — Affichage de l'historique dans le détail d'une tâche

**Given** une action possédant un historique
**When** un administrateur ouvre le détail de cette tâche
**Then** l'historique est affiché sous forme de liste chronologique
**And** chaque événement persisté indique son auteur, l'opération réalisée et sa date
**And** les événements calculés sont identifiés comme tels.

**Source :** CR-01/Q11, CR-02/Q18.

#### SC-02 — Contenu de l'historique

**Given** une action créée, assignée, commentée, réassignée, modifiée dans son échéance et terminée
**When** un administrateur consulte son historique
**Then** chaque opération métier effective est représentée par un événement
**And** la création et l'assignation initiale constituent un seul événement
**And** la complétion correspond à un changement de statut vers DONE
**And** les modifications d'échéance, de statut et d'assigné conservent les valeurs précédentes et nouvelles nécessaires à leur compréhension
**And** les événements sont affichés dans l'ordre chronologique.

En cas d'horodatages identiques, l'ordre de restitution doit rester déterministe et cohérent avec l'ordre des opérations métier. Le mécanisme sera défini lors de la conception technique.

**Source :** CR-01/Q11, CR-02/Q44, CR-02/Q55.
**Décision déduite :** conserver les valeurs avant et après modification afin de garantir la compréhension et la reconstitution de l'historique.

#### SC-03 — Consultation de l'historique par le contributeur assigné

**Given** une action actuellement assignée à un contributeur actif
**When** ce contributeur ouvre le détail de sa tâche
**Then** il peut consulter les événements autorisés de cette action
**And** il peut consulter les événements autorisés antérieurs à son assignation, notamment la création, l'assignation initiale, les changements de statut et les réassignations
**And** l'événement de création ne révèle aucune information relative au risque traité
**And** seul le libellé de l'actif concerné peut être affiché comme contexte de la tâche
**And** les données retournées par l'API ne contiennent ni identifiant, ni libellé, ni description, ni évaluation du risque traité
**And** aucun document brut du journal ne lui est transmis
**And** il ne peut pas consulter l'historique des autres actions.

**Source :** CR-02/Q43, CR-02/Q56, R-03.

**Décision déduite :** les événements métier autorisés antérieurs à l'assignation restent consultables afin de permettre au contributeur de comprendre le suivi de sa tâche.

#### SC-04 — Refus d'accès à un historique non autorisé

**Given** une action assignée à un autre utilisateur
**When** un contributeur tente de consulter son historique, directement depuis l'interface ou par une requête adressée à l'API
**Then** l'accès est refusé côté serveur
**And** aucune donnée relative à cette action ou à son historique n'est retournée.

**Given** un ancien contributeur dont le compte est désactivé
**When** il tente de consulter l'historique d'une action, y compris d'une action qui lui était précédemment assignée
**Then** l'accès est refusé côté serveur
**And** aucun contenu de l'historique n'est retourné.

Le contrôle s'applique également aux sessions ouvertes avant une réassignation ou une désactivation.

**Source :** CR-01/Q05, CR-02/Q33, CR-02/Q43, CR-02/Q55, R-03, R-12, CT-02.

#### SC-05 — Calcul du passage en retard

**Given** une action créée avant le 14/09/2026, possédant une échéance au 14/09/2026 et restant active au-delà de cette échéance
**When** son historique est consulté le 20/09/2026
**Then** il affiche un passage en retard le 15/09/2026
**And** cet événement est calculé à partir de l'échéance et du statut en vigueur
**And** aucun événement dédié au passage en retard n'est persisté
**And** le responsable affiché est l'assigné en vigueur le 15/09/2026
**And** aucun utilisateur n'est présenté comme auteur du passage en retard automatique.

**Given** une action terminée avant ou le jour de son échéance, sans réouverture ultérieure
**When** son historique est consulté après cette échéance
**Then** aucun passage en retard n'est affiché pour cette période.

**Source :** CR-01/Q11, CR-02/Q22.
**Décision déduite :** prendre en compte le statut historique pour ne pas générer de retard fictif.

#### SC-06 — Reconstitution du retard après modification d'échéance

**Given** une action active dont l'échéance initiale est le 14/09/2026
**And** cette action devient en retard le 15/09/2026
**And** un administrateur repousse son échéance au 20/09/2026 le 16/09/2026
**When** l'historique est consulté
**Then** le passage en retard du 15/09/2026 reste affiché
**And** la modification d'échéance du 16/09/2026 est affichée comme un événement distinct
**And** l'événement persisté de modification contient l'ancienne échéance du 14/09/2026 et la nouvelle échéance du 20/09/2026
**And** le retard passé n'est pas effacé par la modification
**And** l'état actuel de retard reste calculé selon l'échéance et le statut actuels.

**Source :** CR-01/Q11, CR-02/Q22.
**Décision déduite :** conserver les échéances successives afin de préserver les retards réellement survenus.

#### SC-07 — Trace de réassignation visible dans l'historique

**Given** une action réassignée de Thomas à Marc le 16/09/2026 par Julien
**When** un utilisateur autorisé consulte l'historique
**Then** un événement distinct indique que Julien a réassigné l'action de Thomas à Marc le 16/09/2026
**And** les identités de l'ancien et du nouvel assigné sont conservées
**And** les événements antérieurs restent inchangés.

**Source :** CR-02/Q55, R-14.

#### SC-08 — Conservation du responsable historique

**Given** une action assignée à Thomas, dont l'échéance est le 14/09/2026
**And** cette action devient en retard le 15/09/2026
**And** elle est réassignée à Marc le 16/09/2026 par Julien
**When** un utilisateur autorisé consulte l'historique
**Then** le passage en retard du 15/09/2026 indique Thomas comme responsable de l'action à cette date
**And** cet événement est identifié comme calculé automatiquement, sans auteur utilisateur
**And** la réassignation du 16/09/2026 constitue un événement distinct dont Julien est l'auteur
**And** Marc n'est pas présenté comme responsable du passage en retard survenu avant son assignation
**And** la réassignation ne réécrit pas les événements antérieurs.

**Source :** CR-01/Q11, CR-02/Q55.

#### SC-09 — Aucun envoi par e-mail

**Given** l'un quelconque des scénarios précédents
**Then** aucun e-mail n'est envoyé à l'administrateur ni au contributeur
**And** les informations relatives à l'historique restent accessibles uniquement dans l'application.

**Source :** CR-01/Q07, CR-02/Q20, R-05.

#### SC-10 — Historique en lecture seule

**Given** une action possédant plusieurs événements d'historique
**When** un administrateur ou un contributeur autorisé consulte cet historique
**Then** aucun mécanisme applicatif ne lui permet de modifier ou de supprimer individuellement un événement
**And** toute demande de modification ou de suppression individuelle adressée à l'API est refusée ou n'est pas disponible
**And** les événements persistés restent inchangés.

L'immuabilité fonctionnelle du journal ne signifie pas une conservation illimitée des données. La purge liée à la politique de conservation relève d'un traitement distinct.

**Source :** déduit — CR-01/Q11.
**Justification de conception :** ADR-003 définit un journal append-only dont les événements ne sont pas modifiables par les opérations métier ordinaires.

### Cas limites

- **Action créée avec une échéance déjà dépassée :** le passage en retard correspond à l'instant de création de l'action, jamais à une date antérieure à son existence.
- **Action terminée avant ou le jour de son échéance :** aucun passage en retard n'est reconstitué pour cette période.
- **Action rouverte après son échéance :** si la transition est autorisée, un nouveau passage en retard est calculé à partir de l'instant de réouverture.
- **Plusieurs modifications successives d'échéance :** chaque modification constitue un événement distinct. Les retards sont reconstitués à partir des périodes pendant lesquelles l'action était réellement active et en retard.
- **Modification d'échéance ne mettant pas fin à un retard :** aucun nouveau passage en retard n'est généré si l'action reste continuellement en retard.
- **Réassignations successives :** chaque réassignation constitue un événement distinct. Le responsable historique reste celui en vigueur à l'instant considéré.
- **Nouveau contributeur assigné :** il peut consulter les événements métier autorisés antérieurs à son assignation, sans information relative aux risques ni aux points faibles du club. Déduit — CR-02/Q43, CR-02/Q56.
- **Ancien assigné :** il ne peut plus consulter l'historique dès que l'action est réassignée à un autre utilisateur, même si son compte reste actif.
- **Contributeur désactivé :** aucun historique ne lui est accessible.

### Ce que la spec ne couvre pas

- Le marquage et l'affichage des échéances dans les sections de la première page.
- Les opérations de création, de modification et de réassignation des actions elles-mêmes.
- La gestion des comptes et des changements de rôle.
- Le format physique des documents MongoDB.
- Les mécanismes de cohérence des écritures entre les deux bases de données.
- La durée de conservation et la purge réglementaire du journal, traitées avec les exigences non fonctionnelles du cahier des charges.
- Les notifications par e-mail, hors périmètre.

### Questions ouvertes

- **QO-ACTION-03-01 — Visibilité des commentaires libres dans l'historique du contributeur.** CR-02/Q56 autorise la consultation de l'historique de sa propre tâche, mais exclut les informations concernant les risques et les points faibles du club. Un commentaire libre rédigé par un administrateur ou un précédent assigné pourrait contenir de telles informations. Faut-il distinguer les commentaires accessibles au contributeur des commentaires réservés aux administrateurs, ou retenir une autre règle de visibilité ? À confirmer avec M. Payet lors du CR-03.

Dans l'attente de cette décision, le contributeur peut consulter ses propres commentaires. Les commentaires des autres utilisateurs ne lui sont pas transmis. Cette restriction provisoire vise à éviter une divulgation non autorisée ; elle ne constitue pas une validation définitive du besoin par le client.

### Specs liées

- SPEC-ACTION-01 — Création, assignation et gestion des actions.
- SPEC-ACTION-02 — Marquage et affichage des actions en retard.
- Domaine AUTH — Authentification, comptes et transitions.
