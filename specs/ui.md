# Spécifications Fonctionnelles — Domaine UI (Interfaces utilisateur)

**Domaine :** Adaptation mobile et impression des écrans principaux.
**Version :** 2.4
**Exigences couvertes :** REQ-012, REQ-019, REQ-023

## SPEC-UI-01 — Parcours mobile simplifié du contributeur

**Version :** 2.4

**Exigences couvertes :**
- REQ-012
- REQ-023

**Règles métier :** R-03, R-05, R-06, R-07, R-19, R-20, R-25
**Contraintes :** CT-02, CT-06, CT-07
**Sources :** CR-02/Q17, CR-02/Q23, CR-02/Q38, CR-02/Q39, CR-02/Q41, CR-02/Q43, CR-02/Q44, CR-03/Q60, CR-03/Q62, CR-04/Q68, CR-04/Q74, CR-04/Q75

### Contexte

Thomas utilise principalement son smartphone lorsqu'il intervient dans les locaux de l'association.

Il doit pouvoir consulter les actions qui lui sont assignées et les marquer comme terminées sans avoir besoin d'un ordinateur.

Le parcours mobile constitue une condition de validation du périmètre fonctionnel de la V1 formulée lors du deuxième entretien.

L'adaptation mobile concerne prioritairement les fonctionnalités nécessaires au contributeur. Une optimisation complète des interfaces administratives pour smartphone n'est pas exigée.

L'application reste accessible depuis un navigateur web. Le besoin ne nécessite pas de développer une application mobile native.

### Définitions

- **Parcours mobile :** ensemble des écrans et interactions nécessaires à la consultation et à la clôture des actions depuis un smartphone.
- **Action active :** action au statut TODO ou IN_PROGRESS.
- **Clôture :** passage d'une action active au statut DONE.
- **Interface adaptée :** interface permettant d'accéder aux informations et aux commandes nécessaires sans défilement horizontal de la page ni interaction inaccessible sur un écran tactile.

### Périmètre du parcours mobile

Le parcours mobile prioritaire comprend :

- la connexion ;
- le changement obligatoire du mot de passe lorsqu'il est nécessaire ;
- la première page du contributeur ;
- la consultation de ses actions ;
- la consultation du détail d'une action ;
- le démarrage, l'interruption et la clôture d'une tâche ;
- la consultation des commentaires partagés ;
- la rédaction d'un commentaire ;
- la sollicitation explicite du bureau lors de la rédaction d'un commentaire ;
- le signalement d'une erreur de clôture, sans réouverture de la tâche par le contributeur ;
- la déconnexion.

Les permissions, les transitions de statut, les échéances et les règles de confidentialité restent identiques à celles définies dans les domaines AUTH et ACTION.

Les commentaires réservés au bureau ne sont jamais transmis au contributeur, quel que soit l'appareil utilisé.

### Scénarios

#### SC-01 — Connexion depuis un smartphone

**Given** un contributeur possède un compte actif
**When** il ouvre SecuTrack depuis le navigateur de son smartphone
**Then** il peut renseigner ses informations de connexion
**And** les champs et commandes nécessaires sont utilisables sur un écran tactile
**And** après une authentification complète, il accède à sa première page contributeur
**And** aucun ordinateur n'est nécessaire pour terminer ce parcours.

Si un changement obligatoire de mot de passe est requis, celui-ci doit également pouvoir être effectué depuis le smartphone.

**Source :** déduit — CR-02/Q17, CR-02/Q38.
**Justification :** la connexion constitue un prérequis indispensable au parcours mobile demandé.

#### SC-02 — Consultation des échéances depuis un smartphone

**Given** un contributeur est authentifié depuis son smartphone
**And** il possède des actions actives correspondant à différentes échéances
**When** il consulte sa première page
**Then** les sections d'échéances sont affichées conformément à SPEC-ACTION-02
**And** les actions en retard, dues aujourd'hui ou prévues dans les sept prochains jours restent identifiables
**And** chaque action affiche son libellé et le libellé de l'actif concerné
**And** les informations nécessaires restent lisibles sans défilement horizontal de la page
**And** les retards ne sont pas distingués uniquement par la couleur.

