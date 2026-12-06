# Spécifications Fonctionnelles — Domaine ACTION (Tâches et Traçabilité)

**Domaine :** Assignation, Suivi des actions correctives et Historique d'audit
**Exigences couvertes :** REQ-004, REQ-005, REQ-006, REQ-007, REQ-011

## SPEC-ACTION-01 : Création, assignation et gestion

**Traçabilité :** REQ-004, REQ-005
**Description :** L'administrateur crée les actions, et le contributeur peut suivre et modifier uniquement celles qui le concernent.

**Critères d'acceptation**

- Scénario 1 : Création et assignation (REQ-004)
  - Étant donné l'administrateur « Julien » sur la fiche d'un risque
  - Quand il crée une action corrective « Vérifier l'antivirus » et sélectionne le contributeur « Thomas » comme responsable
  - Alors l'action est enregistrée dans le système avec le statut À faire sous la responsabilité exclusive de Thomas.
- Scénario 2 : Liste restreinte du contributeur (REQ-005)
  - Étant donné le contributeur « Thomas » connecté à son espace
  - Quand il consulte sa page d'accueil ou « Mes Actions »
  - Alors il ne voit que les plans d'action dont il est le responsable désigné, sans accès à leur contexte global (risque parent).
- Scénario 3 : Mise à jour du statut par le contributeur (REQ-005)
  - Étant donné une tâche assignée à Thomas (statut : À faire)
  - Quand Thomas passe le statut à Terminé
  - Alors le statut est mis à jour dans le système.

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

**Conséquence pour l'historique.** CR-01/Q11 demande de pouvoir savoir « que telle action a été cochée ou mise en retard par telle personne à telle date ». Le calcul ne stocke rien, mais la date de passage en retard se déduit mécaniquement de l'échéance : elle est égale à `dueDate + 1 jour`. L'historique peut donc afficher cette date sans qu'aucun événement ne soit écrit, et sans traitement planifié. Le scénario SC-09 formalise cet affichage.

Le schéma Prisma confirme que `dueDate` est une `DateTime @db.Date` obligatoire et que `assigneeId` est obligatoire. Les cas d'action sans échéance ou sans assigné sont donc hors modèle et ne sont pas spécifiés.

Aucune notification n'est envoyée par e-mail. Toutes les notifications sont visibles uniquement dans l'application (R-05).

### Définitions

- **Échéance** : date à laquelle l'action doit être terminée. L'échéance est une **date sans heure** (`dueDate` de type `DATE` dans le schéma Prisma et le MLD). Elle est obligatoire.
- **Assigné** : utilisateur responsable de l'action. L'assigné est obligatoire.
- **Action active** : action dont le statut n'est pas « terminée ». Les statuts sont définis dans la spec de création et de gestion des actions.
- **Jour même (J-0)** : la date du jour est égale à l'échéance, et l'action est active.
- **Cette semaine (J-1 à J-7)** : l'échéance est comprise entre demain et dans sept jours, et l'action est active.
- **En retard (J+1 et au-delà)** : l'échéance est strictement antérieure à la date du jour, et l'action est active.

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

**Given** une action dont l'échéance est dans le passé
**When** l'action a été marquée « terminée » avant ou le jour de l'échéance
**Then** l'action n'est jamais marquée « en retard »
**And** elle n'apparaît dans aucune section « En retard »

**Source :** déduit — R-06, CR-02/Q24

#### SC-09 — Action terminée après l'échéance

**Given** une action marquée « en retard »
**When** le contributeur ou l'administrateur la marque « terminée »
**Then** l'action disparaît des sections « En retard »
**And** l'historique de l'action enregistre la complétion avec sa date
**And** l'historique de l'action affiche la date de passage en retard, calculée comme `dueDate + 1 jour`, sans qu'aucun événement de passage en retard ne soit stocké (CR-01/Q11)
**And** aucun e-mail n'est envoyé à l'administrateur pour signaler la complétion (CR-02/Q24)

**Source :** CR-02/Q24, CR-01/Q11

#### SC-10 — Modification de l'échéance

**Given** une action active marquée « en retard »
**When** l'administrateur modifie son échéance vers une date future
**Then** l'action est reclassée dans « Cette semaine » ou « Aujourd'hui » selon la nouvelle date
**And** elle disparaît de la section « En retard »
**And** l'historique de l'action enregistre la modification d'échéance

**Source :** déduit — REQ-004, R-06

#### SC-11 — Aucun envoi par e-mail

**Given** l'un quelconque des scénarios ci-dessus
**Then** aucun e-mail n'est envoyé à l'administrateur ni au contributeur
**And** toutes les notifications sont visibles uniquement dans l'application

**Source :** CR-01/Q07, CR-02/Q20, R-05

### Cas limites

- **Échéance fixée au jour même de la création** : l'action est immédiatement classée « Aujourd'hui », pas « En retard ».
- **Échéance fixée à une date déjà passée lors de la création** : l'action est immédiatement classée « En retard ».
- **Contributeur assigné à plusieurs actions du même actif** : chaque action est affichée séparément, avec le libellé de l'actif répété.

### Ce que la spec ne couvre pas

- Le détail de l'affichage du feu tricolore de criticité : voir la spec de tableau de bord et de criticité.
- L'historique détaillé des actions : voir la spec d'historique in-situ.
- L'assignation et la réassignation des actions : voir la spec de création et de gestion des actions.
- La création et la modification des actions : voir la spec de création et de gestion des actions.
- Les notifications e-mail : hors périmètre (CR-01/Q07, CR-02/Q20).

### Questions ouvertes

- **QO-ACTION-02-01** — Le tableau de bord administrateur doit-il aussi afficher les actions « Aujourd'hui » et « Cette semaine », ou seulement les retards ? CR-02/Q21 suggère que l'administrateur veut voir « de son côté » les échéances à une semaine et le jour même, mais CR-02/Q24 ne mentionne explicitement que les retards. À confirmer avec M. Payet (CR-03).

### Specs liées

- SPEC-ACTION-01 — Création, assignation et gestion des actions
- SPEC-ACTION-03 — Historique in-situ des actions
- SPEC-RISK-02 — Tableau de bord et feu tricolore de criticité

## SPEC-ACTION-03 : Traçabilité et Historique in-situ

**Traçabilité :** REQ-006
**Description :** Chaque plan d'action intègre son propre journal d'audit chronologique.

**Critères d'acceptation**

- Scénario 1 : Enregistrement d'un événement au niveau de la tâche
  - Étant donné l'action « Changer le mot de passe Wi-Fi »
  - Quand l'utilisateur « Julien » la crée, puis que « Thomas » modifie son statut
  - Alors le panneau de détail de l'action affiche un historique lisible et non modifiable listant :
    - [Date/Heure] Julien Payet a créé l'action et l'a assignée à Thomas.
    - [Date/Heure] Thomas a changé le statut vers « Terminé ».