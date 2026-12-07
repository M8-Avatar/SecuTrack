# CASE-RISK-05 — Saisie d'un scénario de risque

**Spec couverte :** SPEC-RISK-04
**Exigences :** REQ-020
**Version :** 2.3
**Version cible :** V1

## Conditions d'exécution

Chaque test est exécuté sur un jeu de données réinitialisé.

- Julien : administrateur actif.
- Thomas : contributeur actif.
- AST-01 : PC accueil, actif non sensible.
- AST-02 : matériel archivé.

## TC-01 — Création d'un scénario de risque

**Scénario source :** SC-01.

**Données d'entrée :**
- Description : perte des données du PC de l'accueil.
- Actif : AST-01.
- Probabilité : 3.
- Impact : 3.

**Étapes :**
1. Julien crée le scénario de risque.
2. Consulter la liste des risques.
3. Vérifier les données enregistrées.

**Résultat attendu :**
- Un scénario est créé.
- Il est associé à AST-01.
- Sa criticité nominale est égale à 9.
- Son niveau est Majeur.
- Il est consultable dans les interfaces administratives.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Validation des données

**Scénario source :** SC-02.

Tester indépendamment :

- une description absente ;
- un actif absent ;
- un actif inexistant ;
- un actif archivé ;
- une probabilité égale à 0 ou 5 ;
- un impact égal à 0 ou 5 ;
- une probabilité ou un impact non entier.

**Résultat attendu :**
- Chaque création invalide est refusée.
- Un message compréhensible identifie l'erreur.
- Aucun scénario incomplet n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Création interdite au contributeur

**Scénario source :** SC-03.

**Étapes :**
1. Thomas consulte les fonctionnalités disponibles.
2. Il adresse directement à l'API une demande de création
   contenant des données valides.

**Résultat attendu :**
- Aucune fonctionnalité administrative de création
  de risque ne lui est accessible.
- La requête directe est refusée.
- Aucun scénario de risque n'est créé.
- Aucune information administrative n'est retournée.

**Résultat obtenu :** à remplir à l'exécution.
