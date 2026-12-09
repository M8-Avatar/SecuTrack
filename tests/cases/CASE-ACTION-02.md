# CASE-ACTION-02 — Marquage et affichage des actions en retard

**Spec couverte :** SPEC-ACTION-02
**Exigences :** REQ-007, REQ-011, REQ-023
**Version :** 2.4

## Conditions d'exécution

Les tests sont réalisés dans un environnement isolé avec des utilisateurs, des actifs, des risques et des actions fictifs.

Chaque test et chaque sous-cas repartent du jeu de données de référence réinitialisé, sauf préparation spécifique indiquée.

Les actions sont rattachées à un risque et à un actif conformément au modèle de données. Les informations relatives aux risques ne doivent pas être retournées aux contributeurs.

Les utilisateurs actifs ont terminé leur parcours d'initialisation du mot de passe.

> **Horloge simulée (C9) :** les tests ne dépendent pas de l'heure réelle d'exécution. L'heure courante est injectée dans l'application via une horloge simulée, ce qui permet notamment de vérifier le passage à minuit, les modifications d'échéance et la reconstitution historique des retards sans attendre.

Toutes les dates et heures du jeu d'essai sont exprimées dans le fuseau horaire Indian/Reunion.

## Jeu de données de référence — date du jour : 15/09/2026

### Utilisateurs

| Utilisateur | Rôle | État |
|---|---|---|
| Julien | ADMIN | Actif |
| Thomas | CONTRIBUTOR | Actif |
| Marc | CONTRIBUTOR | Actif |

### Actions

| ID | Libellé | Actif | Échéance | Statut | Assigné | Classement attendu |
|---|---|---|---|---|---|---|
| A | Vérifier les sauvegardes | PC accueil | 15/09/2026 | TODO | Thomas | Aujourd'hui |
| B | Mettre à jour l'antivirus | PC accueil | 14/09/2026 | TODO | Thomas | En retard |
| C | Contrôler les accès au local | Local | 16/09/2026 | TODO | Thomas | 7 jours suivants |
| D | Changer le mot de passe admin | PC bureau | 15/09/2026 | DONE | Thomas | Aucun |
| E | Vérifier l'onduleur | PC accueil | 20/09/2026 | TODO | Thomas | 7 jours suivants |
| F | Sauvegarder la comptabilité | PC bureau | 10/09/2026 | TODO | Julien | En retard (hors page Thomas) |

### Données historiques

Les actions sont créées le 08/09/2026 à 09:00 par Julien, avec leurs assignés et échéances initiales respectifs.

Leur statut initial est TODO.

L'action D est terminée par Thomas le 14/09/2026 à 10:00.

Les événements persistés nécessaires à la reconstitution de ces états sont présents dans le jeu de données.

Aucun événement dédié au passage en retard n'est persisté.

Sauf indication contraire, aucune modification d'échéance, réassignation ou réouverture n'est intervenue avant le début des tests.

## TC-01 — Badge « En retard » dans la liste des actions

**Scénario source :** SC-02

**Données d'entrée :**
- Action B : échéance au 14/09/2026, statut TODO.
- Date simulée : 15/09/2026.

**Étapes :**
1. Julien ouvre la liste des actions.
2. Examiner les informations affichées pour B.

**Résultat attendu :**
- Un badge « En retard » est visible sur la ligne de B.
- Le badge comporte un libellé texte et, si possible, une icône.
- La compréhension du retard ne dépend pas uniquement de la couleur.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Marquage automatique le lendemain de l'échéance

**Scénario source :** SC-01

**Données d'entrée :**
- Action A : échéance au 15/09/2026, statut TODO.
- Horloge simulée positionnée au 15/09/2026 à 23:59.

**Étapes :**
1. Vérifier le classement initial de A.
2. Avancer l'horloge simulée au 16/09/2026 à 00:00.
3. Consulter la liste des actions.
4. Consulter le tableau de bord administrateur.
5. Consulter la première page de Thomas.

**Résultat attendu :**
- Avant minuit, A est classée « Aujourd'hui ».
- À partir du 16/09/2026 à 00:00, A est marquée « en retard ».
- Le retard est visible dans la liste des actions, sur le tableau de bord administrateur et sur la première page de Thomas.
- Aucune modification manuelle des données métier n'est nécessaire.
- Aucun événement dédié au passage en retard n'est persisté.
- Aucun e-mail n'est envoyé.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Section « Retards » sur le tableau de bord administrateur

