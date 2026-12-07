#!/usr/bin/env bash
#
# Génère docs/traceability.md et vérifie la chaîne de traçabilité.
#
#   ./tools/traceability.sh           régénère la matrice
#   ./tools/traceability.sh --check   régénère et sort en erreur s'il y a une rupture
#
# Conventions attendues (voir README §4) :
#   docs/compte-rendu-entretien-nn.md  questions numérotées Qnn
#   docs/cahier-des-charges.md         REQ-nnn, chacune citant CR-nn/Qnn ou « déduit »
#   specs/<domaine>.md                 sections titrées SPEC-<DOM>-nn, citant au moins un REQ
#   docs/adr/ADR-nnn-*.md              « **Statut :** » et, si l'ADR couvre des exigences,
#                                      une ligne « **Exigences couvertes :** REQ-nnn, … »
#   tests/cases/CASE-<DOM>-nn.md       un fichier par cas, citant au moins un SPEC
#   tests/**                           le nom du test contient l'ID CASE
#   git log                            le message de commit contient l'ID SPEC
#
# Les identifiants sont reconnus avec « - » ou « _ » comme séparateur, parce que
# la plupart des langages n'acceptent pas le tiret dans un nom de fonction :
# CASE-CANCEL-11 et test_CASE_CANCEL_11_... désignent le même cas.

set -u

cd "$(dirname "$0")/.." || exit 1

CDC="docs/cahier-des-charges.md"
OUT="docs/traceability.md"
CHECK=0
[ "${1:-}" = "--check" ] && CHECK=1

RX_REQ='REQ-[0-9][0-9][0-9]'
RX_SPEC='SPEC-[A-Z0-9]+-[0-9][0-9]'
RX_CASE_ANY='CASE[-_][A-Z0-9]+[-_][0-9][0-9]'
RX_SRC='CR-[0-9][0-9]/Q[0-9][0-9]'
RX_DEDUIT='d[ée]duit'

ruptures=0
warn() { printf 'RUPTURE  %s\n' "$1" >&2; ruptures=$((ruptures + 1)); }

# Fichiers de tests automatisés : tout tests/ sauf les cas de test et les gabarits.
test_files=$(find tests -type f ! -path 'tests/cases/*' ! -name 'TEMPLATE.md' 2>/dev/null)

# --- SPEC -> REQ ------------------------------------------------------------
# Une spécification commence à un titre de niveau 1 ou 2 qui contient son ID
# (« ## SPEC-ACTION-02 — … ») et s'arrête au titre de niveau 1 ou 2 suivant.
# Tous les REQ cités dans cette section lui sont rattachés, y compris plusieurs
# sur la même ligne. Une référence à une autre SPEC dans le corps du texte
# (« voir SPEC-ACTION-03 ») ne change pas la section en cours.
pairs_spec_req=$(
  awk '
    FNR == 1 { cur = "" }
    /^##?[^#]/ {
      cur = ""
      if (match($0, /SPEC-[A-Z0-9]+-[0-9][0-9]/)) cur = substr($0, RSTART, RLENGTH)
    }
    cur != "" {
      line = $0
      while (match(line, /REQ-[0-9][0-9][0-9]/)) {
        print cur "\t" substr(line, RSTART, RLENGTH)
        line = substr(line, RSTART + RLENGTH)
      }
    }
  ' specs/*.md 2>/dev/null | sort -u
)

# --- SPEC -> CASE -----------------------------------------------------------
pairs_spec_case=""
for f in tests/cases/CASE-*.md; do
  [ -e "$f" ] || continue
  cid=$(basename "$f" .md)
  refs=$(grep -ohE "$RX_SPEC" "$f" 2>/dev/null | sort -u)
  if [ -z "$refs" ]; then
    warn "$cid ne cite aucune spécification"
    continue
  fi
  for sp in $refs; do
    pairs_spec_case="${pairs_spec_case}${sp}	${cid}
"
  done
done

