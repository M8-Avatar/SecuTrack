# CASE-ACTION-02 — Marquage et affichage des actions en retard

**Spec couverte :** SPEC-ACTION-02
**Exigences :** REQ-007, REQ-011
**Version :** 2.2

> **Horloge simulée (C9) :** les tests TC-02 et TC-07 ne dépendent pas de l'heure réelle d'exécution. L'heure courante est injectée dans l'application via une horloge simulée, ce qui permet de vérifier le passage à minuit sans attendre.

## Jeu de données de référence — date du jour : 15/09/2026

| ID | Libellé | Échéance | Statut | Assigné | Classement attendu |
|---|---|---|---|---|---|
| A | Vérifier les sauvegardes | 15/09/2026 | À faire | Thomas | Aujourd'hui |
| B | Mettre à jour l'antivirus | 14/09/2026 | À faire | Thomas | En retard |
| C | Contrôler les accès au local | 16/09/2026 | À faire | Thomas | Cette semaine |
| D | Changer le mot de passe admin | 15/09/2026 | Terminée | Thomas | Aucun |
| E | Vérifier l'onduleur | 20/09/2026 | À faire | Thomas | Cette semaine |
| F | Sauvegarder la comptabilité | 10/09/2026 | À faire | Julien | En retard (hors page Thomas) |

## TC-01 — Badge « En retard » dans la liste des actions

**Scénario source :** SC-02
**Données d'entrée :** action B (échéance 14/09/2026, active).
**Étapes :** l'administrateur ouvre la liste des actions.
**Résultat attendu :** un badge « En retard » est visible sur la ligne de B ; le badge comporte un libellé texte et, si possible, une icône (pas uniquement une couleur).
**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Marquage automatique à J+1

**Scénario source :** SC-01
**Données d'entrée :** action A (échéance 15/09/2026, active) ; horloge simulée positionnée au 15/09/2026 à 23:59.
**Étapes :** avancer l'horloge simulée au 16/09/2026 à 00:00, sans intervention manuelle.
**Résultat attendu :** A est marquée « en retard » ; elle est visible dans la liste des actions (TC-01), sur le tableau de bord administrateur (TC-03) et sur la première page de Thomas (TC-06) ; aucun e-mail n'est envoyé (TC-11).
**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Section « Retards » sur le tableau de bord administrateur

**Scénario source :** SC-03
**Données d'entrée :** actions B et F (toutes deux en retard).
**Étapes :** l'administrateur ouvre son tableau de bord.
**Résultat attendu :** une section « Retards » liste B et F ; pour chacune, le libellé de l'action, l'actif, l'assigné, la date d'échéance dépassée et le nombre de jours de retard sont affichés ; un compteur indique 2 ; chaque action est cliquable.
**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Section « Cette semaine » sur la première page contributeur

**Scénario source :** SC-04
**Données d'entrée :** actions C (échéance 16/09/2026) et E (échéance 20/09/2026), assignées à Thomas.
**Étapes :** Thomas se connecte le 15/09/2026.
**Résultat attendu :** sa première page affiche une section « Cette semaine » contenant C et E ; le libellé de l'actif est visible ; le risque parent n'est pas visible ; Thomas peut marquer chaque action comme faite depuis cette page.
**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Section « Aujourd'hui » sur la première page contributeur (cas limite)

**Scénario source :** SC-05
**Données d'entrée :** action A (échéance 15/09/2026, active), assignée à Thomas ; horloge simulée au 15/09/2026.
**Étapes :** Thomas se connecte à 09:00, puis à 22:00 le même jour.
**Résultat attendu :** à 09:00 comme à 22:00, A apparaît dans la section « Aujourd'hui » ; elle n'est **pas** marquée « en retard » ; elle ne bascule en « En retard » qu'à 00:00 le lendemain (TC-07).
**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Section « En retard » sur la première page contributeur

**Scénario source :** SC-06
**Données d'entrée :** action B (échéance 14/09/2026, active), assignée à Thomas.
**Étapes :** Thomas se connecte le 15/09/2026.
**Résultat attendu :** sa première page affiche une section « En retard » contenant B ; le libellé de l'actif est visible ; le risque parent n'est pas visible ; Thomas peut marquer l'action comme faite.
**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Transition « Aujourd'hui » → « En retard »

**Scénario source :** SC-07
**Données d'entrée :** action A (échéance 15/09/2026, active) ; horloge simulée au 15/09/2026 à 23:59.
**Étapes :** avancer l'horloge simulée au 16/09/2026 à 00:00.
**Résultat attendu :** A bascule de « Aujourd'hui » à « En retard » sans intervention manuelle ; la bascule est visible côté administrateur et côté contributeur ; aucun événement de passage en retard n'est stocké (l'état est calculé).
**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Action terminée avant ou le jour de l'échéance

**Scénario source :** SC-08
**Données d'entrée :** action D (échéance 15/09/2026, terminée le 14/09/2026 ou le 15/09/2026).
**Étapes :** consulter la liste des actions et le tableau de bord administrateur au 20/09/2026.
**Résultat attendu :** D n'est jamais marquée « en retard » ; elle n'apparaît dans aucune section « En retard ».
**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Action terminée après l'échéance

**Scénario source :** SC-09
**Données d'entrée :** action B (en retard).
**Étapes :** Thomas marque B « terminée » le 16/09/2026.
**Résultat attendu :** B disparaît des sections « En retard » ; l'historique de B enregistre la complétion avec sa date ; l'historique de B affiche la date de passage en retard (calculée comme `dueDate + 1 jour`), sans qu'aucun événement de passage en retard ne soit stocké ; aucun e-mail n'est envoyé à l'administrateur.
**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Modification de l'échéance

**Scénario source :** SC-10
**Données d'entrée :** action B (échéance 14/09/2026, en retard) ; le système est au 16/09/2026.
**Étapes :** l'administrateur modifie l'échéance de B au 20/09/2026.
**Résultat attendu :** B disparaît de la section « En retard » et apparaît dans « Cette semaine » ; l'historique de B enregistre la modification.
**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Aucun envoi par e-mail

**Scénario source :** SC-11
**Données d'entrée :** l'un des scénarios TC-02 à TC-10 est déclenché.
**Étapes :** vérifier qu'aucun service d'envoi d'e-mails n'est configuré ni installé dans l'application (absence de dépendance, de variable d'environnement ou de service tiers).
**Résultat attendu :** aucun service d'envoi n'est présent ; aucune tentative d'envoi n'est possible.
**Résultat obtenu :** à remplir à l'exécution.