**Scénario source :** SC-03

**Données d'entrée :**
- Actions B et F, toutes deux en retard.
- Date simulée : 15/09/2026.

**Étapes :**
1. Julien ouvre son tableau de bord.
2. Examiner la section « Retards ».
3. Accéder au détail de chacune des actions affichées.

**Résultat attendu :**
- La section « Retards » contient B et F.
- Pour chaque action, le libellé, l'actif, l'assigné et l'échéance dépassée sont affichés.
- B présente un retard d'un jour.
- F présente un retard de cinq jours.
- Le compteur indique deux actions en retard.
- Chaque action permet d'accéder à son détail.

**Sous-cas complémentaire CR-04/Q72 (V1) :** créer une demande en attente sur une action autorisée d'un contributeur, par exemple A. Ouvrir le tableau de bord. La section des demandes précède les retards, qui précèdent les échéances J à J+7. Les mêmes actions et les mêmes compteurs figurent dans les sections d'échéances qu'en l'absence de demande. Traiter la demande puis actualiser : l'état vide compact ne modifie pas ces résultats.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Section « 7 jours suivants » sur la première page contributeur

**Scénario source :** SC-04

**Données d'entrée :**
- Action C : échéance au 16/09/2026.
- Action E : échéance au 20/09/2026.
- Les deux actions sont assignées à Thomas.

**Étapes :**
1. Thomas se connecte le 15/09/2026.
2. Consulter sa première page.
3. Examiner les actions de la section « 7 jours suivants ».

**Résultat attendu :**
- La section « 7 jours suivants » contient C et E.
- Le libellé de l'actif associé à chaque action est visible.
- Aucune information relative au risque traité n'est retournée.
- Thomas peut marquer chacune de ces actions comme faite depuis cette page.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Section « Aujourd'hui » sur la première page contributeur

**Scénario source :** SC-05

**Données d'entrée :**
- Action A : échéance au 15/09/2026, statut TODO.
- A est assignée à Thomas.

**Étapes :**
1. Positionner l'horloge simulée au 15/09/2026 à 09:00.
2. Consulter la première page de Thomas.
3. Positionner l'horloge simulée au même jour à 22:00.
4. Consulter de nouveau la première page.

**Résultat attendu :**
- À 09:00 comme à 22:00, A apparaît dans la section « Aujourd'hui ».
- A n'est pas marquée « en retard ».
- Le dépassement de l'échéance ne prend effet qu'à 00:00 le lendemain, conformément à TC-07.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Section « En retard » sur la première page contributeur

**Scénario source :** SC-06

**Données d'entrée :**
- Action B : échéance au 14/09/2026, statut TODO, assignée à Thomas.
- Action F : échéance au 10/09/2026, statut TODO, assignée à Julien.

**Étapes :**
1. Thomas se connecte le 15/09/2026.
2. Consulter sa section « En retard ».
3. Examiner les données retournées.

**Résultat attendu :**
- B apparaît dans la section « En retard ».
- F n'est pas accessible à Thomas.
- Le libellé de l'actif associé à B est visible.
- Aucune information relative au risque traité n'est retournée.
- Thomas peut marquer B comme faite.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Transition « Aujourd'hui » → « En retard »

**Scénario source :** SC-07

**Données d'entrée :**
- Action A : échéance au 15/09/2026, statut TODO.
- Horloge simulée positionnée au 15/09/2026 à 23:59.

**Étapes :**
1. Consulter la première page de Thomas avant minuit.
2. Avancer l'horloge simulée au 16/09/2026 à 00:00.
3. Consulter de nouveau la première page de Thomas.
4. Consulter le tableau de bord administrateur.
5. Examiner les événements persistés de A.

**Résultat attendu :**
- A appartient initialement à la section « Aujourd'hui ».
- Après minuit, A appartient à la section « En retard ».
- Le retard est également visible côté administrateur.
- Le statut métier de A reste TODO.
- Aucun événement dédié au passage en retard n'est stocké.
- Aucun traitement planifié n'est nécessaire.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Action terminée avant ou le jour de l'échéance

**Scénario source :** SC-08

### TC-08-A — Action terminée sans retard antérieur

