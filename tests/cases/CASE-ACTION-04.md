# CASE-ACTION-04 — Commentaires de suivi et confidentialité

**Spec couverte :** SPEC-ACTION-04
**Exigences :** REQ-021, REQ-023, REQ-024
**Version :** 2.4
**Version cible :** V1 (REQ-021, REQ-023) ; V1.1 (REQ-024, avançable en V1)

## Jeu de données de référence

- Julien : administrateur actif.
- Pierre : administrateur actif.
- Thomas : contributeur actif.
- Marc : contributeur actif.
- Action A : assignée à Thomas, statut TODO.
- Action B : assignée à Marc, statut TODO.

Les deux actions sont associées à des actifs et risques fictifs.

Chaque test repart d'un jeu de données réinitialisé.

## TC-01 — Commentaire partagé par défaut

**Scénario source :** SC-01.

**Étapes :**
1. Julien ouvre A.
2. Vérifier l'état initial de la case « Réservé au bureau ».
3. Ajouter le commentaire « Commencer par le PC de l'accueil ».
4. Thomas consulte A.

**Résultat attendu :**
- La case est décochée par défaut.
- Le commentaire est enregistré comme partagé.
- Thomas, Julien et Pierre peuvent le consulter.
- L'auteur et la date sont conservés.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Commentaire réservé au bureau

**Scénario source :** SC-02.

**Étapes :**
1. Julien ajoute un commentaire de test réservé au bureau.
2. Pierre consulte A.
3. Thomas consulte A.
4. Examiner les réponses de l'API retournées à Thomas.

**Résultat attendu :**
- Julien et Pierre peuvent lire le commentaire.
- Thomas ne peut pas le consulter.
- Son contenu et ses métadonnées ne sont pas retournés.
- Les compteurs et aperçus éventuels ne révèlent pas
  l'existence du commentaire réservé.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Commentaire d'un contributeur

**Scénario source :** SC-03.

**Étapes :**
1. Thomas ajoute un commentaire sur A.
2. Vérifier sa visibilité.
3. Thomas tente de créer directement par l'API un commentaire
   avec une visibilité réservée au bureau.

**Résultat attendu :**
- Le premier commentaire est partagé.
- Aucune option administrative de visibilité n'est proposée.
- La requête falsifiée est refusée.
- Aucun commentaire réservé n'est créé par Thomas.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Transmission lors d'une réassignation

**Scénario source :** SC-04.

**Préparation :**
- Commentaire C1 : partagé, rédigé par Thomas.
- Commentaire C2 : partagé, rédigé par Julien.
- Commentaire C3 : réservé au bureau, rédigé par Julien.

**Étapes :**
1. Julien réassigne A à Marc.
2. Marc consulte les commentaires de A.
3. Thomas tente de consulter A avec sa session précédente.
4. Julien consulte les commentaires de A.

**Résultat attendu :**
- Marc peut consulter C1 et C2.
- Marc ne reçoit aucune donnée concernant C3.
- Thomas ne peut plus consulter A ni ses commentaires.
- Julien peut consulter C1, C2 et C3.
- Les auteurs, dates et visibilités restent inchangés.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Disponibilité dès la V1

**Scénario source :** SC-05.

**Préparation :** la consultation détaillée du journal
par les contributeurs n'est pas disponible.

**Étapes :**
1. Thomas consulte A.
2. Il consulte les commentaires partagés existants.
3. Il ajoute un commentaire.
4. Il tente d'accéder au journal administratif.

**Résultat attendu :**
- Les commentaires sont consultables et peuvent être ajoutés.
- Le journal administratif n'est pas accessible.
- Le parcours de suivi ne dépend pas de la livraison
  de l'historique détaillé contributeur.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Signalement après clôture

**Scénario source :** SC-06.

**Étapes :**
1. Thomas termine A.
2. Il ajoute le commentaire « Clôture effectuée par erreur ».
3. Vérifier le statut de A et son historique.
4. Julien consulte la tâche.

**Résultat attendu :**
- Le commentaire est enregistré.
- Julien peut le consulter.
- A reste au statut DONE.
- Aucune réouverture automatique n'est effectuée.
- La date de clôture reste inchangée.

**Sous-cas complémentaire :** le commentaire ordinaire de TC-06 est ajouté avec la case décochée et ne crée pas de demande. Thomas ajoute ensuite un commentaire non vide en cochant la case : une demande apparaît pour les administrateurs, tandis que A reste DONE et sa date de clôture reste inchangée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Accès direct non autorisé

