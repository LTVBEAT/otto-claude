---
name: dai-a-mulan
description: Usa questa skill quando l'utente vuole dare qualcosa a Mulan perché lo sappia da ora in poi - un file (PDF, Word, Excel, PowerPoint, immagine, HTML, testo), una nozione, una decisione, un feedback, una nota di call - e metterlo nella sua wiki, la knowledge di Chiara. Trigger su "dai questo file a Mulan", "passa a Mulan", "manda a Mulan", "condividi con Mulan", "metti nella wiki di Mulan", "fai sapere a Mulan che", "Mulan deve sapere", "ricorda a Mulan", "aggiorna Mulan su". NON per farle una domanda o affidarle un lavoro (skill mulan) e NON per i file da dare a Otto (skill otto).
---

# Dare un file o una nozione a Mulan

Quello che l'utente ti dà finisce nella wiki di Mulan, nella cartella del cliente, e poi Mulan si
sincronizza. La richiesta dell'utente vale come ok a scrivere: non chiedere altre conferme, salvo i
casi qui sotto.

## 1. Il cliente

- Guarda i clienti che ci sono con `elenca_knowledge_di_chiara` su `clienti`, e usa il nome della
  cartella com'è scritto, spazi compresi (`clienti/bollette republic/`).
- Se dal messaggio o dal file non è chiaro di quale cliente si tratta, **chiedilo**. Non indovinare.
- Se il cliente non ha una cartella, fermati e dillo: una cartella nuova Mulan non la vede finché Max
  non la abilita.

## 2. Cosa non entra

**Mai dati personali**: elenchi di contatti, lead, ordini, pagamenti, documenti d'identità. Giudica dal
nome del file e da quello che dice l'utente; nel dubbio chiedi. Mai password, token o chiavi, nemmeno
dentro una nozione.

## 3. Dove va

| Cosa | Dove |
|---|---|
| Materiale ricevuto dal cliente: brief, ricerche, presentazioni, brand | `01-documenti-iniziali/` |
| Strategie, funnel, analisi, piani | `02-strategy/` |
| Wireframe, schermate, export Figma, loghi, documenti UX/UI | `03-design/` |
| Landing, brief creativi, copy e materiali per le ads | `04-marketing/` |
| Trascrizioni e appunti di una call | `06-call/` |
| Una nozione, una decisione, un feedback in poche righe | `memory.md` |

Se la cartella manca per quel cliente, si crea da sola scrivendo il file. Se due cartelle vanno bene
uguale, scegli tu e dillo alla fine.

**Il nome** dice cosa c'è dentro e quando: `brief-lancio-estate_2026-07.pdf`, non `doc finale (2).pdf`.
Minuscolo, trattini al posto degli spazi, stessa estensione dell'originale, in minuscolo. Per le call la
data va davanti: `2026-07-14-sal.md`. La data è quella del contenuto; se non la sai usa oggi.

## 4a. Un file

1. `prepara_file_per_mulan` con il nome del file. Ti dà un comando `curl`.
2. Lancia il comando con il percorso vero del file. Se il percorso ha un apostrofo, mettilo tra virgolette
   doppie.
3. Se la risposta dice `ok`, chiama `archivia_file_per_mulan` con il numero `cns_...`, il percorso
   (`clienti/<cliente>/<cartella>/<nome>`), un `motivo` di una riga e la `descrizione`.

- **La descrizione.** Mulan non apre PDF e immagini: legge il testo che il server ne ricava e la tua
  descrizione. Per un documento bastano una o due righe: cos'è e a cosa serve. Per immagini, SVG e
  scansioni è l'unica cosa che avrà: apri il file, guardalo e scrivi cosa si vede (schermata,
  elementi, testi leggibili, colori se contano). Solo quello che vedi, senza interpretare.
- **Più file**: ripeti i passi per ognuno. La sincronizzazione si fa una volta, alla fine.
- **Il nome esiste già**: non si sostituisce niente. Aggiungi `_v2` e dillo all'utente.
- **Video e file oltre 25 MB** non passano: dillo e proponi di salvarne qui una nota con il link.
- Un file che l'utente ha solo incollato in chat e che non sta sul computer: chiedi il percorso. Se è
  solo testo, salvalo con `scrivi_nella_knowledge_di_chiara` come file `.md` nuovo nella cartella giusta.

## 4b. Una nozione

1. Cerca con `cerca_nella_knowledge_di_chiara` nella cartella del cliente se c'è già. Se c'è uguale,
   dillo e non scrivere niente. Se quella vecchia dice altro, scrivi la nuova e indica cosa cambia
   («sostituisce la decisione del 09/09/2026»): le voci vecchie non si toccano.
2. `modifica_nella_knowledge_di_chiara` su `clienti/<cliente>/memory.md`, con `vecchio` uguale a
   `## Log attività` e `nuovo` così:

   ```
   ## Log attività

   ### 2026-07-14 - Il lancio slitta a settembre
   - Il cliente sposta il lancio dal 20/07 al 07/09/2026.
   - Fonte: Chiara, call del 14/07/2026.
   ```

**Sempre subito sotto `## Log attività`, mai in fondo al file**, anche se il file dice di aggiungere in
fondo: in fondo scrive Mulan, e due aggiunte nello stesso punto bloccano la sua sincronizzazione.

Scrivi quello che l'utente ha detto, senza aggiungere deduzioni. Se la nozione è lunga più di una decina
di righe, fanne un file `.md` nella cartella giusta.

## 5. La mappa di Fibi

Fibi ha `clienti/fibi/index.md`, l'elenco dei suoi file. Dopo aver aggiunto un file, aggiungi la sua riga
nella sezione della cartella, nello stesso formato delle altre. Gli altri clienti non ce l'hanno.

## 6. Farlo arrivare subito a Mulan

Chiama `chiedi_a_mulan`: «Sincronizza, ho appena aggiornato la knowledge di <cliente>: <percorsi>. Per i
file, il testo da leggere è nel .md con lo stesso nome.» Se risponde che ha già sincronizzato da poco,
aspetta un minuto e richiedi una volta. Se dà un errore o un conflitto, riferiscilo com'è: il file è al
sicuro nella wiki, e Mulan ci riprova da sola ogni ora.

## 7. Cosa dire all'utente

Due o tre righe: cosa hai scritto, dove, e se Mulan si è sincronizzata. Di' che Mulan «ce l'ha» solo se la
sincronizzazione è riuscita. Se uno strumento risponde con un errore, riferiscilo: non cercare un'altra
strada per scrivere.

Se `prepara_file_per_mulan` non c'è tra gli strumenti, il collegamento è rimasto a prima
dell'aggiornamento: l'utente chiude e riapre Claude Code; se non basta, scrive `/mulan doctor`.
