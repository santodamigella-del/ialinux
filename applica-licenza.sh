#!/bin/bash
# applica-licenza.sh
# Mette la licenza GPL v3 (o successiva) nel progetto:
#  - scarica il testo ufficiale in un file LICENSE
#  - aggiunge l'intestazione standard in cima agli script
# Uso: bash applica-licenza.sh [cartella-del-progetto]   (di default la cartella corrente)
set -u
DIR="${1:-.}"
cd "$DIR" || { echo "Cartella non trovata: $DIR"; exit 1; }

read -r -p "Nome dell'autore (come vuoi comparire): " AUTORE
if [ -z "$AUTORE" ]; then
    echo "Serve un nome."
    exit 1
fi
ANNO=$(date +%Y)

echo "== 1/2 Testo ufficiale della GPL v3 =="
ok_testo() { [ -s "$1" ] && grep -q "GNU GENERAL PUBLIC LICENSE" "$1" && grep -q "Version 3" "$1"; }
TROVATA=0

# a) copia gia presente sul sistema (pacchetto "licenses")
SISTEMA=/usr/share/licenses/common/GPL3/license.txt
if [ -f "$SISTEMA" ] && ok_testo "$SISTEMA"; then
    cp "$SISTEMA" LICENSE && TROVATA=1 && echo "   copiata dal sistema: $SISTEMA"
fi

# b) da internet: sito GNU, poi il tuo repository su GitHub
if [ "$TROVATA" = 0 ]; then
    for URL in https://www.gnu.org/licenses/gpl-3.0.txt \
               https://raw.githubusercontent.com/santodamigella-del/ialinux/main/LICENSE; do
        echo "   provo: $URL"
        if command -v curl >/dev/null 2>&1; then
            curl -L --fail -sS -o LICENSE "$URL"
        elif command -v wget >/dev/null 2>&1; then
            wget -q -O LICENSE "$URL"
        else
            echo "   ne curl ne wget sono installati"
            break
        fi
        if ok_testo LICENSE; then TROVATA=1; echo "   scaricato"; break; fi
    done
fi

if [ "$TROVATA" = 0 ]; then
    rm -f LICENSE
    echo "ERRORE: non riesco a ottenere il testo della GPL."
    echo "Prova a mano:  curl -L https://www.gnu.org/licenses/gpl-3.0.txt -o LICENSE"
    echo "(e guarda il messaggio di errore che stampa)"
    exit 1
fi
echo "   LICENSE pronto ($(wc -l < LICENSE) righe)"

echo "== 2/2 Intestazione negli script =="
HEAD=$(mktemp)
cat > "$HEAD" <<EOF2
# Copyright (C) $ANNO $AUTORE
#
# Questo programma e software libero: puoi ridistribuirlo e/o modificarlo
# secondo i termini della GNU General Public License come pubblicata dalla
# Free Software Foundation, versione 3 della licenza o (a tua scelta)
# qualsiasi versione successiva.
#
# Questo programma e distribuito nella speranza che sia utile, ma SENZA
# ALCUNA GARANZIA; senza neppure la garanzia implicita di COMMERCIABILITA
# o di IDONEITA PER UNO SCOPO PARTICOLARE. Vedi la GNU General Public
# License per maggiori dettagli. Il testo completo e nel file LICENSE.
#
# SPDX-License-Identifier: GPL-3.0-or-later
EOF2
for f in sistema-iso-*.sh prepara-rilascio.sh applica-licenza.sh; do
    [ -f "$f" ] || continue
    if grep -q "SPDX-License-Identifier: GPL-3.0-or-later" "$f"; then
        echo "   $f: gia presente"
    else
        sed -i "1r $HEAD" "$f"
        echo "   $f: intestazione aggiunta"
    fi
done
rm -f "$HEAD"

echo
echo "FATTO. Metti anche il file LICENSE nel repository insieme al README."
