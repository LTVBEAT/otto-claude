# Feedback sulle creatività

Il feedback del team: le indicazioni che Max ha scelto per tutti, guardando le creatività fatte con il plugin. Si
leggono **a ogni giro**, si passano intere ai subagenti e **vincono** su brand kit, wiki e reference quando li
contraddicono. Una riga per indicazione, con chi l'ha data e quando.

**Si cambia solo a mano, quando Max sceglie un feedback per tutti: Claude non ci scrive.** I feedback di ognuno
stanno sul suo computer (`scripts/feedback.sh`). Se una riga nuova contraddice una vecchia, la vecchia si toglie.

## Per tutti i clienti

### Processo
- **Prima il brainstorming dei due subagenti, poi la generazione, sempre.** Testi, idee e scene passano da
  `format-concept` e `visual-testi` prima di Higgsfield, anche quando la persona ha già dato un'idea per un'ad: la sua
  idea entra nel brief dei subagenti, non li sostituisce. (Max, 03/11)

### Colori
- **Il colore d'accento del cliente si usa, ma come accento**: su un elemento (l'oggetto acceso, la console, il post-it,
  un gadget), non su tutta la scena. La base resta il colore principale del brand. Né assente (primo giro del B12) né
  dappertutto (secondo giro: «un po' troppo viola»). Si leggono nel brand kit quale colore è principale e quale è
  d'accento, e si rispettano i ruoli. (Max, 03/11)
- **Non tutto nero.** Il fondo nero di un brand vale per le grafiche costruite, non obbliga a scene buie: si possono fare
  scene di vita reale, con luce vera e i colori del cliente. (Max, 03/11)

### Brand
- **Il cliente si deve riconoscere a colpo d'occhio.** Seguire il format non basta: la creatività deve sembrare del
  cliente, con la sua palette nei ruoli giusti, i suoi elementi e il suo prodotto. Nel secondo giro del B12 il format
  era rispettato ma c'era «poco Learnn». Il primo giro, più nel brand, aveva stupito di più. (Max, 03/11)

### Schermi del prodotto
- **Il contenuto degli schermi cambia da un'ad all'altra.** Quando nella scena c'è il prodotto su un telefono o un
  computer, si mostrano corsi, pagine ed esperti diversi: mai la stessa schermata in tutto il lotto. Nel B13 e nel B14
  c'era sempre lo stesso corso. Si usa solo materiale vero: corsi che esistono, con il loro esperto vero (foto dal brand
  kit), verificati nella wiki. Il resto dello schermo segue la UI vera del prodotto. (Max, 03/11)
- **Quello che si vede sullo schermo è coerente con il tema dell'ad.** Se la creatività parla di AI, il corso (o la
  pagina, il prodotto) sullo schermo è di AI; se parla di social, è di social; e così per ogni tema. (Max, 03/11)
- **Gli oggetti e i dispositivi sono di oggi**, salvo che il format chieda un'epoca: computer, telefoni e scrivanie
  moderni. Nel bambino del B14 il PC anni 2000 andava sostituito con uno attuale. (Max, 03/11)
- **Lo schermo dell'app o del sito è una schermata vera.** Si prende dal brand kit, dal cliente o dal sito (le
  immagini della pagina), mai ridisegnata partendo da un'altra ad. La scena si genera con lo schermo vuoto e frontale,
  poi su Figma ci si appoggia la schermata vera, misurata sullo schermo. Se nel brand kit mancano le schermate, si
  chiedono al cliente e intanto si prendono dal sito. (Max, 16/11)
- **Fra le schermate vere si sceglie la più visiva:** grafici, card, foto, una chat breve. Non quella con un muro di
  testo: nella statica di Qura con «Protocollo» lo schermo era troppo pieno di testo. (Max, 16/11)

### Pubblico
- **Il pubblico è quello del cliente, non quello della reference.** Età, mestiere o situazione scritti nella reference
  («over 30», «over 50») non si copiano: si chiama il pubblico vero del cliente, con le sue parole. (Max, 03/11)

