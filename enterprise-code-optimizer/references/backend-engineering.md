# Backend Engineering

Regole specifiche per modifiche a business logic, servizi, use case e integrazioni lato server. Il framework generale resta quello di SKILL.md.

## Separazione delle responsabilità

- Rispetta la stratificazione già presente nel progetto (es. controller/handler → service/use case → repository): non far saltare la business logic direttamente nel layer di accesso ai dati o nel controller se il progetto non lo fa già altrove.
- Una funzione/servizio dovrebbe avere una sola ragione per cambiare: se stai aggiungendo un secondo motivo (es. anche notificare, anche loggare su un sistema esterno), valuta se va in un collaboratore separato invece di infilarlo nello stesso metodo.

## Concorrenza e stato condiviso

- Operazioni asincrone/parallele su risorse condivise (contatori, saldi, file) vanno protette da race condition — verifica se serve un lock, una transazione, o un'operazione atomica a livello di storage.
- Idempotenza: se l'operazione può essere ritentata (retry, coda, webhook), verifica che eseguirla due volte non produca un effetto doppio (es. doppio addebito, doppia email).

## Gestione errori ed eccezioni

- Distingui errori attesi (validazione fallita, risorsa non trovata) da errori inattesi (bug, servizio esterno giù): i primi vanno gestiti con un percorso esplicito, i secondi propagati/loggati, non silenziati con un catch generico che nasconde il problema.
- Timeout e retry su chiamate a servizi esterni: verifica che esistano già nel progetto prima di aggiungerne di nuovi con policy diverse.

## Integrazioni esterne

- Ogni chiamata a un servizio esterno è un punto di fallimento: verifica cosa succede al resto del flusso se quella chiamata fallisce o è lenta.
- Non fidarti ciecamente dello schema di risposta di un servizio esterno: valida i campi che usi davvero, soprattutto se sono opzionali nella loro documentazione.

## Prima di consegnare

- La modifica rispetta la stratificazione esistente del progetto?
- Cosa succede se questa operazione viene eseguita due volte, o in parallelo da due richieste?
- Gli errori di questo percorso sono gestiti in modo coerente con il resto del codebase?
