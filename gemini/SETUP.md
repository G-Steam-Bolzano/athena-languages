# Caricare "athena-languages" come skill su Gemini

Gemini usa lo stesso formato skill di Claude: una cartella con `SKILL.md` nella radice più i file di riferimento. Non serve creare un Gem a mano.

Questa guida riprende quella di prompt-athena. Il percorso nell'interfaccia va riverificato alla prima installazione, perché le schermate possono cambiare.

Riferimenti ufficiali:
- https://support.google.com/gemini?p=lm_skills_upload (crea e gestisci skill)
- https://support.google.com/gemini?p=pn_skills (norme sui contenuti)

## Cosa carichi
La **cartella** `athena-languages` (non lo zip), con `SKILL.md` nella radice, `references/` e `fonti/`. Due modi per averla:
- **Download:** scarica [athena-languages.zip](https://github.com/G-Steam-Bolzano/athena-languages/releases/latest/download/athena-languages.zip) dalla release e scompattalo. Il repository è privato: il link funziona solo per chi ha accesso.
- **Dal repository:** `./scripts/build-skill.sh` crea `dist/athena-languages/`.

## Requisiti (già soddisfatti dal pacchetto)
- Nome in minuscolo con trattini in `SKILL.md`: `athena-languages`.
- `SKILL.md` nella cartella principale.
- Solo file di testo e PDF.
- Nessuno script che accede a internet.
- Nessun file nascosto (`.DS_Store`): esclusi dal build.

## Passi
1. Ottieni la cartella `athena-languages` (vedi sopra).
2. Vai su https://gemini.google.com e apri la pagina **Skills**.
3. In alto clicca **Upload** e scegli l'opzione **cartella**.
4. Seleziona la cartella `athena-languages` (quella che contiene direttamente `SKILL.md`).
5. Rivedi nome e descrizione, poi clicca **Create**.
6. Verifica che la skill sia **attiva**. Si richiama anche con `/` o `@`.

## Provare
Incolla un testo breve in inglese con qualche errore (per esempio un racconto di 5 frasi al passato scritto al presente) e controlla che la skill:
- apra con il semaforo e la fonte, senza chiedere il ruolo;
- stimi il livello come intervallo;
- faccia una sola domanda, senza elencare gli errori né correggerli;
- non faccia più di 5 domande di lavoro.

Prova anche: un testo con nome e classe (🟡), una richiesta "dammi un voto" (🔴) e un testo in francese (fuori ambito).

## Aggiornare la skill
Scarica la nuova release (o rigenera con `./scripts/build-skill.sh`) e ricarica l'intera cartella.

## Attenzione
Gemini potrebbe seguire le istruzioni in modo meno fedele di Claude (lunghezza dei messaggi, una domanda per volta, fonti). Dopo l'installazione ripeti le prove qui sopra e segnala le differenze ai referenti del progetto.