# --- ADR -> REQ -------------------------------------------------------------
# Une décision d'architecture couvre une exigence seulement si elle la déclare
# sur sa ligne « **Exigences couvertes :** ». Une simple mention de REQ-nnn
# ailleurs dans l'ADR ne vaut pas couverture. Seul un ADR au statut « accepté »
# couvre ; un ADR « proposé » est signalé, un ADR « remplacé » est ignoré.
# C'est une couverture de conception : elle ne prouve ni l'implémentation ni un
# test, et aucun cas de test n'est exigé pour un ADR.
adr_rows=$(
  for f in docs/adr/ADR-[0-9][0-9][0-9]-*.md; do
    [ -e "$f" ] || continue
    id=$(basename "$f" | grep -oE '^ADR-[0-9]{3}')
    [ "$id" = "ADR-000" ] && continue
    # Statut normalisé (minuscules, espaces réduits), puis comparé strictement :
    # « accepté sous réserve » ou « acceptée » ne valent pas « accepté ».
    statut=$(grep -m1 -E '^\*\*Statut ?:\*\*' "$f" \
      | sed -E 's/^\*\*Statut ?:\*\*//; s/É/é/g; s/[[:space:]]+/ /g; s/^ //; s/ $//' \
      | tr 'A-Z' 'a-z')
    case "$statut" in
      "accepté")                   st="accepté" ;;
      "proposé")                   st="proposé" ;;
      "remplacé"|"remplacé par "*) st="remplacé" ;;
      *)                           st="inconnu" ;;
    esac
    reqs=$(grep -E '^\*\*Exigences couvertes ?:\*\*' "$f" | grep -oE 'REQ-[0-9]{3}' | sort -u | paste -sd' ' -)
    printf '%s\t%s\t%s\t%s\n' "$id" "$st" "${reqs:--}" "${statut:--}"
  done
)
while IFS="$(printf '\t')" read -r id st _ raw; do
  [ "$st" = "inconnu" ] && [ "$raw" = "-" ] && raw="vide"
  [ "$st" = "inconnu" ] && warn "$id a un statut non reconnu (« $raw ») : attendu proposé, accepté ou remplacé par ADR-nnn"
done <<EOF_ADR
$adr_rows
EOF_ADR
adr_accepted_reqs=$(printf '%s\n' "$adr_rows" | awk -F'\t' '$2 == "accepté" { print $3 }' | tr ' ' '\n' | grep -E '^REQ-' | sort -u)
adr_proposed_reqs=$(printf '%s\n' "$adr_rows" | awk -F'\t' '$2 == "proposé" { print $3 }' | tr ' ' '\n' | grep -E '^REQ-' | sort -u)

# --- Matrice ----------------------------------------------------------------
specs=$(grep -rhoE "$RX_SPEC" specs 2>/dev/null | sort -u)
[ -z "$specs" ] && warn "aucune spécification trouvée dans specs/"

