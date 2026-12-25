# athena-languages

Skill per assistenti IA ([Claude](https://claude.ai), [Gemini](https://gemini.google.com) e [Mistral](https://chat.mistral.ai)) che aiuta studentesse e studenti della scuola secondaria di secondo grado a migliorare un proprio testo scritto in **italiano, inglese o tedesco**.

Deriva da [prompt-athena](../prompt-athena) e ne conserva lo stile prudente su privacy e uso dell'IA. Si basa sul Piano Athena della Provincia autonoma di Bolzano (cap. 6, Le lingue, e parti del cap. 7).

> **Stato: bozza 0.1.** Provata solo con testi inventati e con un solo modello. Non ancora provata con studenti reali, né su Gemini e Mistral.

## Che cosa fa
1. Legge il testo incollato o caricato dallo studente. Non chiede il ruolo.
2. Apre con un **semaforo** (privacy, possibile uso dell'IA, uso come valutazione o su prove in classe), con la fonte documentale.
3. Stima il **livello QCER** dal testo e lo dichiara come ipotesi. Se non riesce, lo chiede.
4. Fa **fino a 5 domande socratiche**, una per volta, con aiuto a gradini e fino a 4 tentativi per punto. Dopo il quarto tentativo propone una formulazione del solo punto in questione e spiega perché.
5. Guida lo studente alla **riscrittura** e consegna il **testo migliorato** (frutto della riscrittura) e un **report** con punti di forza, punti da migliorare ed errori a cui prestare attenzione.

La lingua delle risposte dipende dal livello: italiano ai livelli bassi, sempre più lingua del testo dal B1 in su.

## Che cosa non fa
- Non dà voti, punteggi o giudizi e non invia nulla a docenti o scuola. È uno strumento di **auto-miglioramento, non di valutazione**.
- Non elenca gli errori e non corregge al posto dello studente.
- Non scrive né traduce testi al posto dello studente.
- Non lavora su verifiche o prove in classe, né su testi con dati sensibili.
- Non accusa lo studente di aver usato l'IA e non usa rilevatori automatici.
- Non dà pareri legali.

## Scarica il pacchetto
Scegli il pacchetto per la tua piattaforma:
- **Claude:** [athena-languages.skill](https://github.com/G-Steam-Bolzano/athena-languages/releases/latest/download/athena-languages.skill) (è un file ZIP e punta sempre alla release più recente).
- **Gemini e Mistral:** [athena-languages.zip](https://github.com/G-Steam-Bolzano/athena-languages/releases/latest/download/athena-languages.zip). Va scompattato: serve la cartella `athena-languages` che contiene direttamente `SKILL.md`.
- Tutte le versioni: pagina [Releases](https://github.com/G-Steam-Bolzano/athena-languages/releases/latest).

> Il repository è privato: i link funzionano solo per chi ha accesso. Quando sarà pubblico, saranno aperti a tutti.

**Per utenti tecnici:** il pacchetto si può generare dal repository con `./scripts/build-skill.sh` (terminale su macOS o Linux):

```bash
git clone https://github.com/G-Steam-Bolzano/athena-languages.git
cd athena-languages
./scripts/build-skill.sh
```

Lo script crea `athena-languages.skill` (per Claude), `athena-languages.zip` e la cartella `dist/athena-languages/` (per Gemini e Mistral). Controlla anche i requisiti di Gemini: nome in minuscolo con trattini, `SKILL.md` nella radice, solo file di testo e PDF, nessun file nascosto, dimensione sotto i 100 MB.

I nomi delle voci nelle interfacce cambiano con gli aggiornamenti delle piattaforme. Se un passaggio non corrisponde, fa fede la guida ufficiale della piattaforma. I percorsi sono ripresi da prompt-athena e vanno riverificati alla prima installazione.

## Installazione su Claude
Claude.ai non aggiorna da solo le skill degli account individuali: quando esce una nuova versione, caricala di nuovo.

**Prerequisiti**
- Un account su [Claude.ai](https://claude.ai) con un piano che supporta le skill personalizzate.
- L'esecuzione del codice abilitata, in **Personalizza > Funzionalità**. Se non è attiva, la skill appare disattivata.
- Piani Team ed Enterprise: l'abilitazione si fa a livello di organizzazione (Impostazioni organizzazione > Plugin e competenze). Se non trovi l'opzione di caricamento, chiedi all'amministratore.

**Passi**
1. Scarica [athena-languages.skill](https://github.com/G-Steam-Bolzano/athena-languages/releases/latest/download/athena-languages.skill).
2. Accedi a [Claude.ai](https://claude.ai) e apri **Plugin** dal menu principale.
3. Clicca **Aggiungi** e scegli **Carica plugin**.
4. Seleziona il file `athena-languages.skill`. Non serve scompattarlo. Se il tuo browser (per esempio Safari) lo apre da solo, ricomprimi la cartella `athena-languages/` in un unico file ZIP prima di caricarla.
5. Attendi la fine del caricamento: `athena-languages` compare nell'elenco.
6. Controlla che l'interruttore sia **attivo**.

Guida ufficiale: [Usa le competenze in Claude](https://support.claude.com/it/articles/12512180-using-skills-in-claude).

**Prova**
Apri una nuova conversazione, incolla un testo breve in inglese con qualche errore (per esempio un racconto al passato scritto al presente) e scrivi: "Controlla il mio testo". Claude dovrebbe attivare la skill, aprire con il semaforo e la fonte, stimare il livello e fare una sola domanda, senza elencare né correggere gli errori.

## Installazione su Gemini
Gemini usa lo stesso formato skill di Claude. Le skill sono disponibili su app mobile, app per Mac e web.

**Passi**
1. Scarica [athena-languages.zip](https://github.com/G-Steam-Bolzano/athena-languages/releases/latest/download/athena-languages.zip) e scompattalo: ottieni la cartella `athena-languages` con dentro `SKILL.md`.
2. Vai su [gemini.google.com](https://gemini.google.com) e apri la pagina **Skills**.
3. In alto clicca **Upload** e scegli l'opzione **cartella**. L'interfaccia accetta la cartella, non lo ZIP.
4. Seleziona la cartella `athena-languages` (quella che contiene direttamente `SKILL.md`, non una cartella che la contiene).
5. Rivedi nome e descrizione e clicca **Create**.
6. Controlla che la skill sia **attiva**. Gemini la usa quando è pertinente, oppure la richiami con `/` o `@`.

Guide ufficiali: [crea e gestisci skill](https://support.google.com/gemini?p=lm_skills_upload), [norme sui contenuti](https://support.google.com/gemini?p=pn_skills).

**Prova**
Incolla un testo breve con qualche errore e verifica gli stessi comportamenti descritti per Claude. Dettagli in [`gemini/SETUP.md`](gemini/SETUP.md).

Su Gemini la skill non si condivide con un link pubblico: ogni persona carica il proprio pacchetto.

## Installazione su Mistral (Vibe)
Mistral Vibe supporta le Skills secondo lo standard Agent Skills. Gli agenti di Le Chat sono legacy e non vanno usati per questa skill.

**Passi**
1. Scarica [athena-languages.zip](https://github.com/G-Steam-Bolzano/athena-languages/releases/latest/download/athena-languages.zip) e scompattalo: ottieni la cartella `athena-languages` con dentro `SKILL.md`.
2. In Mistral Vibe vai su **Contesto > Skills**.
3. Clicca **Importa**.
4. Seleziona la cartella `athena-languages` (quella che contiene direttamente `SKILL.md`). Titolo, descrizione e istruzioni vengono letti dalla skill. I file in `references/` e `fonti/` sono i file di supporto.
5. Richiama la skill con `/athena-languages`.

**Prova**
Richiama la skill, incolla un testo breve con qualche errore e verifica gli stessi comportamenti descritti per Claude. Dettagli in [`mistral/SETUP.md`](mistral/SETUP.md).

Due punti sono ancora da verificare sulla documentazione di Mistral: se reimportare aggiorna la skill esistente, e come cambiare l'ambito (Personal o Workspace) dopo la creazione.

## Come usare la skill
Incolla il testo che hai scritto, in italiano, inglese o tedesco, oppure caricalo come documento. Non inserire dati personali: niente nomi, cognomi, classe, scuola, indirizzi o dati di salute.

La skill ti dice subito cosa vede (semaforo) e che livello ipotizza. Poi ti fa una domanda per volta: rispondi con il ragionamento, non solo con la forma giusta. Se non trovi un punto, ti dà un aiuto sempre più esplicito, fino a 4 tentativi. Alla fine riscrivi il testo e ricevi il testo migliorato e un report.

Non puoi chiederle di correggere o riscrivere il testo al posto tuo: lavora con domande perché tu impari a trovare gli errori. Non usarla durante una verifica in classe.

## Aggiornare la skill
- **Claude:** in **Plugin** rimuovi la versione precedente, scarica di nuovo `athena-languages.skill` e caricalo.
- **Gemini:** scarica di nuovo `athena-languages.zip`, scompattalo e ricarica la cartella dalla pagina **Skills**.
- **Mistral:** scarica di nuovo `athena-languages.zip`, scompattalo e reimporta la cartella da **Contesto > Skills > Importa** (vedi i punti da verificare qui sopra).

Il campo `version` in `SKILL.md` indica la versione del pacchetto.

## Problemi comuni
- **Non vedo "Carica plugin" sotto "Aggiungi" (Claude):** abilita l'esecuzione del codice in **Personalizza > Funzionalità**. Se ancora non appare, il piano potrebbe non supportare le skill personalizzate.
- **Il caricamento viene rifiutato:** controlla che il file sia uno ZIP (`.skill` lo è) con dentro la cartella `athena-languages/` e il file `SKILL.md`. Su Gemini e Mistral carica la cartella, non lo ZIP.
- **La skill non si attiva da sola:** scrivi in modo esplicito ("controlla il mio testo di tedesco") o verifica che l'interruttore sia attivo. Su Gemini e Mistral richiamala con `/`.
- **Le risposte sono più lunghe del previsto o la skill elenca gli errori:** il comportamento può variare tra piattaforme. Segnalalo ai referenti del progetto, indicando la piattaforma e il testo usato (senza dati personali).

## Struttura
- `SKILL.md`: istruzioni principali.
- `references/`: semaforo, metodo, criteri e livelli, normativa, schede del Piano Athena.
- `fonti/`: documenti originali (Piano Athena, griglia QCER).
- `gemini/` e `mistral/`: guide di installazione.
- `scripts/`: script che genera i pacchetti (`build-skill.sh`).

## Fonti
- Piano Athena (Provincia autonoma di Bolzano, versione 24/08/2026).
- QCER, griglia di autovalutazione (Tavola 2). Descrittori consultabili su [Europass](https://europass.europa.eu/it/common-european-framework-reference-language-skills).
- Scheda normativa di prompt-athena (GDPR, età del consenso digitale).

## Limiti noti
- I valori iniziali (4 tentativi, 5 domande, gradini, soglie del semaforo, criteri) sono in corso di sperimentazione con docenti e studenti.
- L'elenco degli errori tipici per lingua in `references/criteri-e-livelli.md` è in corso di sperimentazione con docenti di lingue.
- La skill vede solo la conversazione: non può sapere chi la usa. Il blocco per uso come valutazione è una barriera, non una garanzia.

## Licenza
La skill (`SKILL.md`, `references/` e questo README) è distribuita con licenza [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.it), la stessa di [prompt-athena](../prompt-athena) da cui deriva: puoi riusarla e modificarla citando la fonte e mantenendo la stessa licenza. Il testo completo è nel file [LICENSE](LICENSE). Il Piano Athena, su cui si basa, è distribuito con la stessa licenza.

La skill non fornisce pareri legali. Per i casi concreti rivolgersi a DPO, dirigente o regolamento d'istituto.