### Testo in overlay
- **Se il messaggio sta già nel visual, niente headline né copy in overlay.** Quando il testo fa parte della scena (il
  cartello, le tessere, il vapore, il biglietto, lo schermo della console) il visual è l'ad: su Figma al massimo logo,
  CTA e prove della scheda del cliente, piccoli e messi dove **non coprono il visual principale**. La priorità è il visual. (Max, 03/11)
- **Il testo piatto sopra la foto si mette su Figma, non si genera.** Citazioni, didascalie da meme, titoli e
  sottotitoli in tipografia pulita appoggiati sulla scena (il «No mamma…» del bambino, «Io quando…» del pranzo) vanno
  su Figma come livelli modificabili; nella scena si lascia lo spazio vuoto. Si genera solo il testo che sta **su un
  oggetto** o è scritto a mano: biglietto, vapore, post-it, lavagna, schermi. (Max, 03/11)
- **Il pulsante della CTA va disegnato bene**, come il pulsante del brand kit: pieno, proporzionato, con il testo
  centrato e leggibile. Il rettangolino con il bordo sottile del B14 era «un po' brutto». (Max, 03/11)

### Leggibilità e impaginazione
- **Testi più grandi.** L'ad si guarda sul telefono: headline almeno 96 px nei frame da 1080, copy almeno 52 px, CTA
  almeno 44 px, prove e disclaimer almeno 32 px. Se un testo non entra, si accorcia il testo, non il corpo. (Max, 24/11)
  Ribadito l'11/12 («piccolo testo», Alin su B18 e B19): il minimo vale anche per payoff, fonte e occhielli; nelle ad
  con un dato il numero sta intorno ai 200 px, la frase sopra i 50 e la CTA sui 40, come nelle statiche di Yara.
- **Il contrasto si controlla sempre.** Ogni testo si legge a colpo d'occhio sulla scena che ha dietro: almeno 4,5:1,
  misurato sui pixel, non a occhio. (Max, 24/11)
- **Niente fasce nere a caso.** Fasce, barre e riquadri dietro i testi messi lì per far leggere sembrano errori. Per la
  leggibilità prima il colore del testo e la zona giusta della scena; la card solo come ripiego, una, allineata e
  curata. Ogni elemento sull'ad deve avere un motivo. (Max, 24/11)

- **Le scritte piccole si devono leggere.** Occhiello e Trustpilot sono gli elementi che spariscono per primi: nel B18 di
  Qura erano «minuscoli, illeggibili». Si guarda ogni frame a 360 px di larghezza; se il Trustpilot cade su una zona
  scura e varia (alberi, folla), va su un fondo chiaro arrotondato, oppure si sposta. (Max, 11/12)
- **Gli spazi di Meta si rispettano sempre, «importantissimo».** Testi, logo, CTA e prove dentro la safe zone del
  9:16, controllata frame per frame prima della consegna. (Max, 11/12)
- **Meno elementi, ognuno con un motivo.** L'occhiello sopra il titolo («IL REGALO DI NATALE») si toglie se il titolo e
  la CTA dicono già il tema. Quando il messaggio sta tutto nel cartellone o nella nota, CTA e Trustpilot fuori non
  servono. (Max, 11/12, B18 di Qura)
- **Il Trustpilot solo dove il brand parla in prima persona.** Si mette quando l'ad ha un blocco di risposta diretta in
  overlay, cioè titolo e CTA del brand sopra una foto (nel B18: il nonno al parco, la neve, l'abbraccio, il manifesto
  del runner con la firma). Non si mette quando l'ad finge un oggetto o un supporto del mondo reale (il cartellone
  della metro, la nota del telefono, le due teche a confronto): lì un badge in sovrimpressione rompe la finzione e toglie
  forza al visual. Al massimo una prova per ad, vicina alla CTA, mai sopra il soggetto. Nel dubbio si toglie.
  (Max e Alin, 11/12)
- **Allineamenti puliti.** Dentro cartelloni e teche strette i testi sono centrati, e le stelle del Trustpilot sono
  centrate sotto il suo testo. Due colonne affiancate partono alla stessa altezza: oggetto all'altezza del telefono e
  testi allineati in alto fra loro. (Max, 11/12)
