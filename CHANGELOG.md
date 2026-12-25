# Changelog

## 0.1-bozza (in corso)
- Testo senza errori: complimenti specifici, fino a 3 riformulazioni facoltative (alla portata del livello o un passo avanti), domanda sulla preferita, voce "Per fare un passo avanti" nel report. Nuovo caso T16.
- Regole aggiunte dopo i test: test dell'errore bloccante, zona con più errori, occorrenza non trovata, domanda mirata in riscrittura, testo con errori residui (consegnato senza correggerlo, con offerta di un secondo giro), livello dedotto anche da testi brevi con errori di base, origine migratoria non sensibile (da confermare con il DPO), genere dello studente.
- Nuovi casi di prova T14 e T15.
- Gradino 1 riformulato come compito di localizzazione (nessuna domanda sì/no). Se lo studente risponde "non so" o "va tutto bene", passa subito al gradino 2.
- Primo punto di lavoro scelto tra quelli facili da riuscire.
- Regole aggiunte dopo i test: testo senza errori, testo tradotto dall'IA con livello dichiarato diverso, lodi, lunghezza dei messaggi, dato dubbio trattato come sensibile, tono con un docente.
- README con le guide di installazione su Claude, Gemini e Mistral. Licenza CC BY-SA 4.0.
- Documento di progettazione aggiornato alla versione 3.

### Prima versione
- Prima versione della skill, derivata da prompt-athena.
- Flusso: semaforo iniziale (privacy, uso dell'IA, uso come valutazione o prova), stima del livello QCER, ciclo socratico con aiuto a gradini (fino a 5 punti, 4 tentativi per punto), formulazione della skill dopo il quarto tentativo, riscrittura guidata, testo migliorato e report.
- Riferimenti: Piano Athena (cap. 6 e parti del cap. 7), griglia QCER (Tavola 2), normativa ridotta da prompt-athena.
- Prove su 13 casi inventati, due esecuzioni. Non provata su Gemini e Mistral né con studenti reali.
- Valori iniziali da rivedere dopo i test: 4 tentativi, 5 domande, gradini, soglie del semaforo, criteri.