**Source :** CR-02/Q17, CR-02/Q23, CR-02/Q38, CR-02/Q41, CT-06.

#### SC-03 — Consultation de la liste et du détail des actions

**Given** un contributeur est authentifié depuis son smartphone
**When** il consulte sa liste d'actions puis le détail d'une action qui lui est assignée
**Then** il peut identifier le libellé de l'action, l'actif concerné, l'échéance et le statut
**And** ces informations restent lisibles sur un écran de smartphone
**And** les actions dont l'échéance dépasse les sept prochains jours restent accessibles dans sa liste
**And** aucune information relative au risque traité ne lui est transmise.

**Source :** CR-02/Q38, CR-02/Q43.
**Justification :** conserver l'accès aux tâches assignées au-delà des seules sections d'échéances.

#### SC-04 — Clôture d'une action depuis un smartphone

**Given** un contributeur consulte une action active qui lui est assignée
**When** il utilise la commande permettant de la marquer comme faite
**Then** la commande est accessible et utilisable sur un écran tactile
**And** le statut de l'action passe à DONE conformément à SPEC-ACTION-01
**And** l'interface indique que l'opération a réussi
**And** l'action disparaît des sections d'échéances réservées aux actions actives
**And** l'action reste identifiable comme terminée dans la liste des actions
**And** le changement est conservé dans son historique.

**Source :** CR-02/Q38, CR-02/Q39, CR-02/Q44.

#### SC-05 — Échec d'une clôture depuis un smartphone

**Given** un contributeur consulte une action active depuis son smartphone
**When** il tente de la marquer comme faite
**And** l'opération échoue sans modification effective du statut
**Then** l'interface ne présente pas l'action comme définitivement terminée
**And** le contributeur est informé que l'opération n'a pas abouti
**And** l'état affiché reste cohérent avec l'état enregistré par le serveur
**And** aucune modification non aboutie n'est présentée comme réussie dans l'historique.

**Source :** déduit — CR-02/Q38, CR-02/Q39.
**Justification :** éviter qu'une interruption de communication ou une erreur serveur ne donne une indication trompeuse au contributeur.

#### SC-06 — Respect des permissions sur mobile

**Given** un contributeur utilise SecuTrack depuis son smartphone
**When** il consulte ses actions ou demande une opération métier
**Then** les mêmes règles d'autorisation que sur ordinateur sont appliquées
**And** seules les actions actuellement assignées au contributeur, pour lesquelles il dispose d'une autorisation d'accès valide, sont accessibles
**And** aucune information relative aux risques traités ne lui est transmise
**And** les fonctionnalités administratives ne lui sont pas accessibles.

L'adaptation mobile ne constitue pas un mécanisme de sécurité distinct. Les contrôles restent effectués côté serveur.

**Source :** CR-02/Q38, CR-02/Q43, CR-03/Q64, R-03, CT-02.

#### SC-07 — Lisibilité du parcours mobile

**Given** un contributeur utilise le parcours mobile prioritaire
**When** il consulte les écrans nécessaires à la consultation et à la clôture de ses actions
**Then** les informations et commandes nécessaires restent visibles et utilisables
**And** les éléments ne se superposent pas de manière à empêcher leur utilisation
**And** aucune interaction essentielle ne nécessite le survol d'un élément avec une souris
**And** aucun défilement horizontal de la page n'est nécessaire pour effectuer le parcours.

**Source :** déduit — CR-02/Q38, CR-02/Q39, CR-02/Q40, CR-02/Q41, CT-06.
**Justification :** rendre vérifiable le caractère utilisable du parcours mobile.

#### SC-08 — Déconnexion depuis un smartphone