**Scénario source :** SC-07.

Tester les situations suivantes indépendamment :

- Thomas demande les commentaires de B.
- Thomas demande directement un commentaire réservé au bureau.
- Thomas est désactivé et réutilise une ancienne session.
- A est réassignée à Marc et Thomas réutilise son ancienne session.
- Le compte de Thomas est réactivé sans nouvelle autorisation
  sur ses anciennes tâches.

**Résultat attendu :**
- Tous les accès non autorisés sont refusés côté serveur.
- Aucun contenu non autorisé n'est retourné.
- La réactivation ne restaure pas automatiquement
  les accès aux anciennes tâches.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Impression sans commentaires

**Scénario source :** SC-08.

**Préparation :** A possède au moins un commentaire partagé
et un commentaire réservé au bureau.

**Étapes :**
1. Julien ouvre la présentation imprimable de la liste.
2. Examiner son contenu et l'aperçu du navigateur.
3. Vérifier le document imprimé ou enregistré par le navigateur.

**Résultat attendu :**
- Aucun commentaire partagé n'est imprimé.
- Aucun commentaire réservé au bureau n'est imprimé.
- Les informations autorisées de la tâche restent lisibles.

**Sous-cas complémentaire :** créer sur A une sollicitation en attente et un traitement antérieur à partir de commentaires distincts ; vérifier l'absence de toute information de demande, y compris agrégée, dans les données imprimables et dans le rendu (SC-17).

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Demande volontaire lors d’un commentaire

**Scénario source :** SC-09.

**Exigence :** REQ-023.

**Étapes :**
1. Thomas ouvre A ; vérifier la case initiale.
2. Enregistrer un commentaire ordinaire, puis un commentaire avec case cochée.
3. Refaire le test sur A passée à DONE.
4. Tenter un commentaire vide avec la case cochée ; simuler un échec d'enregistrement.

**Résultat attendu :**
- La case est décochée initialement et après chaque succès ; aucun motif n'est demandé.
- Le commentaire ordinaire n'ouvre ni ne relance de demande. Le commentaire non vide coché est partagé et enregistré avec la sollicitation.
- Aucun changement de statut ni e-mail ; commentaire vide ou échec : aucune sollicitation fictive.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Regroupement, priorité et état vide

**Scénario source :** SC-10.

**Exigence :** REQ-023.

**Étapes :**
1. Faire passer A à DONE ; laisser B active.
2. Thomas ajoute deux sollicitations sur A ; Marc en ajoute une sur B.
3. Julien puis Pierre consultent le tableau de bord et le détail de A.
4. Après traitement explicite des deux demandes, actualiser ; simuler ensuite une erreur de chargement.

**Résultat attendu :**
- Une seule ligne par tâche, A avant B ; demandes avant retards, dans une section distincte.
- Les deux administrateurs voient le même ensemble et les commentaires dans l'ordre chronologique.
- État vide compact après traitement ; une erreur de chargement n'est pas assimilée à un état vide.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Lecture sans traitement

**Scénario source :** SC-11.

**Exigence :** REQ-023.

**Étapes :**
1. Thomas crée une sollicitation sur A.
2. Julien ouvre le détail, lit les commentaires et revient au tableau de bord sans traiter.
3. Pierre actualise sa vue.

**Résultat attendu :**
- A reste en attente pour les deux administrateurs ; aucun événement de traitement n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Traitement administratif explicite

**Scénario source :** SC-12.

**Exigence :** REQ-023.

**Étapes :**
1. Thomas crée deux sollicitations sur A et un commentaire ordinaire.
2. Julien ouvre A et choisit « Marquer comme traitée ».
3. Pierre actualise sa vue ; vérifier les données persistées, les commentaires et le statut.

**Résultat attendu :**
- Les deux sollicitations sont traitées dans une seule opération ; A disparaît des demandes pour les deux administrateurs.
- Auteur, date et liens avec les sollicitations sont conservés dès V1.
- Les commentaires, le statut et l'historique antérieur sont conservés ; aucun message automatique au contributeur.

**Résultat obtenu :** à remplir à l'exécution.

## TC-13 — Nouvelle sollicitation après traitement

**Scénario source :** SC-13.

