# Analyse d'impact du CR-03 — SecuTrack

**Auteur :** Arnaud BIDEL
**Date :** 7 décembre 2026
**Version de référence :** cahier des charges v2.2
**Version cible :** v2.3
**Source principale :** docs/compte-rendu-entretien-03.md
**Issue :** #11

## 1. Objet

Cette analyse identifie les conséquences des décisions
prises lors de la simulation du troisième entretien client.

Elle distingue les besoins validés, les décisions de conception
déduites et les travaux techniques restant à réaliser.

## 2. Synthèse des impacts

| Source | Décision | Impact |
|---|---|---|
| CR-03/Q57 | Priorités et échéances arbitrées | Versions V1 et V1.1 |
| CR-03/Q58 | Historique dans la fiche de compte | Confirmation de la présentation existante |
| CR-03/Q59 | Budget de 12 euros mensuels tout compris | Actualisation des contraintes financières |
| CR-03/Q60 | Transitions intermédiaires autorisées | Workflow des actions et RBAC |
| CR-03/Q61 | Échéances administrateur de J à J+7 | Tableau de bord et tests de bornes |
| CR-03/Q62 | Commentaires partagés et réservés | Nouvelle exigence fonctionnelle |
| CR-03/Q63 | Accès provisoire à validité limitée | Cycle de vie du mot de passe et sécurité |
| CR-03/Q64 | Réactivation explicite des comptes | Gestion des comptes, historique et permissions |
| CR-03/Q65 | Impression complète des résultats filtrés et bilan par période | Impression, nouvelles données et nouvelle exigence |
| CR-03/Q66 | Visibilité partagée par défaut et réactivation non automatique | Confirmation des règles de confidentialité et d'administration |

## 3. Nouvelles exigences

- REQ-020 : saisie des scénarios de risque, régularisation
  d'un besoin établi en CR-01/Q12 et CR-02/Q18.
- REQ-021 : commentaires de suivi et commentaires réservés
  au bureau, CR-03/Q62 et CR-03/Q66.
- REQ-022 : bilan des actions terminées par période,
  CR-03/Q65 et CR-03/Q66.

Les identifiants existants restent inchangés.

## 4. Versions de livraison

### V1 — Janvier 2027

Fonctionnalités indispensables au fonctionnement quotidien,
à la confidentialité et à la traçabilité.

Les commentaires autorisés et les dates de clôture sont
disponibles dès cette version.

La date de dernière connexion est collectée dès cette
version ; seul son affichage est reporté.

### V1.1 — Avant l'assemblée générale de fin juin 2027

- Reprise de la main administrative.
- Filtrage des actions terminées par période et exploitation
  dans les impressions prévues.

### Versions ultérieures

- Affichage de la dernière connexion.
- Consultation détaillée du journal par les contributeurs.

Aucune échéance impérative n'a été fixée pour ces deux
dernières fonctionnalités.

## 5. Décisions de conception déduites

### Date de clôture

Conserver la date de clôture courante dans PostgreSQL
et les clôtures successives dans le journal d'activité.

Une réouverture efface la date de clôture courante,
sans supprimer les événements historiques.

Le bilan retient chaque action actuellement terminée
une seule fois, selon sa dernière clôture effective.

Cette règle est une décision de conception déduite,
et non une précision explicitement formulée par le client.

### Commentaires

Distinguer les commentaires métier du journal des opérations.

Prévoir des commentaires partagés et réservés au bureau,
avec des contrôles d'accès effectués côté serveur.

Le stockage relationnel des commentaires est retenu comme
orientation de conception pour assurer leur disponibilité.

### Cohérence des écritures

Réviser la stratégie « log d'abord » d'ADR-003.

Étudier et formaliser l'outbox transactionnelle afin de
conserver une trace durable des opérations métier effectives.

L'étude (#21) devra explicitement évaluer ses contraintes
de coût, de supervision et de restauration au regard
du budget mensuel de 12 euros.

### Réactivation

Conserver l'identité du compte historique sans restaurer
automatiquement ses anciennes autorisations.

La conception technique doit distinguer l'assignation
historique d'une autorisation courante.

### Impression

Construire le contenu imprimable à partir d'une sélection
explicite des informations autorisées.

Aucun commentaire ni aucune description détaillée des
risques ne doit être présent dans les impressions prévues.

## 6. Documents concernés

- Cahier des charges v2.3.
- Spécifications des domaines RISK, ACTION, AUTH et UI.
- Cas de test associés.
- Matrice RBAC.
- Futures maquettes.
- Modèle de données et diagrammes UML.
- ADR de persistance, d'authentification et de continuité.
- Planning et plan de tests.

Les comptes rendus d'entretien précédents restent inchangés.

## 7. Questions clôturées

- QO-04 : priorités et versions.
- QO-05 : historique dans la fiche de compte.
- QO-06 : enveloppe financière.
- QO-ACTION-01-01 : transitions.
- QO-ACTION-02-01 : échéances administrateur.
- QO-ACTION-03-01 : visibilité des commentaires.
- QO-AUTH-04-01 : modalités fonctionnelles des accès provisoires.
- QO-AUTH-05-01 : réactivation des comptes.
- QO-UI-02-01 : périmètre de l'impression.

La clôture documentaire de ces questions ne constitue
pas une preuve de réalisation des fonctionnalités.

## 8. Travaux restant à réaliser

QO-01, QO-02 et QO-03 restent ouvertes et relèvent
de la maîtrise d'œuvre.

Les paramètres exacts de sécurité des accès provisoires,
le format physique du journal et les modalités de purge
restent à définir lors de la conception technique.

La date exacte de l'assemblée générale reste à confirmer.

Le traitement des actions éventuellement archivées dans
les futurs bilans devra être précisé en conception.

La réponse de l'API à une demande de transition vers le
statut déjà détenu (refus ou réponse sans modification)
sera arrêtée en conception ; les garanties métier restent
inchangées : aucune modification ni aucun événement effectif.

## 9. Traçabilité prévisionnelle

Après application complète des modifications :

- 20 spécifications fonctionnelles ;
- 5 exigences restant sans couverture ;
- 20 spécifications sans tests automatisés ;
- 25 ruptures attendues.

La matrice sera régénérée à partir des documents réellement
modifiés.

## 10. Conclusion

Les décisions du CR-03 permettent de stabiliser le périmètre
fonctionnel et de distinguer deux échéances de livraison.

Les nouveaux besoins sont intégrés aux spécifications,
sans anticiper les résultats des études réglementaires
ni présenter les décisions techniques comme imposées
par le client.

Le passage aux maquettes et à la conception technique
intervient après vérification de la cohérence documentaire.