{
  echo "<!-- Généré par tools/traceability.sh — ne pas éditer à la main. -->"
  echo
  echo "# Matrice de traçabilité"
  echo
  echo "| SPEC | REQ | Cas de test | Tests | Commits |"
  echo "|---|---|---|---|---|"

  for spec in $specs; do
    reqs=$(printf '%s\n' "$pairs_spec_req" | awk -F'\t' -v s="$spec" '$1 == s { print $2 }' | sort -u | paste -sd' ' -)
    cases=$(printf '%s\n' "$pairs_spec_case" | awk -F'\t' -v s="$spec" '$1 == s { print $2 }' | sort -u)

    ntests=0
    for cid in $cases; do
      rx=$(printf '%s' "$cid" | sed 's/-/[-_]/g')
      n=$(printf '%s\n' "$test_files" | tr '\n' '\0' | xargs -0 grep -lIE "$rx" 2>/dev/null | grep -c .)
      ntests=$((ntests + n))
    done

    ncommits=0
    [ -d .git ] && ncommits=$(git log --oneline --grep="$spec" 2>/dev/null | grep -c .)

    [ -z "$reqs" ]  && { warn "$spec ne cite aucune exigence"; reqs="—"; }
    [ -z "$cases" ] && warn "$spec n'est couverte par aucun cas de test"
    [ "$ntests" -eq 0 ] && warn "$spec n'a aucun test automatisé"

    cases_cell=$(printf '%s\n' "$cases" | paste -sd' ' -)
    [ -z "$cases_cell" ] && cases_cell="—"

    printf '| %s | %s | %s | %s | %s |\n' "$spec" "$reqs" "$cases_cell" "$ntests" "$ncommits"
  done

  if [ -n "$adr_rows" ]; then
    echo
    echo "## Couverture de conception (ADR)"
    echo
    echo "Un ADR accepté couvre les exigences qu'il déclare. Ce n'est ni une preuve d'implémentation ni un test."
    echo
    echo "| ADR | Statut | Exigences couvertes |"
    echo "|---|---|---|"
    printf '%s\n' "$adr_rows" | while IFS="$(printf '\t')" read -r id st reqs _; do
      [ -z "$id" ] && continue
      [ "$reqs" = "-" ] && reqs="—"
      printf '| %s | %s | %s |\n' "$id" "$st" "$reqs"
    done
  fi
} > "$OUT"

# --- Exigences non couvertes ------------------------------------------------
if [ -f "$CDC" ]; then
  for req in $(grep -ohE "$RX_REQ" "$CDC" 2>/dev/null | sort -u); do
    grep -rqE "$req" specs 2>/dev/null && continue
    printf '%s\n' "$adr_accepted_reqs" | grep -qx "$req" && continue
    if printf '%s\n' "$adr_proposed_reqs" | grep -qx "$req"; then
      warn "$req n'est couverte que par un ADR au statut « proposé »"
    else
      warn "$req n'est couverte par aucune spécification ni ADR accepté"
    fi
  done
fi

# --- REQ -> échange consigné ------------------------------------------------
# Chaque exigence cite soit un échange d'entretien (CR-nn/Qnn), soit « déduit ».
# Une règle métier qui ne vient d'aucun échange consigné ne vient de nulle part.
ndeduits=0
if [ -f "$CDC" ]; then
  while IFS= read -r line; do
    req=$(printf '%s\n' "$line" | grep -oE "$RX_REQ" | head -1)
    [ -z "$req" ] && continue
    src=$(printf '%s\n' "$line" | grep -oE "$RX_SRC" | head -1)
    if [ -n "$src" ]; then
      cr=${src%%/*}
      q=${src##*/}
      f="docs/compte-rendu-entretien-${cr#CR-}.md"
      if [ ! -f "$f" ]; then
        warn "$req cite $src, mais $f n'existe pas"
      elif ! grep -q "$q" "$f"; then
        warn "$req cite $src, mais $q est absent de $f"
      fi
    elif printf '%s\n' "$line" | grep -qiE "$RX_DEDUIT"; then
      ndeduits=$((ndeduits + 1))
    else
      warn "$req ne cite aucune source (ni CR-nn/Qnn, ni « déduit »)"
    fi
  done < "$CDC"
fi

# --- Cas de test référencés dans les tests mais non définis -----------------
used=$(printf '%s\n' "$test_files" | tr '\n' '\0' | xargs -0 grep -hoIE "$RX_CASE_ANY" 2>/dev/null | tr '_' '-' | sort -u)
for cid in $used; do
  [ -f "tests/cases/$cid.md" ] || warn "$cid est utilisé dans les tests mais n'est défini nulle part"
done

# --- Sortie -----------------------------------------------------------------
echo "$OUT régénéré."
if [ "$ndeduits" -gt 0 ]; then
  echo "$ndeduits exigence(s) marquée(s) « déduit » — à justifier, ce n'est pas une rupture."
fi
if [ "$ruptures" -gt 0 ]; then
  echo "$ruptures rupture(s) de traçabilité." >&2
  [ "$CHECK" -eq 1 ] && exit 1
fi
exit 0
