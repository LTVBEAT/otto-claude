# Otto in Claude Code

Parla con **Otto**, l'agente di LTV, direttamente da Claude Code: account Meta e Google Ads dei
clienti, report, copy, knowledge. È lo stesso Otto di Slack.

## Installazione (1 minuto)

**Ti serve:** Claude Code e il tuo **token personale di Otto**, che ti dà Max.

**1.** Incolla una riga e premi Invio.

**Mac**: apri l'app **Terminale**:

```
curl -fsSL https://raw.githubusercontent.com/LTVBEAT/otto-claude/main/installa.sh | bash
```

**Windows**: apri **PowerShell** (menu Start, scrivi «PowerShell»):

```
irm https://raw.githubusercontent.com/LTVBEAT/otto-claude/main/installa.ps1 | iex
```

**2.** Quando chiede il token, incollalo e premi Invio. Mentre incolli non vedi niente (sul Mac) o
vedi solo asterischi (su Windows): è normale. Il token resta salvato, non dovrai più inserirlo.

**3.** Chiudi e riapri Claude Code (terminale o app) e scrivi:

> chiedi a Otto come vanno gli account di TKART questa settimana

Fatto. Gli script sono leggibili qui sopra, `installa.sh` e `installa.ps1`: aggiungono il catalogo,
installano il plugin, accendono gli aggiornamenti automatici, controllano che il token funzioni e lo
salvano. Su Windows, se il primo tentativo lascia il catalogo a metà, lo script lo pulisce e riprova.

<details>
<summary>Preferisci farlo a mano, da dentro Claude Code?</summary>

```
/plugin marketplace add LTVBEAT/otto-claude
/plugin install otto@ltvbeat
/plugin configure otto@ltvbeat
```

L'ultimo comando chiede il token.
</details>

## Come si usa

Scrivi normalmente a Claude. Quando la richiesta riguarda clienti, campagne o report, Claude la
passa a Otto da solo. Puoi anche dirlo esplicitamente: «chiedi a Otto…», «fai fare a Otto…».

- **Parlare solo con Otto**: scrivi `/otto on`. Da lì ogni messaggio va a Otto e la risposta è la
  sua, tale e quale. Con `/otto off` torni a parlare con Claude. Vale per la finestra in cui lo
  scrivi, non per le altre.
- **Le skill di Otto sul tuo computer**: chiedi «c'è una skill per il copywriting?» o «che skill ha
  Otto?». Claude cerca nella wiki di Otto, ti dice cosa fa e cosa le serve, e la installa se gli
  dici di sì.
- **Primo giorno in Beat**: scrivi `/otto setup`. Prepara la cartella di lavoro (proposta
  `~/beat-ai`) e installa il pacchetto di skill di Beat. Rilancialo quando vuoi aggiornarlo.
- **Non ricordi i comandi?** Scrivi `/otto help`.
- **Qualcosa non va?** Scrivi `/otto doctor`: controlla versione, token, aggiornamenti e collegamento,
  e dice cosa fare. Se resta un ❌, manda l'elenco a Max.
- **Lavori lunghi** (un report): Otto ci mette qualche minuto. Claude ti avvisa e recupera la
  risposta quando è pronta.
- **Azioni sugli account** (mettere in pausa, cambiare budget): Otto chiede il permesso e Claude
  lo chiede **a te** prima di dire sì.
- **La conversazione continua**: Otto ricorda cosa vi siete detti. Per ripartire da zero, dillo:
  «nuova conversazione con Otto».

## Cosa puoi chiedere

Esempi di richieste a Otto:

- «Chiedi a Otto come vanno gli account di TKART questa settimana»
- «Metti nella knowledge di TKART il brief che ho in Scaricati»
- «Fai fare a Otto un report di Qura degli ultimi 30 giorni»
- «Cosa dice Otto sui budget di SYHO?»
- «Fai valutare a Otto questa creatività» (incolla l'immagine nella chat)
- «Carica su Meta questo reel per TKART» (trascina il video nella chat: MP4 o MOV, fino a 200 MB)
- «Carica queste 10 immagini e 8 video nell'ad set nuovo di Pinex» (più file in un messaggio, fino a 20: Claude li manda a Otto tutti insieme)
- «Cosa c'è nella knowledge di Qura sull'offerta?» (Claude la legge da solo) o «Aggiorna la knowledge di SYHO con questa decisione» (Claude la scrive subito, a nome tuo)

## Mulan

**Mulan** affianca Chiara su UX, UI e gestione del lavoro: ricerca, flussi, copy dell'interfaccia,
consegne, call di Fathom, task e Gantt su Supabase e knowledge. Il plugin `mulan`, nello stesso
catalogo `ltvbeat`, si può usare insieme a Otto o da solo. Legge le campagne Meta degli account
abilitati; modifiche alle campagne, Google Ads e report ads restano a Otto.

Per screenshot/PDF e revisioni private del progetto usa [l'app Mulan](https://mulan-ltv.vercel.app):
da Claude Code Mulan legge testo e non apre direttamente i file Figma.

**Installazione.** Mac, nel Terminale:

```
curl -fsSL https://raw.githubusercontent.com/LTVBEAT/otto-claude/main/installa.sh | bash -s mulan
```

Windows, in PowerShell:

```
$env:LTV_PLUGIN="mulan"; irm https://raw.githubusercontent.com/LTVBEAT/otto-claude/main/installa.ps1 | iex
```

Il **token di Mulan è diverso da quello di Otto**: te lo dà Max. A mano, da Claude Code:
`/plugin install mulan@ltvbeat` e `/plugin configure mulan@ltvbeat`.

Esempi:

- «Chiedi a Mulan le task aperte di Fibi»
- «Cosa dice la knowledge di Chiara su InPlace?» (Claude la legge da solo)
- «Aggiungi alla memory di Fibi questa decisione» (Claude la scrive subito, a nome tuo)
- «Dai questo file a Mulan» (PDF, Word, Excel, PowerPoint, HTML, testo o immagini, fino a 25 MB: Claude
  lo mette nella wiki, nella cartella del cliente, con accanto il testo che Mulan legge)
- «Fai sapere a Mulan che il lancio di Fibi slitta a settembre»

Qualcosa non va? Scrivi `/mulan doctor`; `/mulan help` ricorda i comandi.

## Alfred

**Alfred** è l'agente debrief e task di LTV: dopo le call fa il debrief, lo confronta con le task dei
clienti su TaskFlow, propone le modifiche e scrive solo quelle approvate. È un plugin a parte, `alfred`,
dallo stesso catalogo `ltvbeat`. Per ora lo usano Max e Antonio, gli unici che possono approvare le
scritture.

**Installazione.** Mac, nel Terminale:

```
curl -fsSL https://raw.githubusercontent.com/LTVBEAT/otto-claude/main/installa.sh | bash -s alfred
```

Windows, in PowerShell:

```
$env:LTV_PLUGIN="alfred"; irm https://raw.githubusercontent.com/LTVBEAT/otto-claude/main/installa.ps1 | iex
```

Il **token di Alfred è diverso da quelli di Otto e Mulan**: te lo dà Max. A mano, da Claude Code:
`/plugin install alfred@ltvbeat` e `/plugin configure alfred@ltvbeat`.

Esempi:

- «Chiedi ad Alfred le task aperte di Scuter»
- «Fai il debrief della call di oggi con Scuter»
- «Ho finito la landing di Birthday» (Claude lo dice ad Alfred, che propone come aggiornare la task)

Qualcosa non va? Scrivi `/alfred doctor`; `/alfred help` ricorda i comandi.

## Creazione creatività

Il plugin `creativita` fa ad statiche per Meta (9:16 e 1:1) nel brand del cliente: genera le scene su Higgsfield e
monta le ad a livelli nel file Figma del cliente, pronte da ritoccare. Per ora c'è Learnn; un cliente è pronto quando
ha la scheda `clienti/<cliente>/creativita.md` nella wiki e la pagina «Brand kit» su Figma. Otto non lavora nel giro:
Claude legge solo la wiki, quindi serve anche il plugin Otto installato. **Solo su Mac.**

**Cosa serve:** il plugin Otto con il suo token, un posto Full nel team Figma Beat Performance, un account Higgsfield e
Node (per la CLI di Higgsfield: l'installer LTS per Mac da nodejs.org). `jq` c'è già da macOS 15; prima va installato.
`/creativita configura` controlla tutto e dice cosa fare per ogni cosa che manca. Il token Figma personale è
facoltativo: senza, il giro funziona lo stesso.

**Installazione**, nel Terminale:

```
curl -fsSL https://raw.githubusercontent.com/LTVBEAT/otto-claude/main/installa.sh | bash -s creativita
```

Poi in Claude Code scrivi `/creativita configura`: controlla un passo alla volta wiki, Figma (serve un posto Full nel
team Beat Performance) e Higgsfield. Per Higgsfield va bene qualsiasi account: se ne hai già uno collegato si usa
quello, se non ne hai uno chiedi a Max quello dell'agenzia. `/creativita account` dice con quale account sei collegato
e, se vuoi, come cambiarlo.

**Come si usa.** `/creativita on`, poi (nel menu dei comandi la skill si chiama `/creativita:clienti-beat`):

- incolla una statica e di' per quale cliente riadattarla;
- oppure dai un brief come preferisci: testi in chat, immagini incollate o il link al Google Doc (le immagini dentro il
  Doc vanno incollate in chat);
- per correggere un'ad già fatta scrivilo in chat: «nella C2 il titolo più grande». Cambia solo quella ad;
- un'indicazione che vale sempre («mai testo sopra la foto») il plugin la ricorda per te, anche dopo gli
  aggiornamenti. Se non è chiaro, ti chiede se vale solo lì o sempre. I feedback per tutto il team li sceglie Max.

Correzioni e feedback si danno solo in chat, non con i commenti su Figma. `/creativita off` spegne, `/creativita help`
ricorda i comandi.

## Problemi

| Cosa vedi | Cosa fare |
|---|---|
| Non sai cosa non va | scrivi `/otto doctor` in Claude Code e segui quello che dice |
| «Token mancante o non valido» | chiedi a Max un token nuovo e rilancia il comando di installazione |
| «Otto non è raggiungibile» | riprova tra qualche minuto; se dura, avvisa Max |
| Claude non trova Otto | chiudi e riapri Claude Code; se ancora niente, rilancia il comando di installazione |
| Nell'app, dopo `/otto on`, non compare la fascia «Stai parlando con Otto» o manca l'icona | aggiorna l'app (menu **Claude → Check for Updates**) e apri una sessione nuova: le versioni vecchie dell'app non disegnano la fascia |
| `/otto on` non accende la fascia e Claude risponde da solo | controlla di avere Otto 0.4.7 o successivo (sotto, «Aggiornare»): le versioni prima riconoscevano solo `/otto on` e non `/otto:otto on`, che è quello che propone il menu dei comandi |
| Su Windows: `Failed to move the new marketplace clone … EPERM` oppure `Plugin "otto" not found` | rilancia il comando d'installazione per Windows: pulisce il catalogo rimasto a metà e riprova. Se succede ancora, l'antivirus sta bloccando i file appena scaricati: aspetta un minuto e rilancia |
| Su Windows: `curl : Impossibile trovare un parametro … 'fsSL'` | hai usato il comando del Mac: in PowerShell va quello con `irm` |
| Nel terminale la fascia c'è ma l'icona no | normale fuori da kitty e Ghostty (per esempio in Warp): lì si vede solo il testo. Otto funziona lo stesso |

## Aggiornare

Se hai installato con il comando qui sopra, Otto si aggiorna da solo: Claude Code controlla poco
dopo l'avvio, scarica la versione nuova e la usa dalla sessione dopo.

Per prendere subito l'ultima, scrivi a Claude **«aggiorna il plugin otto»** e apri una sessione
nuova: la trovi aggiornata. `/reload-plugins` invece **non scarica niente**, ricarica la versione
che hai già.

Lo stesso a mano, dal Terminale:

```
claude plugin marketplace update ltvbeat && claude plugin update otto@ltvbeat
```

Se l'hai installato prima del 06/10/2026, accendi gli aggiornamenti automatici una volta sola: in
Claude Code `/plugin` → scheda **Marketplaces** → `ltvbeat` → **Enable auto-update**. Oppure
aggiorna a mano quando vuoi, con il comando qui sopra.