**Exigence :** REQ-023.

**Étapes :**
1. Recréer indépendamment la situation traitée de TC-12.
2. Thomas ajoute un commentaire ordinaire puis un commentaire sollicitant sur A.
3. Consulter le tableau de bord et contrôler les données.

**Résultat attendu :**
- Le commentaire ordinaire ne recrée pas d'attente. La nouvelle sollicitation fait réapparaître A pour tous les administrateurs.
- Les anciennes sollicitations restent traitées et l'historique antérieur est conservé.

**Résultat obtenu :** à remplir à l'exécution.

## TC-14 — Affichages complémentaires (V1.1, avançable en V1)

**Scénario source :** SC-14.

**Exigence :** REQ-024.

**Étapes :**
1. Préparer une tâche avec des sollicitations traitées et leur auteur/date enregistrés dès V1, deux nouvelles sollicitations en attente et un commentaire ordinaire.
2. Julien puis Pierre consultent le tableau de bord et le détail.

**Résultat attendu :**
- Le compteur affiche 2, indépendamment des sollicitations traitées et commentaires ordinaires.
- L'identité et la date de chaque traitement antérieur sont consultables à partir des données collectées dès V1, sous réserve de conservation.

**Résultat obtenu :** à remplir à l'exécution.

## TC-15 — Refus des opérations non autorisées

**Scénario source :** SC-15.

**Exigence :** REQ-023.

**Étapes :**
1. Thomas tente directement de consulter les demandes globales et leurs métadonnées administratives, puis de traiter A.
2. Refaire avec un compte désactivé, un compte soumis au changement obligatoire ou une session invalide.
3. Réassigner A à Marc ; Thomas tente une nouvelle sollicitation sur A.
4. Vérifier les droits de traitement de Julien et Pierre sur des demandes valides distinctes.

**Résultat attendu :**
- Chaque accès ou opération non autorisée est refusé côté serveur, sans données ni traitement réussi.
- L'ancien assigné ne peut plus solliciter sur A. Les deux administrateurs actifs autorisés disposent de droits identiques.
- La réassignation ne modifie pas le traitement ni la visibilité des commentaires déjà enregistrés.

**Résultat obtenu :** à remplir à l'exécution.

## TC-16 — Concurrence et refus d’une vue obsolète

**Scénario source :** SC-16.

**Exigence :** REQ-023.

**Étapes :**
1. Julien et Pierre consultent le même ensemble de sollicitations ; envoyer les deux traitements concurremment.
2. Réinitialiser : Julien consulte A, Thomas enregistre une nouvelle sollicitation avant la validation du traitement ; Julien envoie la commande fondée sur sa consultation précédente.
3. Actualiser et traiter explicitement l'ensemble actualisé.
4. Réinitialiser : simuler un échec puis une réponse réseau perdue après traitement effectif ; vérifier l'état réel avant répétition.

**Résultat attendu :**
- Au plus un traitement effectif du même ensemble ; la seconde commande obsolète est refusée sans effet et sans événement de réussite supplémentaire.
- Si une sollicitation est enregistrée avant validation, l'ensemble consulté est obsolète : aucune sollicitation n'est traitée par cette commande ; toutes restent en attente jusqu'à actualisation et nouvelle commande explicite.
- Un traitement ultérieur valide prend en charge l'ensemble actualisé. Si une sollicitation arrive après traitement effectif, SC-13 / TC-13 s'applique.
- Échec ou résultat incertain : aucune réussite fictive, aucune répétition créant un doublon ni remplacement de l'auteur/date d'un traitement existant.

**Résultat obtenu :** à remplir à l'exécution.

## TC-17 — Exclusion des demandes dans les impressions

**Scénario source :** SC-17.

**Exigence :** REQ-023.

**Étapes :**
1. Préparer A avec des demandes traitées et en attente et B avec des commentaires ordinaires.
2. Avec Julien, vérifier les données servant à construire les trois présentations imprimables et leurs rendus ; répéter avec les filtres disponibles, dont le bilan par période lorsqu'il est livré.

**Résultat attendu :**
- Aucun champ ou métadonnée relatif aux demandes, y compris compteurs et traitements, ne figure dans les données imprimables ni dans le rendu.
- Les champs autorisés, dont le statut métier dans la liste des actions, restent présents.

**Résultat obtenu :** à remplir à l'exécution.
