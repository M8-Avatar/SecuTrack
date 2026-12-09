# CASE-ACTION-03 — Historique in-situ des actions

**Spec couverte :** SPEC-ACTION-03
**Exigences :** REQ-006, REQ-015, REQ-018, REQ-102, REQ-023, REQ-024
**Version :** 2.4

## Conditions d'exécution

Toutes les dates et heures du jeu d'essai sont exprimées dans le fuseau horaire Indian/Reunion.

L'horloge est simulée pour les tests de reconstitution des retards.

Chaque test utilise un jeu de données réinitialisé ou un jeu de données spécifique explicitement décrit.

Les événements persistés sont distingués des événements calculés. Le passage en retard ne possède pas de document dédié dans MongoDB.

Les contrôles de confidentialité sont réalisés dans l'interface et au niveau des données retournées par l'API.

## Jeu de données de référence

### Utilisateurs

| Utilisateur | Rôle | Compte |
|---|---|---|
| Julien | ADMIN | Actif |
| Thomas | CONTRIBUTOR | Actif |
| Marc | CONTRIBUTOR | Actif |

Marc est un contributeur fictif ajouté pour vérifier le cloisonnement et la réassignation entre deux contributeurs.

### Action de référence

- Identifiant : A.
- Libellé : Vérifier les sauvegardes.
- Actif concerné : PC accueil.
- Risque traité : RIS-01 — Perte de données du poste.
- Date de création : 10/09/2026 à 09:00.
- Statut initial : TODO.
- Assigné initial : Thomas.
- Échéance initiale : 14/09/2026.

À l'issue des événements du jeu de données, l'action A est assignée à Marc, au statut DONE, avec une échéance au 20/09/2026.

Une seconde action B, assignée à Thomas, possède son propre historique distinct. Elle permet de vérifier que Marc ne peut pas consulter les historiques des autres utilisateurs.

Les informations relatives au risque traité servent uniquement à la préparation des données et aux vérifications côté administrateur. Elles ne doivent jamais être transmises aux contributeurs.

### Historique de référence

| ID | Date et heure | Événement | Auteur | Assigné en vigueur | Échéance en vigueur |
|---|---|---|---|---|---|
| E1 | 10/09/2026 09:00 | Création et assignation initiale | Julien | Thomas | 14/09/2026 |
| E3 | 15/09/2026 00:00 | Passage en retard calculé | Système | Thomas | 14/09/2026 |
| E4 | 16/09/2026 09:00 | Réassignation | Julien | Thomas vers Marc | 14/09/2026 |
| E5 | 16/09/2026 10:00 | Modification d'échéance | Julien | Marc | 14/09 vers 20/09/2026 |
| E6 | 17/09/2026 14:00 | Commentaire | Marc | Marc | 20/09/2026 |
| E7 | 18/09/2026 11:00 | Changement de statut TODO vers DONE | Marc | Marc | 20/09/2026 |

Contenu du commentaire E6 : « Sauvegarde vérifiée ».

L'événement E2 de l'ancien jeu d'essai est fusionné avec E1. Les autres identifiants sont conservés.

Le jeu de données contient :
- cinq événements persistés dans MongoDB : E1, E4, E5, E6 et E7 ;
- un événement calculé : E3.

## TC-01 — Affichage de l'historique dans le détail d'une tâche

**Scénario source :** SC-01.

**Données d'entrée :**
- Action A.
- Historique de référence.
- Julien authentifié en tant qu'administrateur.
- Consultation le 20/09/2026.

**Étapes :** Julien ouvre le détail de A.

**Résultat attendu :**
- L'historique est affiché sous forme de liste chronologique dans le détail de A.
- Les événements persistés indiquent leur auteur, leur opération et leur date.
- E3 est identifié comme un passage en retard calculé automatiquement.
- E3 ne présente pas d'utilisateur comme auteur.

**Sous-cas complémentaire (jeu réinitialisé) :** créer un commentaire sollicitant sur A avec son contributeur actuellement autorisé, puis traiter la demande comme Julien. Vérifier la persistance des événements effectifs et des références aux sollicitations dès V1. Rejouer le traitement déjà effectué ou une commande obsolète : aucun événement de réussite supplémentaire, ni modification de l'auteur/date du traitement. Les événements de référence et les règles de chronologie restent inchangés. Pour REQ-024 (V1.1, avançable en V1), contrôler la restitution de l'auteur et de la date du traitement dans le détail, à partir des données collectées en V1.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Contenu et chronologie de l'historique

**Scénario source :** SC-02.

**Données d'entrée :** historique de référence.

**Étapes :**
1. Julien consulte l'historique de A.
2. Vérifier l'ordre des événements affichés.
3. Vérifier le contenu des événements persistés dans MongoDB.