**Given** un contributeur possède une session authentifiée sur son smartphone
**When** il se déconnecte
**Then** la commande de déconnexion est accessible
**And** sa session prend fin conformément à SPEC-AUTH-03
**And** une nouvelle authentification est nécessaire pour accéder aux ressources protégées.

**Source :** déduit — CR-02/Q17, CR-02/Q38.
**Justification :** permettre la réalisation du parcours complet sans ordinateur.

#### SC-09 — Sollicitation du bureau sur smartphone

**Given** un contributeur consulte une tâche autorisée sur smartphone
**When** il rédige un commentaire
**Then** la case « J'ai besoin du bureau » est identifiable, utilisable sur écran tactile et décochée par défaut
**And** il peut enregistrer un commentaire avec ou sans sollicitation, y compris sur une tâche DONE
**And** le résultat réel de l'enregistrement est indiqué à proximité du formulaire
**And** les règles de SPEC-ACTION-04 restent applicables.

La case, son libellé et la commande d'ajout sont utilisables aux largeurs de référence existantes (320 et 390 px CSS), sans défilement horizontal. Aucune commande administrative de traitement n'est proposée.

**Source :** CR-04/Q68, CR-04/Q74, CR-04/Q75, déduit.

### Critères de validation de l'interface

Les dimensions suivantes sont retenues comme références de test :

| Largeur | Justification |
|---|---|
| 320 px CSS | WCAG 1.4.10 « Redistribution » et RGAA 10.11. |
| 390 px CSS | Configuration de smartphone courant retenue pour la recette. |
| Zoom à 400 % | Vérification de la redistribution à partir d'une largeur initiale de 1 280 px CSS. |

Les vérifications sont réalisées en orientation portrait.

Ces dimensions constituent des critères de conception et de recette. Elles ne correspondent pas à des dimensions explicitement imposées par le client.

