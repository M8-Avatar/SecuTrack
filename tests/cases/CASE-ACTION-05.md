# CASE-ACTION-05 — Bilan des actions terminées par période

**Spec couverte :** SPEC-ACTION-05
**Exigences :** REQ-022
**Version :** 2.3
**Version cible :** V1.1
**Prérequis :** TC-01 et TC-02 disponibles dès la V1.

## Conditions d'exécution

Les dates sont contrôlées par une horloge simulée.

Les dates calendaires sont interprétées dans le fuseau
Indian/Reunion.

Chaque test repart d'un jeu de données réinitialisé.

## TC-01 — Conservation de la date de clôture

**Scénario source :** SC-01.
**Version de validation :** V1.

**Étapes :**
1. Thomas termine une action le 15/02/2027 à 10:00.
2. Vérifier son statut et sa date de clôture.
3. Simuler une nouvelle demande de clôture le 16/02/2027.
4. Vérifier les données enregistrées.

**Résultat attendu :**
- L'action est au statut DONE.
- Sa date de clôture correspond au 15/02/2027 à 10:00.
- La demande répétée ne modifie pas cette date.
- Aucun deuxième événement de clôture effective n'est créé.
- L'API peut refuser la transition identique ou répondre sans effectuer de modification, selon la convention arrêtée en conception.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Clôtures successives

**Scénario source :** SC-02.
**Version de validation :** V1.

**Étapes :**
1. Clôturer une action le 15/02/2027.
2. Julien la rouvre le 03/03/2027.
3. Vérifier qu'elle n'est plus actuellement terminée.
4. La clôturer à nouveau le 20/03/2027.
5. Consulter son historique.

**Résultat attendu :**
- La date de clôture courante est absente après réouverture.
- La nouvelle date de clôture correspond au 20/03/2027.
- Les deux clôtures historiques restent conservées.
- La réouverture possède son propre événement.
- Une opération refusée ne modifie ni le statut ni la
  date de clôture.

**Résultat obtenu :** à remplir à l'exécution.

## Jeu de données de référence pour le bilan

| ID | Statut actuel | Dernière clôture |
|---|---|---|
| A | DONE | 15/02/2027 |
| B | DONE | 15/03/2027 00:00 |
| C | DONE | 31/03/2027 23:59 |
| D | DONE | 01/04/2027 00:00 |
| E | TODO | Aucune actuellement |
| F | DONE | 20/03/2027 |

E a été terminée le 20/03/2027 puis rouverte.

F a été terminée le 15/02/2027, rouverte le 03/03/2027,
puis terminée à nouveau le 20/03/2027.

## TC-03 — Filtrage par période

**Scénario source :** SC-03.
**Version de validation :** V1.1.

| Période | Résultat attendu |
|---|---|
| 01/02 au 28/02/2027 | A |
| 15/03 au 31/03/2027 | B, C, F |
| 01/04 au 30/04/2027 | D |
| Depuis le 15/03/2027 | B, C, D, F |

**Étapes :**
1. Julien applique chacune des périodes.
2. Comparer les résultats aux actions attendues.
3. Appliquer également un autre filtre de la liste.

**Résultat attendu :**
- Les bornes calendaires sont inclusives.
- E est exclue car elle est actuellement active.
- F n'apparaît qu'une fois.
- Les autres filtres restent applicables.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Période invalide et état vide

**Scénario source :** SC-04.
**Version de validation :** V1.1.

**Étapes :**
1. Saisir une date de début postérieure à la date de fin.
2. Saisir une période valide ne contenant aucune clôture.

**Résultat attendu :**
- La première demande est refusée.
- La deuxième affiche un état vide compréhensible.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Impression du bilan filtré

**Scénario source :** SC-05.
**Version de validation :** V1.1.

**Étapes :**
1. Julien sélectionne la période du 15 au 31 mars 2027.
2. Ouvrir la présentation imprimable.
3. Vérifier les résultats et les données imprimées.

**Résultat attendu :**
- Les actions B, C et F sont imprimées.
- A, D et E sont absentes.
- La période sélectionnée est identifiable.
- F n'apparaît qu'une fois.
- Tous les résultats sont inclus, même si la liste
  est paginée.
- Aucun commentaire ni détail de risque n'est imprimé.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Refus d'accès au contributeur

**Scénario source :** SC-06.
**Version de validation :** V1.1.

**Étapes :**
1. Thomas se connecte.
2. Il tente d'accéder au bilan administratif.
3. Il adresse directement la même demande à l'API.

**Résultat attendu :**
- L'accès administratif est refusé.
- Aucune donnée non autorisée n'est retournée.

**Résultat obtenu :** à remplir à l'exécution.
