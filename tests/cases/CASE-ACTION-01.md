# CASE-ACTION-01 — Création, assignation et gestion des actions

**Spec couverte :** SPEC-ACTION-01
**Exigences :** REQ-004, REQ-005, REQ-015, REQ-102
**Version :** 2.3

## Conditions d'exécution

La date de référence est fixée au 15 septembre 2026 à 09:00, dans le fuseau horaire Indian/Reunion.

L'horloge est simulée afin que les résultats ne dépendent pas de la date réelle d'exécution.

Chaque test repart d'un jeu de données réinitialisé. Les modifications effectuées pendant un test ne doivent pas influencer les tests suivants.

Les contrôles d'autorisation sont réalisés au niveau de l'API, en complément des vérifications effectuées dans l'interface.

## Jeu de données de référence

### Utilisateurs

| Utilisateur | Rôle | Compte |
|---|---|---|
| Julien | ADMIN | Actif |
| Thomas | CONTRIBUTOR | Actif |
| Marc | CONTRIBUTOR | Actif |

Marc est un contributeur fictif ajouté au jeu d'essai afin de vérifier le cloisonnement entre deux utilisateurs possédant le même rôle.

### Actifs et risques

| Actif | Libellé de l'actif | Risque associé | Libellé du risque |
|---|---|---|---|
| AST-01 | PC accueil | RIS-01 | Perte de données du poste |
| AST-02 | Local | RIS-02 | Accès non autorisé au local |

Les identifiants RIS-01 et RIS-02 sont propres au jeu d'essai. Ils ne correspondent pas aux identifiants des règles métier du cahier des charges.

Les informations relatives aux risques sont utilisées pour préparer les données et vérifier les résultats côté administrateur. Elles ne doivent jamais être transmises aux contributeurs.

### Actions

| ID | Libellé | Risque traité | Échéance | Statut | Assigné |
|---|---|---|---|---|---|
| A | Vérifier les sauvegardes | RIS-01 | 15/09/2026 | TODO | Thomas |
| B | Mettre à jour l'antivirus | RIS-01 | 20/09/2026 | TODO | Thomas |
| C | Contrôler les accès au local | RIS-02 | 15/09/2026 | TODO | Marc |
| D | Remplacer le disque | RIS-01 | 10/10/2026 | IN_PROGRESS | Thomas |
| E | Vérifier l'onduleur | RIS-01 | 12/09/2026 | DONE | Thomas |

## TC-01 — Création d'une action par un administrateur

**Scénario source :** SC-01.

**Données d'entrée :**
- Julien authentifié en tant qu'administrateur.
- Libellé : « Vérifier les sauvegardes ».
- Risque traité : RIS-01.
- Échéance : 15/09/2026.
- Assigné : Thomas.

**Préparation :** l'action A n'est pas encore présente dans le jeu de données utilisé pour ce test.

**Étapes :**
1. Julien crée l'action.
2. Consulter la liste des actions administrateur.
3. Se connecter avec le compte de Thomas.
4. Consulter sa première page et le détail de l'action.
5. Vérifier les données retournées par l'API.
6. Consulter l'historique de l'action.

**Résultat attendu :**
- L'action est créée au statut TODO.
- Son risque traité est RIS-01.
- La vue administrateur affiche le risque traité et l'actif PC accueil.
- Thomas voit l'action dans sa liste et dans la section « Aujourd'hui ».
- Thomas voit le libellé PC accueil, sans identifiant, libellé, description ni évaluation du risque.
- Les données retournées par l'API au contributeur ne contiennent aucune information relative au risque.
- L'historique contient un événement de création et d'assignation initiale avec Julien comme auteur et la date de création.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Affichage restreint pour le contributeur

**Scénario source :** SC-02.

**Données d'entrée :** jeu de données de référence.

**Étapes :**
1. Se connecter avec le compte de Thomas.
2. Consulter sa première page.
3. Consulter sa liste complète d'actions.
4. Ouvrir le détail des actions A et D.
5. Examiner les données retournées par l'API.

