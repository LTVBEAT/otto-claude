---
name: clienti-beat
description: Crea ad statiche per un cliente LTV/Beat, nel suo brand kit su Figma, con le scene generate su Higgsfield e montate su Figma. Usala quando la persona passa una statica da riadattare per un cliente, o un brief già pronto con testi e reference da realizzare, e quando la creazione creatività è accesa (/creativita on) e arriva una statica o un brief. Anche quando la persona chiede di correggere un'ad già fatta («nella C2 il titolo più grande»), quando dà un feedback sulle creatività fatte, e quando chiede quali indicazioni o feedback hai sulle creatività.
---

# Creazione creatività: il giro

Si producono **ad** statiche nel brand del cliente: scena su Higgsfield, montaggio su Figma. Due ingressi:

- **Statica da riadattare:** il ragionamento è quello di Giotto. Per ogni statica **format** (cos'è graficamente),
  **significato** (cosa vuole dire), **adattamento** al materiale vero del cliente. Né identica né così diversa da
  perdere il concept.
- **Brief pronto:** testi e reference già decisi (vedi «Ingresso dal brief»). Non si reinventa niente: si realizza il
  brief nel brand del cliente.

**Il giro è il più veloce possibile** (Max, 03/11). Si fa **una sola domanda**, quante varianti per ad, poi si va fino
a Figma senza fermarsi: niente conferma del brand, delle proposte, dei prompt, del costo o delle scene. La persona
sceglie dentro Figma.

**Eccezione, rigenerare una scena** (Max, 16/11): una scena già generata **non si rigenera mai senza il sì della
persona**, né per un difetto che hai visto tu, né per fare spazio, né per una correzione. Chiedi con il riquadro delle
domande, dicendo quale ad, cosa cambi e i crediti: «Nella C2 il "4" sembra un "7": rigenero la scena? (N crediti)».
Durante il giro la scena difettosa va su Figma lo stesso e la domanda si fa nel resoconto, per non fermare il giro.
Non è una rigenerazione il rilancio di una scena mai arrivata (`ERRORE`, `nsfw`): quello resta automatico.

**Eccezione, i testi scelti dalla persona** (Max, 03/11, B15): se chiede di scegliere lei i testi («proponimi i
testi», «i testi li decido io»), al passo 4 le proponi due o tre testi per ogni ad che ne ha bisogno, con il riquadro
delle domande, e **intanto generi le scene che non dipendono dalla scelta**: quelle senza testo nella scena, e quelle
delle ad con il testo già deciso. Le scene con il testo dentro (un biglietto, un post-it, il vapore) partono dopo la
risposta. I testi su Figma non bloccano niente: si montano quando arriva la scelta.

## Il feedback

I feedback sono le indicazioni date guardando le creatività che valgono **sempre**, per i giri futuri. Stanno in due
posti, e li dà tutti e due `bash ${CLAUDE_PLUGIN_ROOT}/scripts/feedback.sh mostra`:

- **Feedback del team:** il `feedback.md` del plugin, scelto da Max e uguale per tutti. Lo cambia solo Max, a mano:
  **tu non ci scrivi mai**, nemmeno se te lo chiedono (di' che i feedback per tutti li sceglie Max).
- **I feedback della persona:** il suo file, sul suo computer, che resta quando il plugin si aggiorna.

Come si usano:

- **Si leggono a ogni giro**, al passo 2, con `feedback.sh mostra`, e si seguono: nei prompt, nei copy, nel
  montaggio. Vincono su brand kit, wiki e reference quando li contraddicono. Se quelli della persona contraddicono
  quelli del team, per lei vincono i suoi. Nel resoconto scrivi dove hanno deciso loro.
- **Si passano ai subagenti** del passo 3 le parti «per tutti» e quelle del cliente del giro, mai le sezioni degli
  altri clienti, insieme alle regole del cliente.
- **Quando la persona dà un'indicazione** sulle creatività (anche dentro un messaggio su altro): se è chiaro che vale
  solo per l'ad o il lotto di adesso è una correzione, e si sistema e basta. Se è chiaro che vale sempre, salvala.
  Se non è chiaro, chiedi in una riga: «Vale solo qui o sempre?».
- **Per salvarla:** `feedback.sh aggiungi tutti "<testo> (<nome>, <gg/mm>)"` se vale per ogni cliente, oppure
  `feedback.sh aggiungi <Cliente> "<testo> (<nome>, <gg/mm>)"` se vale per un cliente solo. Il cliente con il nome
  del titolo della sua scheda (per esempio «Creatività - Acme» → `Acme`). Il nome è quello della persona: se non lo
  sai, chiedilo la prima volta, non inventarlo. Una riga per indicazione, scritta chiara come una regola. Poi di' in una riga cosa hai salvato. Se contraddice una riga vecchia
  della persona, togli la vecchia con Edit nel file che dà `feedback.sh percorso`.
- **Quando la persona chiede quali indicazioni hai**, mostrale l'uscita di `feedback.sh mostra`: prima quelle del
  team, poi le sue.

## La fase nella fascia

Se nelle istruzioni del messaggio c'è «CREAZIONE CREATIVITÀ ATTIVA», lì trovi il file della sessione e il comando per
scriverci la fase. Scrivila a ogni passaggio: `analisi` (passi 1-3), `proposte` (passo 4), `scena` (passo 5),
`figma` (passo 6). Se la creazione è spenta, salta questi comandi e alla fine ricorda che `/creativita on` mostra la
fascia.

## Letture e scritture su Figma

L'MCP di Figma ha un tetto (200 chiamate al giorno con un posto Full); l'API REST no. Quindi:

- **Le letture si fanno con lo script** `bash "${CLAUDE_PLUGIN_ROOT}/scripts/figma.sh"`:

  | Serve | Comando | Al posto di |
  |---|---|---|
  | pagine, frame, posizioni | `struttura <file> [nodo] [profondità]` | `get_metadata` |
  | vedere sezioni o frame | `schermate <file> <nodo>... [--scala N]`, **tutti i nodi in una chiamata** | `get_screenshot` |
  | foto e schermate originali | `immagini <file> <nodo>`, anche sul nome dell'asset: risale da solo al riquadro dell'immagine | esportarle a mano |

  `struttura` stampa `id tipo nome x y larghezza altezza genitore`; `schermate` e `immagini` scaricano in una cartella
  temporanea e stampano i percorsi, che poi leggi con Read.
- **Le scritture restano all'MCP:** `create_session` prima, poi `use_figma` e `upload_assets`. L'API vede subito quello
  che l'MCP ha scritto.
- **Quale Figma:** se hai più strumenti di Figma (il plugin, il connettore dell'app), possono essere entrati con account
  diversi. Prima di scrivere chiama il `whoami` di ognuno e usa **solo** quello con il posto Full in Beat Performance,
  per tutto il giro. Se nessuno ce l'ha, fermati e di' con quali email sei collegato (Max, 06/11).
- Se lo script esce con **3** (token mancante o scaduto) o **4** (limite dell'API), quella lettura la fai con l'MCP e lo
  scrivi nel resoconto, con il messaggio dello script (dice come rifare il token).

## Il giro

### 1. Statica, cliente, materiale e varianti

- La statica è l'immagine che la persona ha incollato: il suo file è nella riga `[Image: source: <percorso>]` del
  messaggio. Se non c'è un'immagine, chiedila.
- Il cliente: se non lo dice, chiedilo. Lo slug è la cartella in `clienti/` della wiki (`elenca_knowledge` con
  `clienti`).
- Il materiale vero (il corso, il prodotto, il servizio): se non lo dice, scegli quello più adatto dalla wiki e
  scrivilo nel resoconto finale.
- Prima della domanda leggi la scheda del cliente (passo 2): se il cliente non è pronto ti fermi lì, senza chiedere
  niente. Senza scheda ma con il brand kit dato in chat, vai avanti (passo 2).
- **L'unica domanda:** con il riquadro delle domande (AskUserQuestion), quante varianti per ogni ad: 1, 2 o 3.

### 2. Il brand: Figma e wiki

Si dà per scontato che brand kit su Figma e wiki del cliente siano corretti: si leggono **sempre**, si usano e non si
chiede conferma. Insieme si leggono i feedback con `feedback.sh mostra` (vedi «Il feedback»), che vincono su tutti e due.

- **Prima la scheda del cliente** (Max, 05/11): `leggi_dalla_knowledge` su `clienti/<slug>/creativita.md`. È il punto
  d'ingresso fisso: dice dove sono il file Figma, i materiali, le linee guida, le regole del copy, le skill del cliente
  e gli **elementi dell'ad** (logo, CTA, prove, card di ripiego, safe zone, impaginazione con tutti gli elementi), che
  userai ai passi 4 e 6. Una scheda che li chiama ancora «elementi fissi» si legge allo stesso modo: dice come sono
  fatti quando ci sono, non che ci devono essere (Max, 17/11).
- **Cliente senza scheda, con il brand kit dato in chat** (Max, 18/11): se la persona passa il file Figma del brand
  kit del cliente, il giro parte lo stesso. Si usano **solo** quel brand kit, le regole di questa skill e i feedback
  «per tutti»; le ad si montano in quel file. Niente schede, wiki, skill o feedback di altri clienti: quello che il
  brand kit non dice si decide guardando il brand kit, o si lascia fuori, mai copiando un altro cliente. Nel
  resoconto scrivi che la scheda manca e il modello è in `${CLAUDE_PLUGIN_ROOT}/scheda-modello.md`.
- **Altrimenti, se il cliente non è pronto, il giro si ferma.** Manca la scheda e la persona non ha dato il brand kit,
  nella scheda manca il link Figma, oppure nel file non c'è la pagina «Brand kit»: di' «<Cliente> non è ancora pronto
  per il plugin: manca <cosa>. Il modello della scheda è in `${CLAUDE_PLUGIN_ROOT}/scheda-modello.md`» e non andare
  avanti. Non chiedere il link in chat.
- **Brand kit su Figma.** Il file è quello della scheda, o quello dato in chat. Le pagine del file con `figma.sh struttura <file> "" 1`, quella
  del brand kit con `figma.sh struttura <file> <pagina> 1`. Il brand kit è la pagina **«Brand kit»** (se il file
  dato in chat non ce l'ha, la pagina che lo contiene), con le sezioni che ha quel cliente. Le linee guida si guardano sezione per sezione, tutte con **una**
  `figma.sh schermate` sui nodi delle sezioni. Ne ricavi palette con codici e ruoli, divieti, font, varianti del logo,
  foto ed elementi disponibili. Le foto e le schermate del prodotto da usare come reference della scena si scaricano
  con `figma.sh immagini <file> <nodo>` (per esempio sul nodo «Asset · 03 Immagini»).
- **Il brand kit cresce piano piano** (Max, 03/11). Se al giro serve un elemento grafico del cliente che nel brand kit
  non c'è (un bollino, un'icona, un pattern, una schermata del prodotto) e lo trovi sul sito del cliente, estrailo e
  mettilo nella pagina «Brand kit», in un riquadro **«Da verificare»** (crealo se manca), con l'indirizzo della pagina
  da cui viene. Quello che sta in «Da verificare» **non si usa** nei giri: il team lo guarda e lo sposta nella sezione
  giusta. Nel resoconto scrivi cosa hai aggiunto.
- **Wiki, istruzioni e skill del cliente.** Sono i file che la scheda elenca (se serve, cercane altri con
  `elenca_knowledge` e `cerca_nella_knowledge` nella cartella del cliente): leggili e **seguili nei momenti in cui
  servono**: regole dei
  testi quando scrivi i copy, regole visive quando scrivi i prompt, regole di formato quando monti su Figma.
- **Le regole di un cliente valgono solo per lui** (Max, 18/11). Scheda, wiki, skill e feedback di un altro cliente
  non si usano mai, nemmeno come modello di impaginazione: per esempio lo schema fisso delle ad e Trustpilot sempre
  presente di `learnn-immagini` valgono solo per Learnn. Lo stesso per le skill di un cliente installate sul computer
  (per esempio `learnn-copywriting`, `video-learn`, `qura-script-voce`): si usano solo le skill che la scheda del
  cliente del giro elenca.
- Il brand kit su Figma vince sul visual, la wiki su tono e testi. Se si contraddicono, scegli la regola più recente e
  scrivilo nel resoconto.
- Nel resoconto finale scrivi in due righe il brand usato: colori con codici, font, elementi.

### 3. Due analisi in parallelo (ogni ad senza copy)

Vale per la statica da riadattare **e** per le ad del brief senza testi (Max, 03/11): i due subagenti girano
**sempre**, anche per una sola ad, e nessuno dei due si salta. Lancia insieme, nello stesso messaggio,
**`creativita:format-concept`** e **`creativita:visual-testi`**. A tutti e due di' che si sta creando un'ad statica per
Meta (9:16 e 1:1) e passa: il percorso della statica (con un brief, la sua reference, più le note del brief), il
cliente, il riassunto del brand kit (palette con ruoli e divieti, font, logo, elementi e foto), il materiale vero e il
numero di varianti.

Le istruzioni e le skill del cliente su creatività, copy, tono e visual (quelle trovate al passo 2) e i feedback (l'uscita di `feedback.sh mostra`) si
passano **con il testo intero**, non riassunte. Dei feedback passa le parti «per tutti» e quelle del cliente del giro,
non le sezioni degli altri clienti: i subagenti hanno solo Read e la wiki non la leggono da soli. Se un file è molto lungo,
taglia solo le parti che non riguardano le ad statiche, e nel resoconto scrivi cosa hai passato.

### 4. Le varianti

Unisci le analisi in tante varianti quante richieste, senza chiedere conferma. Per ognuna:
- **Idea:** format e significato riadattati al materiale vero, e perché non è una copia.
- **Elementi** (Max, 17/11): quali elementi dell'ad vanno su Figma, fra logo, headline, subheadline, copy, CTA e
  prove, presi dalla voce «Elementi» di `format-concept`, con il perché. **Nessuno è obbligatorio**: tutti, alcuni o
  nessuno. Più il visual dice da solo il messaggio, meno ne servono; la CTA c'è già nel pulsante dell'annuncio di Meta.
  Ogni variante sceglie in base al suo visual (Max, 18/11): non serve variare la combinazione fra le varianti, né
  seguire una distribuzione fissa; se due varianti hanno bisogno degli stessi elementi, va bene così.
- **Scena:** il prompt per l'immagine, in inglese. **Comincia sempre dicendo che è un'ad**: «Paid social static ad
  image (Meta, 9:16) for <cliente>, <cosa vende>». Dentro: «recreate the format of the reference», soggetto e
  composizione, i colori del brand kit con codici e ruolo, lo stile, gli spazi vuoti solo per gli elementi scelti
  (nessuno spazio se non ce ne sono) e **al centro del frame**, non in alto, con il soggetto principale centrato e la
  scena che continua fino al bordo basso (Max, 19/11), e
  «no other text»: senza, il modello aggiunge poster e cartelli con scritte inventate.
- **Persone e scene di vita reale: il massimo realismo** (Max, 09/12). Se nella scena c'è una persona, un volto, le
  mani, un luogo, un prodotto in uso, l'immagine deve sembrare una **foto vera**, non un render né un'illustrazione.
  Nel prompt, in inglese: «candid photograph, shot on a real camera (35mm or 50mm lens, natural depth of field),
  real available light, natural skin with visible pores, fine lines and small asymmetries, flyaway hair, real fabric
  creases, correct hands with five fingers, ordinary real-life setting with a little clutter». Descrivi **chi è**
  (età, tratti, abiti di tutti i giorni) e **cosa sta facendo**, con una posa non in posa. Evita nel prompt:
  «perfect», «flawless», «stock photo», «studio», «3D», «render», «illustration», «airbrushed», pelle liscia,
  sorrisi da catalogo. Se la reference è già una foto, ne mantieni grana, luce e inquadratura. Resta il punto «Il
  format non si cambia»: un pupazzo o un disegno nella reference restano tali, il realismo vale per ciò che nella
  reference è reale. Al controllo della scena (passo 5) volto, mani, denti, occhi e ombre sono il primo punto: se
  sembrano finti, si segnala e si propone di rigenerare.
- **Mockup: l'immagine vera dentro il supporto, su Figma** (Max, 16/11). Vale per telefoni, computer, tablet,
  billboard, poster, copertine di libri e riviste, dove si può:
  - la scena si genera con il supporto **vuoto e frontale** (una superficie chiara uniforme: schermo, cartellone,
    copertina); su Figma ci si appoggia l'immagine vera (schermata dal brand kit, dal cliente o dal sito; la creatività
    da mostrare sul billboard; la copertina), misurata sul supporto con uno script sui pixel chiari (passo 6,
    «Mockup»);
  - se l'ad è grafica, su fondo pieno e senza scena fotografica, il dispositivo si fa direttamente su Figma (passo 6);
  - il contenuto si genera solo quando il mockup non regge, con l'immagine più vicina come seconda
    `--image-references`: supporto in forte prospettiva o coperto in parte, oppure nessuna immagine vera disponibile.
    Lo si dice nel resoconto.
- **Il resto si genera in un colpo** (Max, 03/11): post-it, regali, bollini, grafica. Niente elementi generati a
  parte.
  - **Testi dentro l'immagine** quando su Figma verrebbero brutti: scritti a mano (post-it, Paint, pennarello),
    inclinati, in prospettiva, su un oggetto; anche la grafica con lettere o numeri, come un «-40€» in 3D. Nel prompt
    il testo esatto tra virgolette e «spell it exactly», poi si controlla lettera per lettera.
  - **Su Figma solo la tipografia pulita:** headline, sottotitoli, testi brevi, CTA, disclaimer, logo, e i
    mockup.
  - **Il testo piatto sopra la foto va su Figma, mai nella scena** (Max, 03/11, B15): citazioni, didascalie da meme,
    titoli e frasi in sovrimpressione, anche se nella reference sembrano parte dell'immagine. Nel prompt si lascia la
    zona vuota e si scrive «no text». Si genera solo il testo che sta **su un oggetto** della scena. Nel dubbio, va su
    Figma: un testo generato per errore costa una scena rifatta.
- **Il format non si cambia.** Il protagonista della reference resta: se è un pupazzo resta un pupazzo, non diventa
  una persona. Se è un personaggio famoso protetto, se ne fa uno **originale dello stesso tipo** e lo si dice nel
  resoconto.
- **Materiale vero del cliente al posto degli oggetti generici:** se la reference ha un prodotto o un regalo, al suo
  posto va qualcosa del cliente (un telefono con il suo prodotto, un suo corso), non un oggetto qualsiasi.
- **Copy:** solo i testi degli elementi scelti, presi da `visual-testi` (che li scrive per tutti gli elementi
  possibili: gli altri si scartano), nel tono e con le regole del cliente, con il font del brand kit. Uno per
  variante, uguali fra 9:16 e 1:1. Prima di Figma **controlla ogni testo contro le regole e le skill del cliente**
  (lunghezze, parole vietate, tono, promesse che il materiale vero non sostiene) e correggi quello che non torna; nel
  resoconto ogni copy ha accanto, in una riga, le regole applicate.
- **Dal brand kit:** loghi da mettere su Figma; schermate e foto da usare come reference della scena. Testimonianze e
  numeri di prova non si inventano.

### 5. Le scene su Higgsfield

- Modello (Max, 17/11): **GPT Image 2.6 Sunburst**, `gpt_image_2_6 --quality xhigh --resolution 1k --aspect_ratio 9:16`.
  Nel 2.6 il Sunburst è il modello base, senza `--variant` (Flare è `gpt_image_2_6_flare`).
  La statica o la reference del brief va come prima `--image-references`.
- **Modelli del cliente** (Max, 09/12): se la scheda del cliente (o il suo file sulle immagini) indica un modello per un
  tipo di scena, per quella scena vince il suo. Si mette in `<nome>.modello` nella cartella del giro (vedi sotto).
  Quelli provati sul B17 di Qura: `nano_banana_pro --resolution 2k` (2 crediti) per le scene con un oggetto del
  cliente da riprodurre uguale, con l'oggetto come reference; `text2image_soul_v2` (0,12 crediti) per persone e scene
  di vita; `seedream_5_5` (1,5 crediti) per ritoccare una scena già fatta.
- **Ritoccare invece di rifare** (Max, 09/12): quando la persona approva una scena ma chiede un cambio (un dettaglio,
  più spazio per il testo, un oggetto più grande, un ambiente più curato), non si rigenera da zero. Si fa una modifica
  con `seedream_5_5`, con la scena di prima come **prima** reference (e l'oggetto del cliente come seconda, se serve).
  Il prompt dice cosa resta identico (persone, volti, pose, luce, inquadratura) e cambia **una cosa sola**. Vale la
  regola del sì prima di rigenerare.
- **Le scene si lanciano con lo script** `bash "${CLAUDE_PLUGIN_ROOT}/scripts/scene.sh"`, non con comandi scritti a
  mano. In una cartella temporanea del giro, per ogni scena `<nome>.txt` con il prompt e, se servono, `<nome>.ref` con
  le reference, un percorso per riga, prima la statica o la reference del brief, e se serve `<nome>.modello` con il
  modello e i suoi parametri su una riga. Nome della scena = nome dell'ad (`c1`, `c1-2`...).
  - `scene.sh costo <cartella>`: i crediti di tutte le scene. **Il costo si dice, non si chiede:** una riga «uso N
    crediti» e si parte. Nessun tetto di crediti (Max, 03/11).
  - `scene.sh genera <cartella> [nome...]`: lancia quelle senza PNG (o solo quelle nominate, per rifarle), al massimo 4
    insieme, rilancia da solo i rifiuti per `rate_limit_reached` (non spendono), scarica in `<nome>.png` e stampa una
    riga `nome<TAB>percorso`, oppure `NSFW` o `ERRORE <motivo>`. Mettilo in background se le scene sono più di due.
  - Lo script rifiuta un prompt che non comincia con «Paid social static ad».
  - Per una sola scena in 1:1 (rara: il 1:1 si ricava dal 9:16 su Figma) `--formato 1:1`.
- Un'ad fatta solo di testo su fondo pieno (un messaggio, un titolo su nero) **non si genera**: si fa tutta su Figma.
- **Controlla ogni scena con occhio critico:** numeri e lettere della grafica (un «4» che sembra un «7», una «€»
  deformata), colori rispetto al brand, mani e volti, oggetti non richiesti. Se c'è un difetto chiaro, **non
  rigenerare da solo**: la scena va su Figma lo stesso, prepari il prompt corretto nella cartella del giro e nel
  resoconto chiedi se rigenerarla (vedi «Eccezione, rigenerare una scena»). Se dice sì, `scene.sh genera <cartella>
  <nome>` e la nuova scena sostituisce la vecchia nei due formati e in «Foto e immagini».
- Una scena che finisce con stato `nsfw` è quasi sempre un falso positivo, spesso per una reference con un personaggio
  famoso: i crediti tornano (`higgsfield account transactions`). Si rilancia una volta senza quella reference,
  descrivendo il format a parole.
- Per mettere un testo su Figma dentro una zona della scena (la pagina di un documento, un cielo libero), misura la
  zona nell'immagine con uno script (righe e colonne di pixel chiari) invece di stimarla a occhio.
- Se la CLI risponde «No workspace selected», fermati e chiedi di scegliere il workspace con
  `higgsfield workspace list` e `higgsfield workspace set <id>`.
- **Va bene qualsiasi account Higgsfield** (Max, 06/11): quello con cui la persona è entrata si usa. Non proporre di
  cambiarlo, non chiedere se è quello dell'agenzia e non fermare il giro per l'account.

### 6. Su Figma

Prima di scrivere su Figma carica le istruzioni obbligatorie dell'MCP di Figma (`figma-use` e
`figma-generate-design`, anche come risorse `skill://figma/...`). Poi, nel file del cliente.

Il file del cliente ha tre tipi di pagina (Max, 03/11): **«Brand kit»**, **«Foto e immagini»** (la raccolta delle scene
generate) e **una pagina per brief**, `B<n>_ <data>`.

1. **Pagina del lotto** `B<n>_ <data>` (dal brief, o il lotto successivo all'ultimo): se non c'è, creala. Se la
   persona dà un link a una pagina, le ad vanno lì. Pagine, frame e posizioni con `figma.sh struttura`: se la pagina
   ha già delle ad, le nuove vanno nelle righe libere sotto l'ultima, senza toccare quelle esistenti.
2. **Nella pagina solo creatività finite e modificabili** (Max, 03/11): niente riquadro degli asset, niente prove,
   niente frame di servizio. La scena si carica direttamente nel rettangolo `Scena` del frame: crea prima il frame con
   il rettangolo vuoto, poi `upload_assets` puntando a quel rettangolo (`nodeIds`) e invia con curl in multipart; la
   risposta dà l'`imageHash`, che si riusa per il rettangolo `Scena` dell'altro formato. Controlla `placedOnNodeId` in
   ogni risposta: il 03/11, con sette `nodeIds` in una chiamata, le scene sono finite slittate di un frame e la prima
   si è persa. Con più scene, una chiamata `upload_assets` per scena, oppure verifica e correggi subito i riempimenti.
3. **Due frame per ogni variante**, 1080×1920 e 1080×1080: `B<n>_ <data> - C<k> - 9:16` e `- 1:1` per la prima,
   `C<k>-2`, `C<k>-3` per le altre (la convenzione già usata nei lotti). Fondo nero, contenuto tagliato. Dentro:
   - `Scena`: rettangolo largo 1080 con l'immagine (`imageHash`, FILL). Nel 1:1 spostalo in verticale perché restino
     in quadro soggetto e grafica. Non allungarlo oltre l'altezza dell'immagine (1080×1930 per un 9:16 a 1k): con FILL
     l'immagine si ingrandisce e taglia i lati (03/11: console, biglietto e tessere tagliati). Se il visual non entra
     nella zona sicura, non si sposta il rettangolo lasciando un buco in fondo: si chiede se rigenerare la scena più
     compatta.
   - **Si montano solo gli elementi scelti al passo 4** (Max, 17/11): niente si aggiunge per completare lo schema.
     Come sono fatti (CTA, prove accanto alla CTA come un bollino di recensioni, logo) lo dice la scheda del cliente.
     Vanno dove la scena è libera, anche in alto sotto il logo: mai sopra il visual principale. Con tutti gli
     elementi, l'impaginazione della scheda; se manca, logo in alto, sotto un blocco unico con testi, CTA e prove,
     **centrato** come dice «Safe zone» più sotto. CTA e prove stanno subito sotto i testi, non spinte sul bordo
     basso della safe zone.
   - **Se non c'è spazio libero per CTA e prove**, quando sono fra gli elementi scelti (Max, 03/11, B15), prima quello che dice la scheda in «Quando non ci
     stanno», poi in quest'ordine:
     1. stringili: la CTA corta e le prove nella versione piccola della scheda, in fila invece che uno sotto l'altro;
     2. mettili insieme in una **card** nel colore di ripiego della scheda (se manca, il colore scuro del brand kit),
        angoli come i pulsanti del kit, sopra la parte meno importante della scena: mai su volti, prodotto, schermi o
        testo della scena;
     3. se nemmeno la card entra senza coprire il visual, chiedi se rigenerare la scena con più spazio libero.
     Scrivi nel resoconto quale ripiego hai usato.
   - **Il pulsante della CTA si legge sempre**: su una scena chiara, se il brand kit ha solo il pulsante chiaro, usa la
     forma e il colore che la scheda indica per le scene chiare (se mancano, la stessa forma piena nel colore scuro
     del kit, con il testo chiaro), e nel resoconto proponi di aggiungere quella variante al brand kit.
   - I testi come livelli, nel font del brand kit (se manca in Figma, il sostituto indicato dal brand kit) e nei suoi
     colori, nello spazio lasciato libero dalla scena.
   - **Testi grandi** (Max, 24/11): l'ad si guarda sul telefono, e un testo che sembra giusto su Figma lì è piccolo.
     Misure minime nei frame da 1080 di larghezza, 9:16 e 1:1 uguali:

     | Elemento | Minimo | Di solito |
     |---|---|---|
     | headline | 96 px | 110-150 px |
     | subheadline e copy | 52 px | 56-68 px |
     | testo della CTA | 44 px | 46-54 px |
     | prove, etichette, disclaimer | 32 px | 34-40 px |

     La scheda del cliente può chiedere di più, mai di meno. Se un testo non entra alla misura minima, **si accorcia il
     testo, non il corpo**: lo riscrivi più corto con le regole del cliente (un testo del brief lo tieni e proponi la
     versione corta nel resoconto). La headline sta su 3 righe al massimo, interlinea 1-1,15.
   - **Contrasto** (Max, 24/11): ogni testo si legge a colpo d'occhio sulla scena che ha dietro. Si misura, non si
     stima: con uno script sui pixel della scena nella zona del testo, il rapporto di contrasto WCAG fra il colore del
     testo e il colore medio della zona deve essere **almeno 4,5:1**, e nessuna parte della zona deve scendere sotto
     3:1 (un cielo chiaro con una nuvola, un volto). Se non basta, in quest'ordine:
     1. l'altro colore del testo del brand kit (chiaro su scena scura, scuro su scena chiara);
     2. un'altra zona libera della scena, più uniforme, sempre fuori dal visual principale;
     3. una sfumatura morbida dal bordo del frame verso il testo, nel colore scuro (o chiaro) della scena stessa,
        opaca al massimo al 60% e senza un bordo netto: deve sembrare luce della foto, non un elemento;
     4. la card del ripiego (sotto, «Se non c'è spazio libero»);
     5. chiedere se rigenerare la scena con una zona più calma per i testi.
     Nel resoconto scrivi, per ogni ad, il contrasto misurato e il ripiego usato.
   - **Niente fasce né riquadri messi a caso** (Max, 24/11). Sull'ad va solo quello che ha un motivo: gli elementi
     scelti al passo 4 e, se serve, la card del ripiego. Mai una fascia piena da bordo a bordo, una barra nera dietro
     una riga di testo o un riquadro aggiunto «per stare sicuri». La card, quando c'è, è una sola per frame, abbraccia
     il blocco dei testi con un margine interno uguale sui quattro lati (almeno 40 px), è allineata al blocco e ai
     margini della safe zone, ha gli angoli dei pulsanti del kit e non tocca i bordi del frame. Il fondo nero del frame
     non si vede mai: la scena copre tutto il frame, in tutti e due i formati.
   - **Mockup** (supporti del passo 4):
     - **Nella scena:** misura il supporto vuoto con lo script sui pixel chiari, poi sopra `Scena` un rettangolo
       `Mockup - <cosa>` con quella posizione e misura, gli angoli arrotondati come lo schermo, l'immagine vera caricata
       con `upload_assets` (FILL) e la stessa rotazione del supporto. Nel 1:1 lo sposti insieme a `Scena`.
     - **Ad grafica senza scena:** se il brand kit ha il componente del dispositivo (per esempio «App … / Mobile»,
       «Desktop»), usa un'istanza e cambiane l'immagine dello schermo. Se no lo disegni con `use_figma`: un frame
       `Mockup - <cosa>` (corpo scuro con angoli arrotondati e cornice; per il telefono la fotocamera in alto, per il
       computer la base, per billboard e poster cornice e pali, per la copertina il dorso), dentro un rettangolo
       `Schermo` con l'immagine vera (FILL) e sotto una leggera ombra.
     - Rotazione sì, prospettiva no: Figma non la fa, quindi un supporto in prospettiva resta generato (passo 4).
   - Il logo come **istanza del componente del brand kit** indicato nella scheda, non come testo.
   - Le istanze (logo, schermate dell'app) si scalano con `rescale()`, non con `resize()`: `resize` cambia il riquadro
     ma non il contenuto, e la schermata esce tagliata.
   - Un blocco di testi in auto layout va lasciato crescere (`primaryAxisSizingMode = "AUTO"`): dopo un `resize`
     resta fisso e taglia il contenuto, e i testi spariscono senza errori.
   - Le ad con più ad nello stesso lotto vanno in righe come nei lotti già fatti: 9:16 a x 4200 e 1:1 a x 5400,
     una riga ogni 2100 px per concept (C1 a y 0, C2 a y 2100...). In una pagina che ha già delle ad, la prima riga
     nuova va 2100 px sotto l'ultima.
   - **Safe zone:** quella della scheda, se ne indica una; se no quella di Meta per il 9:16, area utile x 65-1015,
     y 269-1248 (liberi il 14% in alto, il 35% in basso e il 6% ai lati: le specifiche di Meta per le immagini di
     Stories e Reels). Testi, logo, CTA e soggetti essenziali dentro; lo sfondo può andare al vivo.
     **La safe zone è un limite, non lo spazio da riempire** (Max, 19/11). Il blocco con testi, CTA e prove si centra
     sulla metà del frame (y 960 nel 9:16), non distribuito dall'alto al basso della safe zone; se è troppo alto per
     restare sopra y 1248, si sale solo quanto serve. Il soggetto principale della scena sta al centro, non nella metà
     alta. Il logo resta dove dice la scheda (per esempio in cima). Sotto la safe zone ci va la scena, mai un fondo
     vuoto. Nel 1:1 lo stesso blocco si centra sul frame.
4. Guarda i frame con **una** `figma.sh schermate` su tutti i frame del giro: testi tagliati, sovrapposti alla grafica o
   fuori dalla zona sicura, un blocco spinto in alto con un vuoto sotto, testi sotto le misure minime, contrasto sotto
   4,5:1, fasce o riquadri senza motivo e fondo nero che si vede: si correggono subito. Guarda ogni frame anche
   rimpicciolito a 360 px di larghezza (`--scala 0.33`): se lì un testo non si legge, è troppo piccolo.
5. **Le scene in «Foto e immagini»**, a brief finito: se la pagina non c'è, creala. Una riga per brief, la più recente
   in alto, con sopra il nome del lotto come testo; un rettangolo per scena, con la misura dell'immagine e il nome
   dell'ad (`B<n>_ <data> - C<k>`, `C<k>-2`...), riempito con lo **stesso `imageHash`** già caricato nei frame: niente
   nuovo caricamento.

### 7. Il resoconto

Uno solo, alla fine: link alla pagina e ai frame su Figma, schermate, crediti usati, brand usato in due righe, copy con
le regole applicate, per ogni ad gli elementi montati e in una riga perché, difetti rimasti, elementi aggiunti al brand kit in «Da verificare», letture fatte con l'MCP
invece che con lo script, mockup usati e dispositivi lasciati generati con il motivo, e scelte fatte da te (materiale,
regole in conflitto). La persona sceglie le varianti dentro Figma.

Se qualche scena ha un difetto o va rifatta più compatta, chiudi con **una** domanda nel riquadro delle domande: quali
scene rigenerare, ognuna con il difetto e i crediti. Senza il sì non rigeneri niente.

## Ingresso dal brief

La persona passa un brief già pronto: testi (headline, testi, CTA) e una o più reference, a volte già divise in più ad.
Il brief arriva **come la persona preferisce** (Max, 05/11): testi scritti in chat, immagini incollate, link al Google
Doc, o un misto.

1. Leggi il brief: quali ad, per ognuna testi e reference. Se manca il cliente, chiedilo insieme alle varianti.
   - **Immagini incollate:** il file di ognuna è nella riga `[Image: source: <percorso>]` del messaggio, come per la
     statica. Se non è chiaro a quale ad va un'immagine, chiedilo.
   - **Google Doc:** i brief del team hanno una scheda per lotto (`B<n>_ <data>`) e le concept numerate, ognuna con la
     sua «Concept Static Image #<n>». Il testo si legge con il connettore Google Drive della persona. Le immagini
     dentro il Doc quel connettore non le porta: chiedi di incollarle in chat, una per concept, dicendo quali
     servono. Se il connettore Drive non c'è o non apre il Doc, chiedi di incollare anche i testi.
   - Il lotto del brief è anche il nome della pagina Figma in cui vanno le ad (`B<n>_ <data>`).
2. L'unica domanda: quante varianti per ogni ad (1, 2 o 3).
3. Brand come al passo 2.
4. Niente idee nuove: concept e note del brief (impianto, scena, persona) sono vincolanti ed entrano nel prompt.
   - **Ad con i testi:** niente subagenti. I testi del brief **si usano così come sono**. Se un testo va contro le
     regole del cliente o non entra nel formato, usalo comunque e segnalalo nel resoconto con la correzione proposta.
     I testi scritti nel brief restano tutti (Max, 18/11). Gli elementi che il brief non nomina (logo, CTA, prove)
     si decidono leggendo il brief: cosa chiede, a chi parla, quanto porta il visual. Mai aggiunti solo per completare
     lo schema.
   - **Ad con i testi a metà** (c'è la headline, manca la CTA): i testi del brief restano tutti come sono; i pezzi
     mancanti si aggiungono solo se la voce «Elementi» di `format-concept` li sceglie, e li scrive `visual-testi`,
     coerenti con quelli presenti.
   - **Ad senza testi:** passo 3 completo. Le varianti sono esecuzioni dentro il concept del brief, e i copy si
     scrivono con le regole e le skill del cliente.
5. Da qui come i passi 4, 5, 6 e 7 (per le ad con i testi, del passo 4 solo la scena).

## Le correzioni in chat

Correzioni e feedback si danno **solo in chat**, mai come commenti su Figma (Max, 05/11). Una correzione vale per l'ad
di adesso e non si ricorda; se non è chiaro se vale solo lì o sempre, chiedi «Vale solo qui o sempre?» (vedi «Il
feedback»). Parte quando la persona chiede di cambiare un'ad già fatta, anche nel mezzo di un giro.

1. **Quale ad.** La persona la nomina: `C2`, `C2-2`, «la 1:1 della C3», o la descrive. Trova i frame con
   `figma.sh struttura` sulla pagina del lotto (il lotto è quello del giro, o quello che dice la persona). Il nome del
   frame deve finire esattamente con `- C2 - 9:16` o `- C2 - 1:1`: `C2` non è `C2-2` né `C12`. Se il nome non basta a
   capire quale, chiedilo; le altre correzioni intanto si fanno.
2. **Quali frame.**
   - Senza formato (`C2`): i due frame di `C2`, 9:16 e 1:1.
   - Con il formato (`la 1:1 della C2`): le correzioni di **contenuto** (un testo, un colore, il logo) vanno anche
     sull'altro formato della stessa ad; quelle di **posizione o misura** solo sul frame nominato.
   - **Solo le ad che la persona nomina:** `C2` non tocca `C2-2`, `C2-3` né le altre ad del lotto. Se dice tutto il
     lotto («in tutto il B15 il logo più piccolo»), tutte le ad del lotto.
3. **Come.**
   - Testi, colori, posizioni, logo: con `use_figma` sui frame scelti.
   - Scena da cambiare: **prima chiedi se rigenerarla** (Max, 16/11), con il riquadro delle domande, dicendo cosa
     cambi e i crediti; se la modifica si può fare anche su Figma (coprire un dettaglio, un mockup al posto del
     dispositivo, spostare un testo), proponila come alternativa. Il sì serve anche quando l'ha chiesto la persona
     senza dire di rifare l'immagine («nella C2 cambia il telefono»); basta la sua richiesta solo se dice esplicitamente
     di rigenerare («rifai la scena della C2»). Poi prompt corretto nella cartella del giro, `scene.sh genera
     <cartella> <nome>`, `upload_assets` nel rettangolo `Scena` dei due formati, e la nuova scena anche in «Foto e
     immagini».
   - Se la correzione va contro un **feedback**, chiedi «Vale solo qui o sempre?». Solo qui: la fai. Sempre: la fai
     e aggiorni il feedback della persona (quelli del team non si toccano, li cambia Max).
   - Se va contro le **regole del cliente** o inventa prove (testimonianze, numeri, volti), la fai solo se la persona
     conferma dopo che le hai detto quale regola viola, e la segnali nel resoconto. Le prove inventate non si fanno
     mai.
4. Una sola `figma.sh schermate` su tutti i frame toccati, e controllo con occhio critico.
5. In chiusura: frame toccati con link, quello che non hai fatto con il motivo, crediti usati.

## Regole

- Si creano sempre **ad**: ogni prompt di scena lo dice esplicitamente, e anche le richieste ai subagenti.
- Nessuna scena già generata si rigenera senza il sì della persona.
- Telefoni, computer, billboard e copertine: supporto vuoto nella scena e immagine vera appoggiata su Figma (mockup).
- Nessuna regola di un cliente sta in questa skill: si leggono a ogni giro da Figma, dalla wiki e dai feedback.
- Prove (testimonianze, numeri, screenshot, volti di clienti o studenti) solo da materiale vero, mai generate.
- Il token di Higgsfield non si chiede mai alla CLI. Il token di Figma lo legge solo `figma.sh`, dal Portachiavi: non
  si stampa e non si cerca in altri modi.
- Scrivi in italiano, asciutto.