**Références :** [WCAG 2.2 — 1.4.10 Reflow](https://www.w3.org/WAI/WCAG22/Understanding/reflow), [RGAA — critères et tests](https://accessibilite.numerique.gouv.fr/methode/criteres-et-tests/).

La validation de ces critères ne constitue pas une déclaration de conformité réglementaire en matière d'accessibilité.

### Cas limites

- **Aucune action assignée :** un état vide compréhensible est affiché.
- **Libellé d'action ou d'actif long :** le texte reste accessible sans masquer les commandes essentielles.
- **Action terminée :** elle reste identifiable comme terminée et n'apparaît plus dans les sections réservées aux actions actives.
- **Échéance éloignée :** l'action reste accessible dans la liste des tâches.
- **Connexion interrompue pendant une opération :** l'interface ne confirme pas une modification dont le résultat n'est pas établi. L'état réel est vérifié lors de la reprise de la communication.
- **Compte nécessitant un changement obligatoire de mot de passe :** le parcours reste réalisable depuis le smartphone.
- **Compte désactivé :** les restrictions habituelles s'appliquent, indépendamment de l'appareil utilisé.

- **Commentaire vide avec case cochée :** refus. Après un échec, conserver le brouillon et le choix tant que le droit d'accès est valide (décision déduite).

### Ce que la spec ne couvre pas

- Une application mobile native Android ou iOS.
- Le fonctionnement hors connexion.
- Les notifications push du système d'exploitation.
- L'optimisation complète de toutes les interfaces administratives pour smartphone.
- Les choix graphiques définitifs et les composants d'interface.
- La conformité réglementaire complète en matière d'accessibilité.
- La redéfinition des permissions ou des règles métier des actions.

### Maquettes associées

Les écrans suivants devront être représentés dans les maquettes du parcours mobile :

- connexion ;
- changement obligatoire de mot de passe ;
- première page du contributeur ;
- liste des actions ;
- détail d'une action ;
- confirmation ou indication de réussite d'une clôture ;
- état vide et retour d'erreur.

Les références précises aux maquettes seront renseignées lors de leur réalisation ou de leur actualisation dans docs/maquettes/.

### Specs liées

- SPEC-AUTH-03 — Authentification et contrôle des accès.
- SPEC-AUTH-04 — Cycle de vie du mot de passe.
- SPEC-ACTION-01 — Création, assignation et gestion des actions.
- SPEC-ACTION-02 — Marquage et affichage des actions en retard.
- SPEC-ACTION-03 — Historique in-situ des actions.


## SPEC-UI-02 — Impression lisible des écrans principaux

**Version :** 2.4

**Exigences couvertes :**
- REQ-019
- REQ-023

**Contraintes :** CT-02, CT-06
**Sources :** CR-02/Q40, CR-02/Q41, CR-02/Q46, CR-03/Q65, CR-03/Q66, CR-04/Q73, CR-04/Q75

### Contexte

Le président souhaite pouvoir présenter la situation de l'association sur papier lors des réunions du bureau ou de l'assemblée générale.

Une impression lisible des écrans principaux, obtenue depuis la fonction d'impression du navigateur, suffit pour la V1.

Le développement d'un générateur de rapports ou d'un mécanisme dédié d'export CSV ou PDF n'est pas nécessaire.

L'impression constitue une fonctionnalité souhaitée, mais non bloquante pour la première mise en service.

### Définitions

- **Écran imprimable :** écran dont la présentation est adaptée à une restitution sur papier.
- **Aperçu avant impression :** représentation fournie par le navigateur du contenu destiné à être imprimé.
- **Contenu métier :** informations nécessaires à la compréhension de l'écran consulté, par opposition aux menus, boutons et autres éléments de navigation.

### Périmètre

Les écrans administratifs concernés sont :

- le tableau de bord ;
- la cartographie des actifs ;
- la liste des actions correctives.

L'impression comprend toutes les lignes correspondant aux filtres sélectionnés, y compris celles qui ne sont pas présentes sur la page actuellement affichée.

Elle ne constitue pas un export exhaustif de l'ensemble de la base de données.

Contenu attendu des présentations imprimables :

- **Tableau de bord :** feu tricolore restitué par des libellés et des symboles distincts, lisibles en noir et blanc, avec les effectifs par catégorie et le compteur des actions en retard. Aucun détail des risques.
- **Inventaire des actifs :** inventaire administratif, sans scénarios de risques ni commentaires.
- **Liste des actions :** toutes les lignes filtrées, même sur plusieurs pages. Aucun commentaire.

Les demandes d'intervention sont exclusivement consultables à l'écran. Pour les trois présentations imprimables, la sélection positive des champs autorisés exclut la section des demandes, les sollicitations, leurs états, leurs compteurs, l'identité et la date du traitement ainsi que toute métadonnée permettant de déduire leur existence. Ces données ne sont pas incluses dans le modèle de données destiné à l'impression, et pas seulement masquées par CSS. Le feu tricolore, les effectifs de criticité et le compteur des actions en retard restent inchangés. Le statut métier de l'action demeure un champ distinct des demandes et peut être imprimé dans la liste conformément au périmètre existant.

La présentation imprimable est construite à partir d'une sélection explicite des champs autorisés, avec une réponse serveur dédiée aux données imprimables lorsque cela est nécessaire. Masquer les commentaires par une règle de style d'impression ne suffit pas.

Cela ne constitue pas un générateur de rapports PDF : le navigateur reste chargé de l'impression.

Il n'est pas possible d'empêcher un administrateur autorisé de réaliser une capture d'écran, une copie manuelle ou d'imprimer un contenu externe à cette présentation.

### Scénarios

#### SC-01 — Impression du tableau de bord

**Given** un administrateur actif consulte son tableau de bord
**When** il utilise la fonction d'impression du navigateur
**Then** le feu tricolore est présent dans l'aperçu avant impression avec les catégories Critique, Majeur et Acceptable et leurs effectifs
**And** le compteur des actions en retard est présent
**And** le résumé synthétique tient sur une page A4
**And** la présentation est lisible sur papier.

Aucune information de demande (section, contenu, état, compteur, auteur/date de traitement ou autre métadonnée) ne figure dans les données imprimables ni dans leur rendu (CR-04/Q73).

**Source :** CR-02/Q46, CR-03/Q65.

#### SC-02 — Impression de la cartographie des actifs

**Given** un administrateur actif consulte la cartographie des actifs
**When** il utilise la fonction d'impression du navigateur
**Then** les informations métier présentes dans la vue consultée restent lisibles
**And** les libellés des actifs sont identifiables
**And** les indications relatives aux données sensibles restent compréhensibles lorsqu'elles figurent dans cette vue
**And** aucune description détaillée des risques n'est présente
**And** les informations essentielles ne sont pas masquées ou tronquées par la présentation d'impression.

**Source :** CR-02/Q46, CR-03/Q65.
**Justification :** adapter l'impression aux informations métier de la cartographie.

#### SC-03 — Impression de la liste des actions

**Given** un administrateur actif consulte la liste des actions
**When** il utilise la fonction d'impression du navigateur
**Then** toutes les actions correspondant aux filtres sont présentes, indépendamment de la pagination de l'écran
**And** les informations métier affichées, notamment les libellés, échéances, statuts et assignés, restent lisibles
**And** les indications de retard restent compréhensibles sur papier.

**Source :** CR-02/Q46, CR-03/Q65.

#### SC-04 — Adaptation de la présentation au papier

**Given** un administrateur consulte l'un des écrans imprimables
**When** il ouvre l'aperçu avant impression
**Then** les éléments de navigation et commandes interactives non nécessaires à la lecture sont masqués
**And** le titre de l'écran permet d'identifier le document imprimé
**And** les informations métier essentielles restent présentes
**And** aucun élément d'interface ne masque le contenu destiné à être imprimé.

**Source :** déduit — CR-02/Q46.
**Justification :** produire une impression propre plutôt qu'une reproduction brute de l'interface interactive.

#### SC-05 — Impression de contenus sur plusieurs pages

**Given** un écran imprimable contient davantage d'informations qu'une seule page ne peut en contenir
**When** l'administrateur ouvre l'aperçu avant impression
**Then** le contenu peut se répartir sur plusieurs pages papier
**And** ni la pagination de la liste à l'écran ni la pagination physique sur papier n'entraîne la perte d'une ligne attendue
**And** aucune ligne n'est imprimée en double
**And** les lignes et informations restent identifiables.

**Source :** CR-03/Q65 ; déduit — CR-02/Q46.
**Justification :** préserver la lisibilité lorsque la quantité de données augmente.

#### SC-06 — Lisibilité sans impression couleur

**Given** un écran imprimable contient des indications de criticité, de sensibilité ou de retard
**When** l'administrateur imprime cet écran en niveaux de gris
**Then** ces indications restent compréhensibles grâce à leurs libellés ou autres repères visuels
**And** la compréhension ne dépend pas exclusivement de la couleur.

**Source :** CR-03/Q65 ; déduit — CR-02/Q41, CR-02/Q46.
**Justification :** garantir une restitution compréhensible sur une imprimante monochrome.

#### SC-07 — Respect des droits d'accès lors de l'impression

**Given** un utilisateur consulte un écran autorisé
**When** il utilise la fonction d'impression du navigateur
**Then** seules les informations auxquelles il dispose d'un accès autorisé peuvent être présentes dans le contenu imprimable
**And** aucune donnée administrative supplémentaire n'est chargée pour les besoins de l'impression d'un écran contributeur
**And** aucune information relative aux risques traités n'est transmise à un contributeur
**And** aucun commentaire ni détail des risques n'est présent dans le contenu imprimable.

La fonction d'impression du navigateur reste utilisable sur les pages accessibles au contributeur. Cette spécification n'impose pas de présentation d'impression dédiée pour ses écrans.

**Source :** CR-03/Q65 ; déduit — CR-02/Q43, CR-02/Q46, CT-02.
**Justification :** l'impression ne doit pas introduire un accès supplémentaire aux données.

#### SC-08 — Respect du périmètre sans export dédié

**Given** un administrateur souhaite obtenir une restitution papier d'un écran principal
**When** il utilise les possibilités d'impression proposées par son navigateur
**Then** il peut obtenir une présentation lisible sans recourir à un générateur de rapports propre à SecuTrack
**And** aucun mécanisme dédié d'export CSV ou PDF n'est nécessaire.

L'éventuelle possibilité offerte par le navigateur d'enregistrer son impression dans un fichier PDF ne constitue pas une fonctionnalité d'export développée dans SecuTrack.

**Source :** CR-02/Q46.

#### SC-09 — Exclusion des informations confidentielles

**Given** un écran administratif comporte des informations autorisées à l'écran mais exclues du périmètre imprimable
**When** l'utilisateur ouvre la présentation imprimable
**Then** aucun commentaire partagé ou réservé au bureau n'est présent dans le contenu imprimable
**And** aucune description détaillée de risque ou de point faible n'est présente
**And** les indicateurs agrégés du feu tricolore restent visibles
**And** la présentation respecte les droits de l'utilisateur.

Aucune information de demande (section, contenu, état, compteur, auteur/date de traitement ou autre métadonnée) ne figure dans les données imprimables ni dans leur rendu (CR-04/Q73).

**Source :** CR-03/Q65, CR-03/Q66.

### Critères de validation de l'impression

Le format A4 constitue le format de référence pour les tests d'impression.

L'orientation portrait ou paysage peut être retenue selon la nature de l'écran, sous réserve que les informations métier essentielles restent lisibles.

Les vérifications portent sur l'aperçu avant impression et sur le rendu imprimé ou enregistré par la fonction d'impression du navigateur.

Ces critères constituent des décisions de conception déduites du besoin d'utilisation sur papier.

### Cas limites

- **Écran sans donnée :** le titre et l'état vide restent compréhensibles.
- **Libellé long :** les informations essentielles ne sont pas tronquées de manière irréversible.
- **Contenu sur plusieurs pages :** la pagination ne provoque pas de perte d'information.
- **Impression monochrome :** les indications métier ne reposent pas uniquement sur la couleur.
- **Vue filtrée :** l'impression comprend toutes les lignes correspondant aux filtres de la vue consultée.
- **Liste paginée à l'écran :** toutes les lignes filtrées sont imprimées, y compris celles des autres pages de l'écran.
- **Annulation de l'impression :** aucune donnée métier n'est modifiée.
- **Retour à l'écran après impression :** les fonctionnalités interactives restent utilisables.

### Ce que la spec ne couvre pas

- Les exports CSV.
- Les rapports PDF générés par l'application.
- Les modèles de rapports personnalisables.
- L'impression automatique ou planifiée.
- L'envoi de documents par e-mail.
- La gestion des imprimantes et de leurs pilotes.
- La maîtrise de la diffusion physique des documents après impression.

### Questions arbitrées

- **QO-UI-02-01 — Fermée (CR-03/Q65, CR-03/Q66).**
  L'impression comprend toutes les lignes correspondant aux filtres sélectionnés, y compris celles qui ne sont pas présentes sur la page actuellement affichée.
  Les commentaires et les descriptions détaillées des risques sont exclus.
  Les impressions restent compréhensibles en noir et blanc.

### Maquettes associées

Des représentations de la présentation imprimable devront être associées aux écrans suivants :

- tableau de bord administrateur ;
- cartographie des actifs ;
- liste des actions correctives.

Les références précises seront renseignées lors de l'actualisation des maquettes dans docs/maquettes/.

### Specs liées

- SPEC-ASSET-01 — Saisie et évaluation d'un actif en langage naturel.
- SPEC-ASSET-02 — Signalétique RGPD / Données sensibles.
- SPEC-RISK-02 — Tableau de bord « Feu Tricolore ».
- SPEC-ACTION-01 — Création, assignation et gestion des actions.
- SPEC-ACTION-02 — Marquage et affichage des actions en retard.
