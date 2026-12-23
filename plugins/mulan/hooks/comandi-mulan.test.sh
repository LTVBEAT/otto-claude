#!/bin/bash
# Prova l'hook dei comandi di Mulan: bash plugins/mulan/hooks/comandi-mulan.test.sh
set -u
QUI=$(cd "$(dirname "$0")" && pwd)
ERRORI=0
prova() { # $1 prompt, $2 testo atteso nell'uscita ("" = uscita vuota)
  local uscita
  uscita=$(printf '{"session_id":"s1","prompt":"%s"}' "$1" | CLAUDE_PLUGIN_DATA="$(mktemp -d)" bash "$QUI/comandi-mulan.sh")
  if [ -z "$2" ]; then
    [ -z "$uscita" ] || { echo "FAIL «$1»: atteso niente, uscito: $uscita"; ERRORI=1; }
  else
    printf '%s' "$uscita" | grep -qF -- "$2" || { echo "FAIL «$1»: manca «$2»"; ERRORI=1; }
  fi
}
prova "/mulan doctor" "stato_mulan"
prova "/mulan:mulan doctor" "stato_mulan"
prova "/mulan help" "chiedi a Mulan"
prova "/mulan help" "Claude scrive subito"
prova "/mulan help" "Dai questo file a Mulan"
prova "/mulan help" "dati personali"
printf '{"session_id":"s1","prompt":"/mulan help"}' | CLAUDE_PLUGIN_DATA="$(mktemp -d)" bash "$QUI/comandi-mulan.sh" \
  | grep -qi "finestra" && { echo "FAIL «/mulan help»: parla ancora della finestra"; ERRORI=1; }
prova "/mulan on" ""
prova "ciao" ""
prova "/otto doctor" ""
prova "puoi fare /mulan doctor per me" ""
prova "/MULAN DOCTOR" "stato_mulan"
for c in doctor help; do
  printf '{"session_id":"s1","prompt":"/mulan %s"}' "$c" | CLAUDE_PLUGIN_DATA="$(mktemp -d)" bash "$QUI/comandi-mulan.sh" \
    | python3 -c 'import json,sys; json.load(sys.stdin)' || { echo "FAIL: uscita di $c non è JSON valido"; ERRORI=1; }
done
[ $ERRORI -eq 0 ] && echo "ok"
exit $ERRORI