**Résultat attendu :**
- Six entrées sont affichées dans l'ordre E1, E3, E4, E5, E6, E7.
- Cinq événements sont persistés dans MongoDB.
- E1 contient l'assigné initial, l'échéance initiale et le statut initial.
- E4 contient l'ancien et le nouvel assigné.
- E5 contient l'ancienne et la nouvelle échéance.
- E6 contient le commentaire.
- E7 contient l'ancien et le nouveau statut.
- Aucun événement de passage en retard n'est persisté.
- Aucun événement de complétion supplémentaire ne duplique E7.
- La création et l'assignation initiale ne sont pas représentées par deux événements distincts.

**Sous-cas complémentaire (jeu réinitialisé) :** créer un commentaire sollicitant sur A avec son contributeur actuellement autorisé, puis traiter la demande comme Julien. Vérifier la persistance des événements effectifs et des références aux sollicitations dès V1. Rejouer le traitement déjà effectué ou une commande obsolète : aucun événement de réussite supplémentaire, ni modification de l'auteur/date du traitement. Les événements de référence et les règles de chronologie restent inchangés. Pour REQ-024 (V1.1, avançable en V1), contrôler la restitution de l'auteur et de la date du traitement dans le détail, à partir des données collectées en V1.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Consultation de l'historique par le contributeur assigné

**Scénario source :** SC-03.
**Version de validation :** ultérieure (REQ-018). Ce test n'est pas exigé pour la V1.

**Données d'entrée :**
- A actuellement assignée à Marc.
- Historique de référence.
- B assignée à Thomas.

**Étapes :**
1. Marc ouvre le détail de A.
2. Consulter son historique.
3. Examiner les données retournées par l'API.
4. Vérifier notamment les informations présentes dans E1.

**Résultat attendu :**
- Marc peut consulter les événements autorisés de A.
- Il peut consulter E1 et E3, antérieurs à son assignation.
- Il peut consulter la réassignation E4.
- Il peut consulter la modification d'échéance E5, son propre commentaire E6 et le changement de statut E7.
- Le libellé PC accueil est visible comme contexte de la tâche.
- E1 n'affiche ni RIS-01 ni le libellé « Perte de données du poste ».
- Aucune information relative au risque traité n'est présente dans les autres événements affichés.
- Les données retournées par l'API ne contiennent ni identifiant, ni libellé, ni description, ni évaluation du risque traité.
- Aucun document brut du journal n'est transmis à Marc.
- Aucun historique de B n'est accessible.

**Sous-cas de confidentialité :** après ajout d'une sollicitation et traitement administratif, vérifier que ni l'événement administratif de traitement ni ses métadonnées ne sont retournés au contributeur, même après livraison de REQ-018. Le commentaire partagé reste consultable si l'accès est valide.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Refus d'accès à un historique non autorisé

**Scénario source :** SC-04.

### TC-04-A — Accès à l'historique d'un autre contributeur

**Version de validation :** V1 et suivantes.

**Données d'entrée :**
- A assignée à Marc.
- Thomas authentifié en tant que contributeur actif.

**Étapes :** Thomas adresse directement à l'API une demande de consultation de l'historique de A.

**Résultat attendu :**
- L'accès est refusé.
- Aucun contenu de A ni de son historique n'est retourné.
- Le fait que Thomas ait été précédemment assigné à A ne lui donne aucun droit de consultation.

**Résultat obtenu :** à remplir à l'exécution.

### TC-04-B — Accès après désactivation du compte

**Version de validation :** V1.

**Données d'entrée :**
- Thomas possède un compte actif et une session authentifiée.
- B est assignée à Thomas.

**Étapes :**
1. Vérifier que Thomas peut initialement consulter le détail de B.
2. Désactiver le compte de Thomas.
3. Réutiliser sa session existante pour demander le détail de B, puis l'historique de B.
4. Tenter une nouvelle connexion.

**Résultat attendu :**
- La session précédemment ouverte ne permet plus d'accéder à aucune ressource protégée.
- Aucun contenu de B ni de son historique n'est retourné.
- La nouvelle connexion est refusée.

**Résultat obtenu :** à remplir à l'exécution.

### TC-04-C — Perte de la consultation de l'historique après désactivation

**Version de validation :** ultérieure (consultation du journal par le contributeur, REQ-018).

**Données d'entrée :**
- Thomas possède un compte actif et une session authentifiée.
- B est assignée à Thomas.

**Étapes :**
1. Vérifier que Thomas peut initialement consulter l'historique autorisé de B.
2. Désactiver le compte de Thomas.
3. Réutiliser sa session existante pour demander l'historique de B.

**Résultat attendu :**
- Thomas perd immédiatement l'accès à l'historique de B.
- Aucun événement de l'historique de B n'est retourné.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Calcul du passage en retard

**Scénario source :** SC-05.

### TC-05-A — Action active après son échéance

