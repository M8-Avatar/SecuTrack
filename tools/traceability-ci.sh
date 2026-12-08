#!/usr/bin/env bash
#
# Contrôle de traçabilité pour l'intégration continue.
#
#   ./tools/traceability-ci.sh
#
# Lance tools/traceability.sh, puis compare ses ruptures à la liste acceptée
# (tools/traceability-ruptures-acceptees.txt). Sort en erreur si une rupture
# nouvelle apparaît ou si une rupture acceptée a disparu sans que la liste
# soit mise à jour.
#
# Attention : comme traceability.sh, ce script régénère docs/traceability.md.
# Ne commitez pas ce fichier s'il a été régénéré depuis un clone partiel
# (les compteurs de commits y seraient faux).

set -u

cd "$(dirname "$0")/.." || exit 1

REF="tools/traceability-ruptures-acceptees.txt"

if [ ! -f "$REF" ]; then
  echo "::error::$REF est introuvable."
  exit 1
fi

actuelles=$(bash tools/traceability.sh 2>&1 >/dev/null \
  | sed -n 's/^RUPTURE  //p' | sort -u)
acceptees=$(grep -vE '^[[:space:]]*(#|$)' "$REF" | sort -u)

nouvelles=$(comm -23 <(printf '%s\n' "$actuelles") <(printf '%s\n' "$acceptees") | grep -v '^$')
disparues=$(comm -13 <(printf '%s\n' "$actuelles") <(printf '%s\n' "$acceptees") | grep -v '^$')

nb_actuelles=$(printf '%s\n' "$actuelles" | grep -c .)
echo "$nb_actuelles rupture(s) signalée(s) par traceability.sh."

statut=0

if [ -n "$nouvelles" ]; then
  statut=1
  echo
  echo "Ruptures nouvelles (absentes de $REF) :"
  while IFS= read -r r; do
    echo "::error title=Rupture nouvelle::$r"
  done <<<"$nouvelles"
  echo "Corrigez-les, ou acceptez-les explicitement en les ajoutant à $REF."
fi

if [ -n "$disparues" ]; then
  statut=1
  echo
  echo "Ruptures résolues (encore présentes dans $REF) :"
  while IFS= read -r r; do
    echo "::error title=Rupture résolue::$r"
  done <<<"$disparues"
  echo "Bonne nouvelle : retirez ces lignes de $REF."
fi

[ "$statut" -eq 0 ] && echo "Aucun écart avec la liste des ruptures acceptées."
exit "$statut"