- **Trustpilot centrato tutto insieme.** Quando il testo del Trustpilot è centrato, anche le stelle sono centrate sotto
  di lui, in ogni formato: stelle a sinistra e testo al centro sembrano un errore. (Max, 11/12, B18 C3)
- **Niente pillola sulla parola chiave dentro un titolo lungo.** Il titolo resta un testo unico, normale, nel colore
  dell'ad. La pillola su una parola funziona solo su frasi brevi accanto a un numero, come nelle ad di Yara con i dati.
  (Max, 11/12, B18 C3)

- **Il quadrato non è un ritaglio del 9:16.** Nell'1:1 si rifà l'impaginazione: intestazione più compatta (CTA e
  Trustpilot sulla stessa riga, se serve), scena spostata in modo che il soggetto resti intero. Nel B18 di Qura le due
  persone del C8 erano tagliate e il telefono del C5 non si vedeva. Si controlla ogni 1:1 a schermo: soggetto,
  prodotto e telefono interi, altrimenti si ridimensionano o si tolgono. (Max, 11/12)

### Scene
- **Premium ed eleganti.** Ambienti curati (travertino, gallerie con le luminarie, una metro pulita), luce bella e
  radente, persone vestite bene. Un runner qualunque davanti a un muro scrostato è stato bocciato: «così non è molto
  elegante». (Max, 11/12)
- **Profondità, non scene piatte.** Un primo piano, uno sfondo sfocato con luci, una fonte di luce. I regali su una
  parete beige erano «un po' piatti». (Max, 11/12)
- **Chi si muove, si vede muoversi.** Una persona che corre o cammina davanti a un manifesto ha il mosso, come nelle
  reference: si aggiunge con una modifica della stessa foto (seedream), così il supporto non si sposta. (Alin, 11/12)
- **Il protagonista è vicino e grande.** Una persona piccola sullo sfondo non si vede: «si vede da lontano il tipo che
  corre». Quando la reference ha la persona in primo piano, la scena la tiene in primo piano. (Max, 11/12)
- **Le persone sembrano foto vere**, non fatte dall'AI. (Max, 09/12)
- **Lo sfondo racconta la frase.** Se il testo parla di forza a 70 anni, dietro c'è una palestra con un manubrio a
  terra, non una stoffa a tinta unita. Un fondo neutro va bene solo quando la frase non chiede una scena. (Alin, 11/12,
  B18 C6)

### Cartelloni e supporti
- **Frontali, dritti e credibili.** Cartelloni, manifesti e teche si generano vuoti, visti di fronte, in un ambiente
  bello. Uno storto, in prospettiva o in un posto brutto «non sembra vero» e si rifà la scena. (Max, 11/12)
- **Il contenuto sta dentro il supporto.** Niente che esce dai bordi: il contenuto si misura sulla parte chiara del
  supporto. Se una persona o un albero passano davanti, i testi stanno lontani da quel punto, così restano davanti come
  in una foto vera. (Max, 11/12)
- **Il logo sta dove parla il brand.** Nel cartellone in alto, centrato sulla parte del cliente. Non accanto al
  prodotto della concorrenza o del regalo di confronto. (Max, 11/12)
- **L'oggetto sta accanto alla scritta, non sotto.** Nel cartellone l'oggetto non copre il testo: si sposta di lato
  finché la frase si legge intera. Le varianti dello stesso cartellone cambiano l'ambiente intorno (muro, alberi,
  persone) e tengono uguale il cartellone. (Alin, 11/12, B18 C7)
- **I pannelli sono larghi abbastanza per testi grandi.** Se la scritta nel pannello è piccola, si allarga il pannello,
  non si rimpicciolisce il testo; la scritta del brand è la più forte. (Alin, 11/12, B18 C5)

### Format
- **Si capisce perché il format funziona e lo si conserva, registro visivo compreso.** Se la reference fa ridere perché
  è kitsch (il fiorellino «buongiornissimo» stile boomer che mandano le mamme), la versione resta kitsch e colorata,
  con la battuta sul problema del cliente. Non diventa una scena dark ed elegante «da romanzo». (Max, 03/11)