**Données d'entrée :**
- Action créée le 10/09/2026 à 09:00.
- Échéance : 14/09/2026.
- Statut : TODO.
- Assigné : Thomas.
- Consultation le 20/09/2026.

**Étapes :** consulter l'historique de l'action et les documents persistés.

**Résultat attendu :**
- Un passage en retard est affiché au 15/09/2026 à 00:00.
- Thomas est indiqué comme responsable à cet instant.
- Le passage en retard est identifié comme calculé automatiquement.
- Aucun document dédié au retard n'est présent dans MongoDB.

**Résultat obtenu :** à remplir à l'exécution.

### TC-05-B — Action terminée avant son échéance

**Données d'entrée :**
- Action créée le 10/09/2026.
- Échéance : 14/09/2026.
- Changement de statut vers DONE le 13/09/2026.
- Consultation le 20/09/2026.

**Étapes :** consulter l'historique de l'action.

**Résultat attendu :**
- Aucun passage en retard n'est affiché.
- Le changement de statut vers DONE est présent.
- Aucun document de passage en retard n'est présent dans MongoDB.

**Résultat obtenu :** à remplir à l'exécution.

### TC-05-C — Action terminée le jour de son échéance

**Données d'entrée :**
- Échéance : 14/09/2026.
- Changement de statut vers DONE le 14/09/2026 à 22:00.
- Consultation le 20/09/2026.

**Étapes :** consulter l'historique de l'action.

**Résultat attendu :**
- Aucun passage en retard n'est affiché.
- Le changement de statut vers DONE est présent.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Reconstitution du retard après modification d'échéance

**Scénario source :** SC-06.

**Données d'entrée :**
- Historique de référence.
- Consultation le 18/09/2026 à 12:00.

**Étapes :**
1. Consulter l'historique de A.
2. Vérifier en base les données de l'événement E5.
3. Vérifier l'état actuel de l'action.

**Résultat attendu :**
- E3 indique un passage en retard le 15/09/2026, correspondant à l'échéance initiale du 14/09/2026.
- E5 indique que l'échéance a été modifiée du 14/09/2026 au 20/09/2026 le 16/09/2026 à 10:00.
- Le document MongoDB E5 contient les deux dates sous une forme exploitable par la logique métier.
- E3 reste présent dans l'historique malgré la modification d'échéance.
- L'action est actuellement terminée et n'est pas classée en retard.
- Aucun document dédié à E3 n'est présent dans MongoDB.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Trace de réassignation visible dans l'historique

**Scénario source :** SC-07.

**Données d'entrée :** historique de référence.

**Étapes :**
1. Julien consulte l'historique de A.
2. Marc consulte les événements autorisés de cette même action (étape de version ultérieure, REQ-018 ; non exigée pour la V1).
3. Vérifier le document persisté E4.

**Résultat attendu :**
- E4 indique que Julien a réassigné l'action de Thomas à Marc le 16/09/2026 à 09:00.
- L'ancien et le nouvel assigné sont conservés dans le document persisté.
- L'événement E4 est distinct des autres événements.
- Les événements antérieurs à E4 restent inchangés.
- Version ultérieure uniquement : Marc consulte les événements autorisés, et aucune information relative au risque traité ne lui est transmise.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Conservation du responsable historique

**Scénario source :** SC-08.

**Données d'entrée :** historique de référence.

**Étapes :** consulter E3 et E4 dans l'historique de A.

**Résultat attendu :**
- E3 indique Thomas comme responsable de l'action le 15/09/2026 à 00:00.
- E3 est identifié comme calculé automatiquement, sans auteur utilisateur.
- E4 indique Julien comme auteur de la réassignation.
- Marc n'est pas présenté comme responsable de E3.
- E4 ne réécrit pas les informations historiques antérieures.
- Aucun document dédié au passage en retard n'est persisté.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Aucun envoi par e-mail

**Scénario source :** SC-09.

**Données d'entrée :** opérations métier générant des événements d'historique.

**Étapes :**
1. Effectuer une création, un changement de statut, une modification d'échéance et une réassignation.
2. Vérifier les événements produits.
3. Vérifier qu'aucune demande d'envoi d'e-mail n'est générée.

**Résultat attendu :**
- Les événements métier attendus sont enregistrés.
- Aucun e-mail n'est envoyé.
- Les informations relatives à l'historique restent accessibles uniquement dans l'application.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Historique en lecture seule

**Scénario source :** SC-10.

**Données d'entrée :** action A possédant les cinq événements persistés E1, E4, E5, E6 et E7.

**Étapes :**
1. Enregistrer l'état initial des cinq documents persistés.
2. Julien consulte l'historique.
3. Marc consulte l'historique autorisé de sa tâche.
4. Vérifier l'absence de mécanisme applicatif d'édition ou de suppression individuelle.
5. Vérifier qu'aucune opération serveur accessible à ces utilisateurs ne permet de modifier ou de supprimer individuellement un événement.
6. Relire les documents persistés dans MongoDB.

