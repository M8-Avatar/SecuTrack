# CASE-RISK-04 — Tableau de bord feu tricolore (ordonnancement)

**Spec couverte :** SPEC-RISK-02
**Exigences :** REQ-002, REQ-023
**Version :** 2.4
**Version cible :** V1

## Conditions d'exécution

Les données et les comptes sont fictifs, dans un environnement isolé. Chaque test repart du jeu de données réinitialisé. Date de référence : 8 décembre 2026, fuseau Indian/Reunion.

## Jeu de données de référence

- Julien : administrateur actif ; Thomas : contributeur actif.
- Risque A : score 4, Acceptable.
- Risque B : score 12, Critique.
- Risque C : score 6, Majeur.
- Action D : assignée à Thomas, statut DONE, liée à un risque de référence.
- Action E : assignée à Thomas, statut TODO, échéance dépassée, liée à un risque de référence.

## TC-01 — Priorité interne de la section des risques

**Scénario source :** scénario 1 de SPEC-RISK-02.

**Étapes :**
1. Julien ouvre le tableau de bord sans demande d'intervention en attente.
2. Relever les catégories, leurs effectifs et les scénarios présentés dans la section des risques.

**Résultat attendu :**
- L'indicateur distingue Critique, Majeur et Acceptable par leurs libellés, chacun avec un effectif de 1.
- Le risque B figure en priorité dans la liste des risques critiques sous l'indicateur.
- Si une liste présente également les autres catégories, l'ordre de priorité décroissant du cas initial reste B, C, A. La spec n'impose pas de lister les risques non critiques sur le tableau de bord.
- La mention compacte d'absence de demande n'altère ni l'indicateur ni la liste des risques.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Section des demandes indépendante des risques

**Scénario source :** scénario 1 de SPEC-RISK-02 ; SPEC-ACTION-04 SC-10.

**Étapes :**
1. Thomas ajoute un commentaire avec sollicitation sur D et sur E.
2. Julien ouvre son tableau de bord.
3. Comparer les résultats de la section des risques avec TC-01.
4. Julien traite les demandes explicitement depuis le détail des tâches ; actualiser le tableau de bord.

**Résultat attendu :**
- La section des demandes est présentée en premier, avant les retards, et D précède E dans cette section.
- Les effectifs de criticité et les scores des risques restent identiques à TC-01 ; le risque B reste prioritaire dans la section des risques.
- E demeure dans les retards ; D n'y apparaît pas.
- Après les traitements, la section des demandes présente l'état vide compact ; les scores, la priorité interne des risques et les échéances restent inchangés.

**Résultat obtenu :** à remplir à l'exécution.
