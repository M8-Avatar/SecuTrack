# Spécifications Fonctionnelles — Domaine RISK (Évaluation et Pilotage)

**Domaine :** Calcul des risques et Tableau de bord synthétique
**Exigences couvertes :** REQ-002, REQ-020, R-04

## SPEC-RISK-01 : Matrice d'évaluation nominale (Fondation)

**Traçabilité :** REQ-002
**Description :** Établit la méthode de calcul standard de la criticité d'un risque avant toute majoration, basée sur une matrice classique.

**Critères d'acceptation**

- Scénario 1 : Calcul de base
  - Étant donné un scénario de risque en cours d'évaluation
  - Quand l'administrateur évalue la Probabilité (sur une échelle de 1 à 4) et l'Impact (sur une échelle de 1 à 4)
  - Alors la Criticité nominale est définie comme le produit (Probabilité × Impact), résultant en un score de 1 à 16.
- Scénario 2 : Catégorisation
  - Étant donné un score de criticité calculé
  - Alors le système le classe en trois niveaux sur des intervalles continus : Acceptable (score 1 à 4), Majeur (score 5 à 9), Critique (score 10 à 16).

## SPEC-RISK-02 : Tableau de bord « Feu Tricolore »

**Traçabilité :** REQ-002, REQ-023
**Version :** 2.4
**Sources :** CR-04/Q72 (ordre des sections)
**Description :** L'écran d'accueil présente la criticité globale pour alerter l'administrateur sur les urgences.

**Critères d'acceptation**

- Scénario 1 : Affichage des risques prioritaires
  - Étant donné l'administrateur accédant au tableau de bord
  - Quand la page se charge
  - Alors une section visuelle « Feu tricolore » s'affiche (Rouge : Critique, Orange : Majeur, Vert : Acceptable).
  - Et la liste des scénarios de risques classés « Critique » est remontée en priorité sous cet indicateur, au sein de la section des risques. La section des demandes d'intervention du bureau (SPEC-ACTION-04, REQ-023, CR-04/Q72) apparaît en premier sur le tableau de bord, sans modifier le calcul ni la hiérarchie des criticités. Les retards et échéances restent distincts.

## SPEC-RISK-03 : Pondération de la criticité (Impact RGPD)

**Traçabilité :** REQ-002, R-04
**Description :** La présence de données sensibles sur un actif doit aggraver la note finale de tout risque qui pèse sur lui.

**Critères d'acceptation**

- Scénario 1 : Risque sans données sensibles
  - Étant donné un scénario de risque ciblant un actif non sensible
  - Quand le système calcule la matrice
  - Alors le niveau de criticité reste la valeur nominale définie par SPEC-RISK-01.
- Scénario 2 : Majoration automatique stricte (R-04)
  - Étant donné un scénario de risque ciblant le fichier « Dossiers d'inscription » (marqué avec des données personnelles)
  - Quand le système évalue l'Impact
  - Alors la note de l'axe Impact est automatiquement majorée de +1 point (plafonnée au score maximum de 4), augmentant mécaniquement la criticité finale du risque lors de la multiplication.
## SPEC-RISK-04 — Saisie d'un scénario de risque

**Version :** 2.3
**Version cible :** V1
**Exigences couvertes :** REQ-020
**Sources :** CR-01/Q12, CR-02/Q18

### Contexte

Les administrateurs doivent pouvoir enregistrer les risques
associés au patrimoine de l'association.

Cette spécification couvre la saisie du scénario de risque.
Les règles de calcul et de présentation de la criticité sont
définies dans les autres spécifications du domaine RISK.

### Scénarios

#### SC-01 — Création d'un scénario de risque

**Given** un administrateur actif et un actif existant
**When** il renseigne la description du risque, l'actif concerné,
la probabilité et l'impact
**Then** le scénario de risque est enregistré
**And** il est rattaché à l'actif sélectionné
**And** sa criticité est calculée selon les règles existantes
**And** le risque est consultable dans les interfaces administratives.

**Source :** CR-01/Q12, CR-02/Q18.

#### SC-02 — Validation des informations saisies

**Given** un administrateur renseigne un scénario de risque
**When** une information obligatoire est absente ou invalide
**Then** la création est refusée
**And** un message compréhensible indique les informations
à corriger
**And** aucun scénario incomplet n'est enregistré.

La probabilité et l'impact respectent les échelles de 1 à 4.

Le risque est obligatoirement associé à un actif existant.

Un actif archivé ne peut pas être sélectionné pour créer
un nouveau risque.

**Source :** déduit — CR-01/Q12, cohérence du modèle de données.

#### SC-03 — Refus de création par un contributeur

**Given** un contributeur authentifié
**When** il tente de créer un scénario de risque,
y compris par une requête directe à l'API
**Then** l'opération est refusée côté serveur
**And** aucun scénario de risque n'est créé
**And** aucune information administrative n'est retournée.

**Source :** CR-01/Q05, CR-02/Q43.

### Périmètre

La saisie et le calcul de criticité constituent deux
responsabilités distinctes.

Cette spécification n'introduit pas de scanner automatique,
d'analyse assistée par IA, d'historique des évaluations ou
de workflow supplémentaire de validation des risques.

La gestion détaillée de leur archivage ne relève pas
de cette régularisation du besoin de saisie.
