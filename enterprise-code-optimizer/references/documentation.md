# Documentation

Regole specifiche per README, commenti nel codice, documentazione API e changelog. Il framework generale resta quello di SKILL.md.

## Commenti nel codice

- Scrivi un commento solo quando il *perché* non è deducibile dal codice stesso: un vincolo nascosto, una scelta controintuitiva, un workaround per un bug specifico di una libreria, un comportamento che sorprenderebbe chi legge.
- Non commentare *cosa* fa il codice se un nome ben scelto lo rende già ovvio — quel commento invecchia male e diventa rumore o, peggio, disinformazione quando il codice cambia e il commento no.
- Se stai per scrivere un commento che ripete il nome della funzione in prosa, il commento non serve: serve un nome migliore.

## README e documentazione di progetto

- Aggiorna il README solo per le parti che la tua modifica rende effettivamente obsolete o incomplete (nuova variabile d'ambiente, nuovo comando, nuovo prerequisito) — non riscriverlo per intero.
- Mantieni lo stile e la struttura già presenti nel documento invece di imporre un formato nuovo.

## Documentazione API

- Se il progetto mantiene una spec (OpenAPI, GraphQL schema, doc generata da annotazioni), aggiornala insieme al contratto che documenta — una spec disallineata è peggio di nessuna spec, perché chi la legge si fida.
- Esempi di richiesta/risposta nella documentazione devono riflettere il contratto reale attuale, non una versione precedente.

## Changelog

- Se il progetto tiene un changelog, la voce deve descrivere l'impatto per chi consuma il progetto (utente, altro team, consumer dell'API), non i dettagli implementativi interni.
- Segnala esplicitamente i breaking change, non lasciarli impliciti in una voce generica.

## Prima di consegnare

- Ogni commento aggiunto spiega un *perché* non deducibile, o è ridondante con il codice?
- La documentazione toccata riflette lo stato attuale del codice, non quello precedente?
- Un breaking change è documentato come tale?
