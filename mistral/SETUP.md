# Caricare "athena-languages" come skill su Mistral (Vibe)

Mistral Vibe supporta le Skills secondo lo standard Agent Skills: una cartella con `SKILL.md` nella radice più i file di riferimento. È lo stesso pacchetto usato per Claude e Gemini.

Gli agenti di Le Chat sono legacy: non vanno usati per questa skill.

Questa guida riprende quella di prompt-athena. Il percorso va riverificato alla prima installazione.

## Cosa carichi
La **cartella** `athena-languages`. Due modi per averla:
- **Download:** scarica [athena-languages.zip](https://github.com/G-Steam-Bolzano/athena-languages/releases/latest/download/athena-languages.zip) dalla release e scompattalo. Il repository è privato: il link funziona solo per chi ha accesso.
- **Dal repository:** `./scripts/build-skill.sh` crea `dist/athena-languages/`.

## Passi
1. Ottieni la cartella `athena-languages` (vedi sopra).
2. In Mistral Vibe vai su **Contesto > Skills**.
3. Clicca **Importa**.
4. Seleziona la cartella `athena-languages` (quella che contiene direttamente `SKILL.md`). Titolo, descrizione e istruzioni vengono letti dalla skill stessa.
5. Richiama la skill con `/athena-languages`.

## Provare
Richiama la skill e incolla un testo breve con qualche errore. Controlla che la skill apra con il semaforo e la fonte, faccia una sola domanda per volta, non elenchi né corregga gli errori e rispetti il limite di 5 domande. Prova anche un testo con nome e classe (🟡), una richiesta "dammi un voto" (🔴) e un testo in francese (fuori ambito).

## Verifiche dopo l'installazione
- **Trova i file di supporto?** Chiedi un riferimento (per esempio perché non vuole dati personali) e controlla che risponda dai file `references/`.
- **Rispetta il semaforo?** Incolla un testo con dati sensibili e verifica che si fermi.

## Aggiornare la skill
Scarica la nuova release (o rigenera con `./scripts/build-skill.sh`) e reimporta la cartella da **Contesto > Skills > Importa**. [DA VERIFICARE: se reimportare aggiorna la skill esistente o ne crea una nuova. Nel secondo caso rimuovi prima la versione precedente.]

## Condivisione
Alla creazione scegli l'ambito: **Personal** (solo tu) o **Workspace** (tutti i membri). [DA VERIFICARE: dove si cambia l'ambito dopo la creazione e chi può modificarlo.]