**Résultat attendu :**
- Aucun mécanisme applicatif d'édition ou de suppression individuelle n'est accessible.
- Les demandes non autorisées sont refusées ou ne correspondent à aucune opération disponible.
- Les cinq documents MongoDB restent identiques à leur état initial.
- Les événements calculés ne peuvent pas être modifiés indépendamment des données métier dont ils découlent.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Action créée avec une échéance déjà dépassée

**Scénario source :** SC-05 et cas limites.

**Données d'entrée :**
- Création le 16/09/2026 à 10:00.
- Échéance : 14/09/2026.
- Statut initial : TODO.
- Assigné : Thomas.

**Étapes :** consulter l'historique immédiatement après la création.

**Résultat attendu :**
- L'action est immédiatement en retard.
- Le passage en retard est calculé au 16/09/2026 à 10:00.
- Aucun passage en retard n'est affiché à une date antérieure à la création.
- Aucun document dédié au retard n'est persisté.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Réouverture après l'échéance

**Scénario source :** SC-05 et cas limites.

**Données d'entrée :**
- Création le 10/09/2026.
- Échéance : 14/09/2026.
- Action terminée le 13/09/2026.
- Réouverture vers TODO par Julien le 17/09/2026 à 09:00.

**Étapes :** consulter l'historique après la réouverture.

**Résultat attendu :**
- Aucun retard n'est affiché au 15/09/2026, l'action étant alors terminée.
- Un passage en retard est calculé le 17/09/2026 à 09:00.
- L'événement de réouverture indique l'ancien statut DONE, le nouveau statut TODO et Julien comme auteur.
- Aucun document dédié au passage en retard n'est persisté.

**Résultat obtenu :** à remplir à l'exécution.

## TC-13 — Modifications successives d'échéance

**Scénario source :** SC-06 et cas limites.

**Données d'entrée :**
- Action active créée le 10/09/2026.
- Échéance initiale : 14/09/2026.
- Première modification le 16/09/2026 à 10:00 vers le 20/09/2026.
- Deuxième modification le 22/09/2026 à 10:00 vers le 30/09/2026.
- Consultation le 23/09/2026.

**Étapes :** consulter l'historique et vérifier les documents de modification d'échéance.

**Résultat attendu :**
- Un premier passage en retard est affiché le 15/09/2026.
- Un deuxième passage en retard est affiché le 21/09/2026.
- Les deux modifications d'échéance sont présentes.
- Chaque événement persisté contient l'ancienne et la nouvelle échéance.
- Aucun retard supplémentaire fictif n'est affiché.
- L'action n'est actuellement pas en retard.
- Aucun document dédié aux passages en retard n'est persisté.

**Résultat obtenu :** à remplir à l'exécution.

## TC-14 — Modification d'échéance pendant un retard continu

**Scénario source :** SC-06 et cas limites.

**Données d'entrée :**
- Action active créée le 10/09/2026.
- Échéance initiale : 14/09/2026.
- Modification de l'échéance le 18/09/2026 vers le 16/09/2026.
- Consultation le 20/09/2026.

**Étapes :** consulter l'historique.

**Résultat attendu :**
- Le passage en retard du 15/09/2026 est conservé.
- La modification d'échéance est visible.
- L'action reste continuellement en retard.
- Aucun deuxième passage en retard n'est calculé lors de la modification.
- Aucun événement dédié au passage en retard n'est persisté.

**Résultat obtenu :** à remplir à l'exécution.

## TC-15 — Transmission des commentaires lors d'une réassignation

**Scénario source :** SPEC-ACTION-04, SC-04 ; QO-ACTION-03-01 fermée (CR-03/Q62, CR-03/Q66).

**Données d'entrée :**
- Action A actuellement assignée à Marc.
- Commentaire partagé ajouté par Thomas avant la réassignation.
- Commentaire partagé ajouté par Julien.
- Commentaire réservé au bureau ajouté par Julien.
- Commentaire ajouté par Marc.

**Étapes :**
1. Julien consulte les commentaires et l'historique de A.
2. Marc consulte les commentaires de A.
3. Examiner les données retournées par l'API à Marc.

**Résultat attendu :**
- Julien peut consulter les quatre commentaires.
- Marc peut consulter le commentaire de Thomas, le commentaire partagé de Julien et son propre commentaire.
- Le commentaire réservé au bureau n'est pas transmis à Marc, ni son contenu, ni son identifiant, ni aucune métadonnée révélant son existence.
- Aucun contenu relatif aux risques ou aux points faibles du club n'est retourné.

**Résultat obtenu :** à remplir à l'exécution.