**Données d'entrée :**
- Action D : échéance au 15/09/2026.
- Configuration 1 : D est terminée le 14/09/2026 à 10:00.
- Configuration 2 : D est terminée le 15/09/2026 à 22:00.
- Aucune réouverture ultérieure.

**Étapes :**
1. Préparer chacune des configurations indépendamment.
2. Positionner l'horloge au 20/09/2026.
3. Consulter la liste des actions.
4. Consulter le tableau de bord administrateur.
5. Consulter l'historique de D.

**Résultat attendu :**
- D reste au statut DONE.
- D n'est pas marquée « en retard ».
- D n'apparaît dans aucune section « En retard ».
- Aucun passage en retard n'est reconstitué pour D.

**Résultat obtenu :** à remplir à l'exécution.

### TC-08-B — Action terminée avant son échéance actuelle après un retard antérieur

**Préparation :**

| Date et heure | Opération |
|---|---|
| 08/09/2026 09:00 | Création de D, assignation à Thomas, échéance initiale au 12/09/2026, statut TODO |
| 13/09/2026 00:00 | Passage en retard calculé |
| 14/09/2026 09:00 | Julien reporte l'échéance au 15/09/2026 |
| 14/09/2026 10:00 | Thomas termine D |

Le passage en retard du 13/09/2026 n'est pas persisté.

**Étapes :**
1. Positionner l'horloge au 20/09/2026.
2. Consulter les sections « En retard ».
3. Consulter l'historique de D en tant qu'administrateur.

**Résultat attendu :**
- D reste au statut DONE.
- D n'est pas actuellement en retard.
- D n'apparaît dans aucune section « En retard ».
- Le passage en retard du 13/09/2026 à 00:00 reste visible dans son historique.
- Thomas est identifié comme responsable au moment de ce passage en retard.
- Aucun passage en retard supplémentaire n'est calculé le 16/09/2026, puisque D était déjà terminée.
- Aucun événement dédié au passage en retard n'est persisté.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Action terminée après l'échéance

**Scénario source :** SC-09

### TC-09-A — Clôture après un retard nominal

**Données d'entrée :**
- Action B créée le 08/09/2026 à 09:00.
- Échéance au 14/09/2026.
- Statut initial TODO.
- Assigné : Thomas.
- Date simulée de clôture : 16/09/2026 à 10:00.

**Étapes :**
1. Vérifier que B apparaît parmi les actions en retard avant sa clôture.
2. Thomas marque B comme terminée.
3. Consulter les sections « En retard ».
4. Consulter l'historique de B.
5. Examiner les événements persistés.

**Résultat attendu :**
- B passe au statut DONE.
- B disparaît des sections « En retard ».
- B n'est plus comptabilisée parmi les actions actuellement en retard.
- Le changement de statut est enregistré le 16/09/2026 à 10:00, avec Thomas comme auteur.
- Un passage en retard calculé est visible au 15/09/2026 à 00:00.
- Thomas est identifié comme responsable du passage en retard.
- Le passage en retard est identifié comme calculé automatiquement, sans auteur utilisateur.
- Aucun événement dédié au passage en retard n'est persisté.
- Aucun e-mail n'est envoyé.

**Résultat obtenu :** à remplir à l'exécution.

### TC-09-B — Clôture après plusieurs périodes distinctes de retard

**Préparation :**

| Date et heure | Opération |
|---|---|
| 08/09/2026 09:00 | Création de B, assignation à Thomas, échéance au 14/09/2026, statut TODO |
| 15/09/2026 00:00 | Premier passage en retard calculé |
| 16/09/2026 09:00 | Julien reporte l'échéance au 20/09/2026 |
| 17/09/2026 10:00 | Julien réassigne B à Marc |
| 21/09/2026 00:00 | Deuxième passage en retard calculé |
| 22/09/2026 10:00 | Marc termine B |

Les deux passages en retard sont des informations calculées et ne sont pas persistés.

**Étapes :**
1. Exécuter les opérations métier aux dates simulées correspondantes.
2. Vérifier que le premier retard prend fin lors du report de l'échéance.
3. Vérifier que B devient de nouveau en retard le 21/09/2026.
4. Marc termine B le 22/09/2026.
5. Consulter les sections « En retard » et l'historique de B en tant qu'administrateur.
6. Examiner les événements persistés.