- **Il messaggio si capisce alla prima lettura, anche quando l'idea è furba.** In un poster «smarrito» l'oggetto perso
  è una cosa concreta e riconoscibile del problema del cliente. «Smarrita la prossima mossa» con un cavallo degli
  scacchi è sembrata un'idea geniale, ma non si è capita: una metafora che va spiegata non funziona. (Max, 03/11)
- **Un gioco deve avere senso, non solo la forma del gioco.** Nell'indovinello servono indizi veri e una soluzione che
  chi guarda indovina e che porta al cliente. Un post-it con l'impiccato e «P_RC_RSO» non ha senso: la forma c'era, il
  gioco no. (Max, 03/11)

- **Troppo uguale alla reference non va, anche se il copy è buono.** La barca sul bordo dell'oceano del B14 era la
  stessa scena della reference con il testo cambiato: «veramente troppo identica». Si tiene il meccanismo (la cosa
  piccola che diventa un abisso) e si cambia la scena: per esempio lui al computer al pranzo della domenica, a tavola
  con tutta la famiglia che mangia, chi in piedi e chi seduto, tanta gente. (Max, 03/11)

### Cosa ha funzionato (da tenere come esempio)
- La chiamata al pubblico scritta dentro un oggetto della scena: lo schermo di una console, un biglietto della
  lotteria, il vapore di un caffè, le tessere dello Scrabble. Testo in italiano generato nella scena, corto. (Max, 03/11,
  lotto B12 di Learnn)

## Per cliente

### Learnn
- **Il viola di Learnn si usa come accento**, su un elemento (per esempio la console viola trasparente della reference
  resta viola). La base resta nera e bianca. Vale anche se la pagina «Brand kit» su Figma dice «niente viola nelle creatività»: quella riga
  va aggiornata. Codici nella wiki: `#8c52ff` (acceso), `#5a2ba6` e `#2a1155` (scuri) per le grafiche, `#7945E3` nei
  token di prodotto. (Max, 03/11)
- Learnn non ha un pubblico per età: niente «over 30», «over 40». (Max, 03/11)
- **Non sempre Social Media Strategy.** Le schermate del brand kit (componenti «App Learnn / Mobile» e «Desktop» nel
  riquadro asset del B6) mostrano solo quel corso con Marta Vannelli: negli schermi si alternano altri corsi veri,
  meglio quelli AI che Learnn spinge (Claude, AI per il lavoro, agenti AI), con l'esperto vero preso da «Asset · 02
  Esperti». (Max, 03/11)
- Il corso mostrato sullo schermo è sempre del tema di cui parla l'ad. (Max, 03/11)

#### Cosa ha funzionato in Learnn
- **Approvate da Max (Learnn, 03/11):**
  - B13 C2, indovinello «Indovina chi sono» su fondo nero, soluzione «LEARN_» con l'ultima casella viola e il
    cartellino del prezzo;
  - B14 C2, lavagna «Solo ChatGPT / ChatGPT + Learnn»;
  - B14 C3, omini e specchio «Guarda questo tizio: 30 minuti di prompt per una mail da 3 righe.»;
  - B14 C6, fumetto «Senza Learnn / Con Learnn»;
  - B14 C4, il bambino serio al telefono «No mamma, sto solo collegando l'agente AI al mio second brain…»: «mi fa
    volare». Da rifare solo con PC e oggetti moderni, un altro corso sullo schermo e il bambino in camicia, senza giacca.
- **Il visual e il format funzionano, il testo no:** B13 C3, il biglietto nero «Cerchiamo freelance alle prese con un
  lavoro mai fatto.», e B13 C4, il vapore «Cerchiamo marketer con tanti tool AI e nessun playbook». Si tengono e si
  propongono testi nuovi. (Max, 03/11)
