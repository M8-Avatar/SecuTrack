# SecuTrack

<!-- À RÉDIGER PAR ARNAUD : présentation du projet (client, besoin, périmètre V1, public visé). -->

Dépôt du projet SecuTrack. Il contient l'analyse, la conception, les tests et le code,
et sert de support au dossier de projet CDA.

---

## 1. Démarche

<!-- À RÉDIGER PAR ARNAUD : répartition des rôles entre toi et l'IA, règles que tu t'imposes. -->

---

## 2. Arborescence

```text
.
├── README.md
├── docs/
│   ├── compte-rendu-entretien-01.md   entretiens client (questions Qnn)
│   ├── compte-rendu-entretien-02.md
│   ├── cahier-des-charges.md          exigences REQ-xxx (v2.2)
│   ├── analyse-impact-v1.2-vers-v2.2.md
│   ├── architecture.md
│   ├── matrice-rbac.md
│   ├── mld.md
│   ├── traceability.md                GÉNÉRÉ, ne pas éditer
│   ├── adr/                           décisions d'architecture (ADR-nnn)
│   ├── uml/                           cas d'utilisation, domaine, MCD, séquences
│   ├── maquettes/
│   └── archives/                      versions abandonnées, pour l'historique
├── specs/                             SPEC-<DOM>-nn, un fichier par domaine
│   ├── auth.md
│   ├── asset.md
│   ├── risk.md
│   └── action.md
├── tests/
│   └── cases/                         CASE-<DOM>-nn.md, un fichier par cas
├── prisma/
│   └── schema.prisma                  modèle relationnel (PostgreSQL)
├── src/
└── tools/
    └── traceability.sh
```

Domaines : `AUTH`, `ASSET`, `RISK`, `ACTION`.

---

## 3. Identifiants et traçabilité

La chaîne complète part d'un échange consigné avec le client :

```text
CR-01/Q11 → REQ-007 → SPEC-ACTION-02 → CASE-ACTION-02 → test → code → commit
```

| Niveau | Format | Où il est défini | Ce qu'il doit citer |
|---|---|---|---|
| Échange | `CR-01/Q07` | `docs/compte-rendu-entretien-nn.md` | — |
| Exigence fonctionnelle | `REQ-0nn` | `docs/cahier-des-charges.md` | un `CR-nn/Qnn`, ou `déduit` + justification |
| Exigence non fonctionnelle | `REQ-1nn` | `docs/cahier-des-charges.md` | idem |
| Contrainte | `CT-nn` | `docs/cahier-des-charges.md` | idem |
| Spécification | `SPEC-<DOM>-nn` | `specs/<domaine>.md`, en titre de section | au moins un `REQ` |
| Cas de test | `CASE-<DOM>-nn` | `tests/cases/CASE-<DOM>-nn.md` | au moins un `SPEC` |
| Test automatisé | l'ID `CASE` dans le nom du test | `tests/` | — |
| Commit | l'ID `SPEC` dans le message | git | — |

Règles de numérotation :

- les identifiants `REQ` du cahier v2.2 sont figés ; un identifiant retiré (REQ-008) n'est jamais réattribué ;
- les questions ouvertes d'une spec se notent `QO-<DOM>-nn-mm` (jamais `QO-SPEC-…`, que le script prendrait pour une spec) ;
- dans une section `SPEC`, ne citer un `REQ` que s'il est réellement couvert : toute mention compte comme couverture.

### Vérifier la chaîne

```bash
bash tools/traceability.sh            # régénère docs/traceability.md
bash tools/traceability.sh --check    # sort en erreur si rupture
```

Une rupture est un maillon vide : exigence sans source, source citée absente des
comptes rendus, spec sans cas de test, cas sans test automatisé, `REQ` qu'aucune
spec ne couvre, cas de test orphelin.

---

## 4. Commits

```text
<type>(<domaine>): <SPEC-ID> <description courte à l'impératif>

<pourquoi, si ce n'est pas évident>

Generated-by: <outil>          ← uniquement si le contenu a été produit par un agent
```

Types : `spec`, `design`, `test`, `feat`, `fix`, `docs`, `chore`.
Domaines : `auth`, `asset`, `risk`, `action`.

```text
spec(action): SPEC-ACTION-02 marquage et affichage des actions en retard
test(risk): CASE-RISK-01 frontières de la matrice de criticité
```

Activer le gabarit : `git config commit.template .gitmessage`

---

## 5. Installation et lancement

<!-- À RÉDIGER (étape 8) : prérequis, docker compose, variables d'environnement (.env.example), commandes. -->