**Résultat attendu :**
- B passe au statut DONE.
- B ne figure plus parmi les actions actuellement en retard.
- Le premier passage en retard est reconstitué au 15/09/2026 à 00:00.
- Thomas est identifié comme responsable du premier passage en retard.
- Le deuxième passage en retard est reconstitué au 21/09/2026 à 00:00.
- Marc est identifié comme responsable du deuxième passage en retard.
- La modification d'échéance conserve les valeurs du 14/09/2026 et du 20/09/2026.
- La réassignation conserve Thomas comme ancien assigné et Marc comme nouvel assigné.
- Le changement de statut vers DONE identifie Marc comme auteur.
- Les deux passages en retard sont conservés dans l'historique après la clôture.
- Aucun événement dédié à ces passages en retard n'est persisté.
- Aucun e-mail n'est envoyé.

**Résultat obtenu :** à remplir à l'exécution.

### TC-09-C — Clôture d'une action créée avec une échéance déjà dépassée

**Préparation :**

| Date et heure | Opération |
|---|---|
| 16/09/2026 09:00 | Création d'une action assignée à Thomas, échéance au 14/09/2026, statut TODO |
| 16/09/2026 10:00 | Thomas termine l'action |

**Étapes :**
1. Créer l'action à la date simulée.
2. Vérifier son classement avant clôture.
3. Thomas la marque comme terminée.
4. Consulter son historique.

**Résultat attendu :**
- L'action est immédiatement en retard lors de sa création.
- Après sa clôture, elle disparaît des sections « En retard ».
- Le passage en retard historique est calculé au 16/09/2026 à 09:00, correspondant à sa création.
- Aucun passage en retard n'est calculé au 15/09/2026, puisque l'action n'existait pas encore.
- Thomas est identifié comme responsable du passage en retard.
- Aucun événement dédié au passage en retard n'est persisté.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Modification de l'échéance

**Scénario source :** SC-10

### Conditions communes

Chaque sous-cas utilise l'action B dans son état initial :

- création le 08/09/2026 à 09:00 ;
- échéance initiale au 14/09/2026 ;
- statut TODO ;
- assignée à Thomas ;
- passage en retard initial calculé au 15/09/2026 à 00:00.

L'horloge est positionnée au 16/09/2026 à 09:00.

Chaque sous-cas est exécuté indépendamment, après réinitialisation des données.

### TC-10-A — Report de l'échéance au jour même

**Données d'entrée :** nouvelle échéance au 16/09/2026.

**Étapes :**
1. Julien modifie l'échéance de B.
2. Consulter la première page de Thomas.
3. Consulter les sections « En retard » côté administrateur.
4. Consulter l'historique de B.

**Résultat attendu :**
- B disparaît des sections « En retard ».
- B apparaît dans la section « Aujourd'hui » de Thomas.
- Le statut reste TODO.
- L'historique enregistre l'ancienne échéance au 14/09/2026 et la nouvelle au 16/09/2026.
- Julien est identifié comme auteur de la modification.
- Le passage en retard historique du 15/09/2026 reste visible.

**Résultat obtenu :** à remplir à l'exécution.

### TC-10-B — Report de l'échéance dans les sept prochains jours

**Données d'entrée :** nouvelle échéance au 20/09/2026.

**Étapes :**
1. Julien modifie l'échéance de B.
2. Consulter la première page de Thomas.
3. Consulter les sections « En retard ».
4. Consulter l'historique de B.

**Résultat attendu :**
- B disparaît des sections « En retard ».
- B apparaît dans la section « 7 jours suivants ».
- Le statut reste TODO.
- L'historique enregistre l'ancienne et la nouvelle échéance.
- Le passage en retard historique du 15/09/2026 reste visible.

**Résultat obtenu :** à remplir à l'exécution.

### TC-10-C — Report de l'échéance à exactement sept jours

**Données d'entrée :** nouvelle échéance au 23/09/2026.

**Étapes :**
1. Julien modifie l'échéance de B.
2. Consulter la première page de Thomas.
3. Consulter l'historique de B.

**Résultat attendu :**
- B appartient à la section « 7 jours suivants ».
- B ne figure plus dans les sections « En retard ».
- La modification d'échéance est enregistrée.
- Le passage en retard historique du 15/09/2026 reste visible.

**Résultat obtenu :** à remplir à l'exécution.

