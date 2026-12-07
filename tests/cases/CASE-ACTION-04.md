# CASE-ACTION-04 — Commentaires de suivi et confidentialité

**Spec couverte :** SPEC-ACTION-04
**Exigences :** REQ-021
**Version :** 2.3
**Version cible :** V1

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

**Résultat obtenu :** à remplir à l'exécution.
