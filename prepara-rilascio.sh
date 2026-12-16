#!/bin/bash
# Copyright (C) 2026 Santo Damigella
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
# prepara-rilascio.sh
# Prepara la ISO di IA Linux per la pubblicazione:
#  - calcola la somma di controllo (SHA256)
#  - se il file supera 2 GiB (limite di GitHub) crea anche le parti da caricare
#  - firma la somma con GPG, se hai una chiave
set -u
OUT="$HOME/distro/out"
REL="$HOME/distro/rilascio"

ISO=$(ls -1 "$OUT"/ialinux-*.iso 2>/dev/null | tail -1)
if [ -z "$ISO" ]; then
    echo "ERRORE: non trovo nessuna ISO ialinux-*.iso in $OUT"
    exit 1
fi
NOME=$(basename "$ISO")
DIM=$(stat -c %s "$ISO")
mkdir -p "$REL"
rm -f "$REL"/SHA256SUMS* "$REL"/*.part*

echo "ISO: $NOME"
echo "Dimensione: $(( DIM / 1024 / 1024 )) MiB"

echo "== Somma di controllo (ci vuole un po') =="
( cd "$OUT" && sha256sum "$NOME" ) > "$REL/SHA256SUMS"
cat "$REL/SHA256SUMS"

LIMITE=$(( 2 * 1024 * 1024 * 1024 ))
if [ "$DIM" -ge "$LIMITE" ]; then
    echo "== Il file supera 2 GiB: lo divido in parti per GitHub =="
    split -b 1900M -d -a 2 "$ISO" "$REL/$NOME.part"
    ( cd "$REL" && sha256sum "$NOME".part* > SHA256SUMS-PARTI )
    echo "Parti create in $REL"
    echo "Chi scarica le parti le riunisce con:  cat $NOME.part* > $NOME"
else
    echo "Il file e sotto i 2 GiB: puo andare cosi com'e anche su GitHub."
fi

if command -v gpg >/dev/null 2>&1 && gpg --list-secret-keys 2>/dev/null | grep -q sec; then
    echo "== Firma GPG =="
    gpg --armor --detach-sign "$REL/SHA256SUMS" && echo "Creato SHA256SUMS.asc"
else
    echo "(nessuna chiave GPG trovata: la firma e facoltativa)"
fi

echo
echo "FATTO. In $REL trovi i file da pubblicare insieme alla ISO:"
ls -lh "$REL"