### TC-10-D — Report de l'échéance au-delà des sept prochains jours

**Données d'entrée :** nouvelle échéance au 24/09/2026.

**Étapes :**
1. Julien modifie l'échéance de B.
2. Consulter la première page de Thomas.
3. Consulter sa liste complète d'actions.
4. Consulter les sections « En retard » côté administrateur.
5. Consulter l'historique de B.

**Résultat attendu :**
- B disparaît des sections « En retard ».
- B n'apparaît ni dans « Aujourd'hui » ni dans « 7 jours suivants ».
- B reste accessible dans la liste des actions de Thomas.
- B conserve son statut TODO.
- L'historique enregistre l'ancienne échéance au 14/09/2026 et la nouvelle au 24/09/2026.
- Le passage en retard historique du 15/09/2026 reste visible.

**Résultat obtenu :** à remplir à l'exécution.

### TC-10-E — Modification d'échéance maintenant le retard courant

**Données d'entrée :** nouvelle échéance au 15/09/2026.

**Étapes :**
1. Julien modifie l'échéance de B.
2. Consulter les sections « En retard ».
3. Consulter l'historique de B.
4. Examiner les événements persistés.

**Résultat attendu :**
- B reste actuellement en retard.
- B reste présente dans les sections « En retard ».
- Le nombre de jours de retard courant est recalculé à partir de la nouvelle échéance.
- Le retard courant est désormais d'un jour.
- Le passage en retard historique du 15/09/2026 à 00:00 reste visible.
- Aucun deuxième passage en retard n'est calculé le 16/09/2026, puisque B est restée continuellement en retard.
- L'historique enregistre la modification d'échéance.
- Aucun événement dédié au passage en retard n'est persisté.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Aucun envoi par e-mail

**Scénario source :** SC-11

**Données d'entrée :** opérations et événements déclenchés dans les scénarios précédents.

**Étapes :**
1. Vérifier les dépendances et la configuration de l'application.
2. Exécuter les scénarios de passage en retard, de modification d'échéance et de clôture.
3. Vérifier qu'aucune demande d'envoi d'e-mail n'est produite.
4. Consulter les notifications dans l'application.

**Résultat attendu :**
- Aucun service d'envoi d'e-mails transactionnels n'est configuré pour ces fonctionnalités.
- Aucun e-mail n'est envoyé aux administrateurs ou aux contributeurs.
- Les informations relatives aux échéances et aux retards restent visibles dans l'application.
- Le passage en retard et la clôture ne déclenchent aucun envoi d'e-mail.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Échéances à venir sur le tableau de bord administrateur

**Scénario source :** SC-12

**Données d'entrée :**
- Jeu de données de référence, date simulée : 15/09/2026 (J).
- Préparation : ajouter l'action G, TODO, assignée à Marc, échéance au 22/09/2026 (J+7).
- Préparation : ajouter l'action H, TODO, assignée à Marc, échéance au 23/09/2026 (J+8).

**Étapes :**
1. Julien ouvre son tableau de bord.
2. Examiner l'ordre des sections de suivi des échéances.
3. Examiner la section « Aujourd'hui et 7 jours suivants ».
4. Consulter la liste des actions.

**Résultat attendu :**
- Dans les sections de suivi des échéances, les actions en retard B et F sont présentées avant les échéances proches.
- La section « Aujourd'hui et 7 jours suivants » contient A (J), C, E et G (J+7).
- Il n'existe pas de section « Aujourd'hui » séparée pour l'administrateur.
- Chaque action indique son libellé, son actif, son responsable, son statut et son échéance.
- D, terminée, n'apparaît dans aucune section d'échéances.
- H (J+8) n'apparaît pas dans la section des échéances à venir, mais reste accessible dans la liste des actions.
- Le classement de A, C, E et G est cohérent avec celui de la première page des contributeurs concernés.

**Sous-cas complémentaire CR-04/Q72 (V1) :** créer une demande en attente sur une action autorisée d'un contributeur, par exemple A. Ouvrir le tableau de bord. La section des demandes précède les retards, qui précèdent les échéances J à J+7. Les mêmes actions et les mêmes compteurs figurent dans les sections d'échéances qu'en l'absence de demande. Traiter la demande puis actualiser : l'état vide compact ne modifie pas ces résultats.

**Résultat obtenu :** à remplir à l'exécution.