- **Testi scelti da Max per il B15 (Learnn, 03/11):** biglietto nero «Cerchiamo freelance che hanno detto "sì, lo so
  fare" e ora devono impararlo.»; vapore sull'idea «marketer con 5 abbonamenti AI ma che fanno ancora tutto a mano»
  (scelta sua, fra le proposte preferiva il numero dei tool contro il lavoro ancora manuale); pranzo della domenica con
  la didascalia originale «Io quando il «tutorial da 10 minuti» diventa la mia domenica.», non la versione limata.
- **Scartata:** B14 C1, «Caricamento: quello bravo con l'AI». (Max, 03/11)

### Qura
- **Le scene hanno lo stile delle immagini di Qura:** eleganti e un po' formali, luce calda, pochi oggetti, fondi beige
  e marroni sfumati, un'aria da cura. Non scene da scrivania o da ufficio piene di oggetti (pianta, tazza, penne), che
  sono lo stile di Learnn. Il concept della reference può restare: il MacBook con i post-it andava bene, l'ambiente no.
  (Max, 16/11)
- **Niente filtro giallo sulle scene di Qura**: colori neutri e veri. Nel prompt «neutral true-to-life colours, no
  yellow cast». (Max, 09/12)
- **Il telefono con l'app è bello e grande, con una schermata vera.** Le schermate vere, i mockup e gli elementi
  grafici dell'app stanno nel file Figma di Qura, pagina «Foto e immagini», sezione «Asset app qura (da Figma yara,
  11/12/2026)»: Protocollo, Metabolismo, DHEAS con il grafico, home con età biologica e griglia dei parametri,
  «Ottimizza la Vitamina D», telefono in mano, card Vitamina D con la griglia fuori range e lo storico, grafico a barre,
  notifiche iOS. Si parte da lì. Solo se nessuna va bene o è troppo piena di testo (la pagina «Protocollo» era
  «terrificante») la schermata si disegna su Figma, in italiano e solo con contenuti veri dell'offerta. Valori e numeri
  sulla schermata non si inventano. Non si aggiunge il telefono in ogni pannello: nelle teche a confronto del B18 era
  di troppo. (Max e Alin, 11/12)
- **Lo stile di Qura si prende dal Figma di Yara**, pagina «Figma yara» del file Qura (Brief #10 escluso: è Remy).
  Ispirazione al 60-65%, mai una copia. Cosa prendere: foto vere a tutto schermo, calde, spesso mosse o in controluce
  (tramonto, sport, viaggio); se non c'è foto, sfumature arancio, viola o marrone; titolo bianco grande in Plus
  Jakarta Sans, logo piccolo centrato in alto, CTA a pillola crema con testo marrone, una parola chiave in una pillola
  chiara, il testo lungo in una card scura sfocata; oggetti veri come supporto (foglietto sul frigo, scontrino, poster
  con QR, telefono in mano). Yara non usa serif: il serif sui numeri si mette solo quando lo chiede il brief, come nel
  B19. (Max e Alin, 11/12)
- **La CTA del regalo si capisce subito**: pillola rossa piena, testo grande («Quest'anno, regala qura a chi ami»), e
  dettagli rossi natalizi dove la scena li permette. (Max, 10/12, B18)

#### Cosa ha funzionato in Qura
- **B19 «Dati dei membri» (11/12):** le scene calde e reali (ragazzo al sole, donna nel prato, seta drappeggiata) e
  le impaginazioni di C2, C3 e C5: numero grande, frase sotto, card o cerchio di vetro. «Carine.»
- **B18 «Regalo» (11/12):** il nonno con il nipote al parco (C3), con i testi su crema in alto e il telefono inclinato a
  destra, «fighissima» già al primo giro. Il cartellone della metro con regalo e telefono (C7): «è bella, non
  rovinarla».
- **«Ti presentiamo il check-up completo di qura»** (B11_ 16/11, C1): lancio di prodotto preso da Superpower, telefono
  su piedistallo di travertino con drappo di seta e schermata vera dell'app. «Non incredibile ma giusta, si può
  lanciare così.» (Max, 16/11)
- **Post-it sul MacBook in stile Qura** (B7_ 04/11, C6-2) e **post-it contro telefono con l'app** (C4): «meglio di
  prima», «super utilizzabile». (Max, 16/11)
