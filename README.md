# IA Linux

Una distribuzione Linux leggera basata su **Arch Linux**, pensata per usare l'intelligenza artificiale in locale.
Desktop **JWM** con pannello in alto, dock in basso e quattro temi colore (blu, viola, verde, chiaro).

> IA Linux è un progetto indipendente: **non è affiliato né approvato dal progetto Arch Linux**.
> "Arch Linux" è un marchio dei rispettivi proprietari.

## Cosa include
- Installer grafico **Calamares** (pulsante INSTALLA nella ISO live)
- Desktop leggero: JWM, tint2, Plank, picom, rofi
- Audio con **PipeWire**, codec multimediali, gestore file con accesso agli altri dischi
- Wi-Fi con NetworkManager
- **Ollama** (solo processore) già nella ISO
- **LM Studio**: non incluso, si scarica dal sito ufficiale con un clic (menu Intelligenza artificiale)
- Strumenti per scegliere tema e colori, schermo e risoluzione, rete, audio e dischi

## Requisiti
- PC a 64 bit; consigliati almeno 8 GB di RAM per i modelli di IA (16 GB per modelli più grandi)
- Una chiavetta USB (con [Ventoy](https://www.ventoy.net) basta copiare il file ISO)
- Per installare su una chiavetta o su un disco: almeno 20 GB liberi

## Come si usa
1. Scarica la ISO e controlla la somma di controllo:
   `sha256sum -c SHA256SUMS`
2. Copiala sulla chiavetta Ventoy, oppure scrivila con un programma a tua scelta.
3. Avvia il PC dalla chiavetta (se il PC è recente, in modalità UEFI).
4. Prova il sistema dal vivo, poi clicca **INSTALLA**.

## Intelligenza artificiale in locale
- **Ollama**: menu *Intelligenza artificiale → Ollama (terminale)*, poi `ollama pull NOME`.
- **LM Studio**: menu *Intelligenza artificiale → LM Studio* (al primo avvio lo scarica).
- Nella ISO live i modelli si salvano sulla chiavetta, nella cartella `ARCH-IA` (per ora si chiama così).

## Problemi noti
- Il dock resta in stile vetro anche cambiando tema.
- Alcune chiavette Wi-Fi (soprattutto Realtek vecchie) possono richiedere driver aggiuntivi.
- Il progetto è giovane: aspettati qualche difetto. Nel menu *Impostazioni → Salva log installazione* c'è uno strumento per raccogliere le informazioni utili a segnalare un errore.

## Licenza
Gli script e le configurazioni di questo progetto sono software libero, rilasciati con licenza **GNU General Public License, versione 3 o successiva (GPL-3.0-or-later)**. Il testo completo è nel file `LICENSE`.
I programmi inclusi nella ISO mantengono le loro licenze originali; i sorgenti dei pacchetti sono quelli delle distribuzioni Arch Linux.

## Segnalazioni
Apri una segnalazione (*Issue*) con una descrizione del problema e, se possibile, il file creato da *Salva log installazione*.