**Résultat attendu :**
- A apparaît dans la section « Aujourd'hui ».
- B apparaît dans la section « 7 jours suivants ».
- D est accessible dans la liste des actions, mais pas dans les sections d'échéances de la première page.
- E est identifiable comme terminée dans la liste et n'apparaît pas dans les sections d'échéances.
- C n'est visible ni dans la première page ni dans la liste des actions de Thomas.
- L'action C est pourtant active et possède la même échéance que A : son absence résulte du cloisonnement, non de son statut ou de son échéance.
- Les actions affichent le libellé de leur actif concerné.
- Aucune information relative aux risques traités n'est visible ni retournée par l'API.
- Thomas peut commencer, interrompre ou terminer ses actions selon les transitions autorisées.
- Il peut consulter et ajouter des commentaires selon les règles de SPEC-ACTION-04.
- Il ne dispose pas de mécanisme permettant de modifier le contenu de ses tâches.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Le contributeur coche une action

**Scénario source :** SC-03.

**Données d'entrée :**
- A : TODO, assignée à Thomas.
- D : IN_PROGRESS, assignée à Thomas.

**Étapes :**
1. Thomas coche l'action A.
2. Thomas coche l'action D.
3. Consulter sa première page, sa liste d'actions et les historiques concernés.

**Résultat attendu :**
- A passe de TODO à DONE.
- D passe de IN_PROGRESS à DONE.
- A disparaît de la section « Aujourd'hui ».
- A et D restent identifiables comme terminées dans la liste des actions.
- Chaque historique contient un événement de changement de statut indiquant l'ancien statut, le nouveau statut, Thomas comme auteur et la date de l'opération.
- La date et l'heure effectives de clôture de A et de D sont conservées.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Modification du statut par un administrateur

**Scénario source :** SC-04.

**Données d'entrée :** une action assignée à Thomas, initialement au statut TODO.

**Étapes :** vérifier successivement les transitions suivantes, en utilisant des données réinitialisées ou préparées pour chaque transition.

| Ancien statut | Nouveau statut | Résultat attendu |
|---|---|---|
| TODO | IN_PROGRESS | Autorisé |
| TODO | DONE | Autorisé |
| IN_PROGRESS | TODO | Autorisé |
| IN_PROGRESS | DONE | Autorisé |
| DONE | TODO | Autorisé |
| DONE | IN_PROGRESS | Autorisé |

**Résultat attendu :**
- Chaque transition est autorisée pour Julien.
- Le nouveau statut est enregistré.
- Les actions aux statuts TODO et IN_PROGRESS sont considérées comme actives.
- Les actions au statut DONE sont considérées comme terminées.
- Le classement dans les sections d'échéances est recalculé.
- Chaque changement effectif génère un événement d'historique contenant l'ancien statut, le nouveau statut, Julien comme auteur et la date.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Ajout d'un commentaire par le contributeur

**Scénario source :** SC-05.

**Données d'entrée :**
- Action A assignée à Thomas.
- Commentaire : « fait, mais le disque est presque plein ».

**Étapes :**
1. Thomas ouvre le détail de A.
2. Il ajoute le commentaire.
3. Consulter le détail et l'historique de A.

**Résultat attendu :**
- Le commentaire est enregistré.
- Son auteur est Thomas.
- Sa date d'ajout est conservée.
- Le commentaire est enregistré comme partagé et visible selon les règles de SPEC-ACTION-04.
- Un événement d'ajout de commentaire est présent dans l'historique.
- Le statut et le contenu de l'action restent inchangés.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Refus des opérations non autorisées du contributeur

**Scénario source :** SC-06.

**Données d'entrée :**
- Thomas authentifié en tant que contributeur.
- A assignée à Thomas.
- C assignée à Marc.

**Étapes :** envoyer directement à l'API les demandes suivantes, indépendamment des restrictions de l'interface.

| Opération demandée | Action | Résultat attendu |
|---|---|---|
| Modifier le libellé | A | Refus |
| Modifier le risque traité | A | Refus |
| Modifier directement l'actif associé | A | Refus |
| Modifier l'échéance | A | Refus |
| Modifier l'assigné | A | Refus |
| Rouvrir une action terminée vers TODO | E | Refus |
| Rouvrir une action terminée vers IN_PROGRESS | E | Refus |
| Consulter le détail | C | Refus |
| Modifier le statut | C | Refus |
| Ajouter un commentaire | C | Refus |

**Résultat attendu :**
- Toutes les opérations non autorisées sont refusées côté serveur.
- Les données des actions concernées restent inchangées.
- Aucune donnée relative à l'action C n'est retournée à Thomas.
- Aucun événement métier de modification n'est ajouté aux historiques concernés.

Les refus de transition appliquent la règle validée en CR-03/Q60 : seule la réouverture d'une action terminée est refusée au contributeur. Les transitions TODO → IN_PROGRESS et IN_PROGRESS → TODO sont autorisées (TC-12).

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Réassignation d'une action active par un administrateur

**Scénario source :** SC-07.

**Données d'entrée :**
- A assignée à Thomas.
- Marc possède un compte actif.

**Étapes :**
1. Julien réassigne A à Marc.
2. Consulter l'action en tant qu'administrateur.
3. Se connecter avec le compte de Marc.
4. Consulter sa première page et le détail de A.
5. Se connecter avec le compte de Thomas.
6. Vérifier que Thomas ne peut plus consulter A ni son historique.

**Résultat attendu :**
- L'assigné de A devient Marc.
- Le libellé, le risque traité, le statut et l'échéance restent inchangés.
- L'historique contient un événement de réassignation avec Julien comme auteur, la date, Thomas comme ancien assigné et Marc comme nouvel assigné.
- A apparaît dans la section « Aujourd'hui » de Marc.
- Marc voit le libellé PC accueil, sans information relative au risque traité.
- A n'apparaît plus dans les actions de Thomas.
- Toute tentative d'accès direct de Thomas à A ou à son historique est refusée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Réassignation des actions actives d'un bénévole sortant

**Scénario source :** SC-08.

**Données d'entrée :**
- Thomas possède les actions actives A, B et D.
- Thomas possède également l'action E, terminée.
- Marc possède un compte actif.

**Étapes :**
1. Julien choisit Marc comme nouvel assigné des actions actives de Thomas.
2. Effectuer les réassignations.
3. Vérifier les actions et leurs historiques.

**Résultat attendu :**
- A, B et D sont réassignées à Marc.
- Leurs libellés, risques traités, échéances et statuts restent inchangés.
- Chaque action possède un événement de réassignation distinct.
- La trace de Thomas comme ancien assigné est conservée pour chacune.
- E reste au statut DONE et demeure assignée à Thomas.
- L'historique de E reste inchangé.
- C, déjà assignée à Marc, reste inchangée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Aucun envoi par e-mail

**Scénario source :** SC-09.

**Données d'entrée :** opérations de création, de changement de statut, d'ajout de commentaire et de réassignation.

**Étapes :**
1. Exécuter les opérations concernées.
2. Vérifier qu'aucune demande d'envoi d'e-mail n'est produite.
3. Vérifier l'absence de service d'envoi d'e-mails configuré pour ces opérations.

**Résultat attendu :**
- Aucun e-mail n'est envoyé.
- Les notifications relatives aux actions restent internes à l'application.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Création avec des données obligatoires manquantes

**Scénario source :** SC-01 et définitions.

**Données d'entrée :** quatre demandes de création d'action, chacune présentant un champ obligatoire manquant.

| Champ manquant | Résultat attendu |
|---|---|
| Libellé | Refus |
| Risque traité | Refus |
| Échéance | Refus |
| Assigné | Refus |

**Étapes :** Julien soumet chaque demande de création.

**Résultat attendu :**
- Chaque création est refusée.
- Aucune action invalide n'est créée.
- Aucun événement métier de création réussie n'est présenté dans un historique.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Assignation ou réassignation vers un utilisateur désactivé

**Scénario source :** SC-01, SC-07 et cas limites.

**Données d'entrée :**
- Julien authentifié en tant qu'administrateur.
- Marc possède un compte désactivé.
- A est assignée à Thomas.

**Étapes :**
1. Tenter de créer une action assignée à Marc.
2. Tenter de réassigner A à Marc.

**Résultat attendu :**
- Les deux opérations sont refusées.
- Aucune nouvelle action n'est assignée à Marc.
- A reste assignée à Thomas.
- Aucun événement métier de réassignation réussie n'est ajouté à l'historique de A.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Avancement et interruption par le contributeur

**Scénario source :** SC-10.

**Données d'entrée :**
- A : TODO, assignée à Thomas.

**Étapes :**
1. Thomas indique avoir commencé l'action A.
2. Vérifier le statut de A et son historique.
3. Thomas indique avoir interrompu son travail, sans laisser de commentaire.
4. Vérifier le statut de A, son historique et son classement sur sa première page.

**Résultat attendu :**
- A passe de TODO à IN_PROGRESS, puis de IN_PROGRESS à TODO.
- Les deux transitions sont acceptées sans commentaire.
- L'historique contient deux événements de changement de statut effectifs, avec Thomas comme auteur.
- Le classement de A selon son échéance est recalculé.
- Aucune date de clôture n'est enregistrée.

**Résultat obtenu :** à remplir à l'exécution.
