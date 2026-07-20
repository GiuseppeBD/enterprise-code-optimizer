# API Design

Regole specifiche per progettare o modificare endpoint, contratti e formati di risposta. Il framework generale resta quello di SKILL.md.

## Compatibilità del contratto

- Aggiungere un campo alla risposta è quasi sempre sicuro; rimuovere o rinominare un campo esistente è un breaking change per ogni consumer, interno o esterno.
- Aggiungere un parametro di richiesta obbligatorio rompe i client esistenti: se serve, rendilo opzionale con un default che preserva il comportamento precedente, oppure introduci una nuova versione.
- Se il progetto versiona le API (es. `/v1`, `/v2`, header di versione), un breaking change va nella versione nuova, non modificando quella esistente in produzione.

## Coerenza

- Segui le convenzioni già in uso nel progetto per naming (snake_case vs camelCase), formato date, paginazione, gestione errori e codici di stato HTTP — non introdurre uno stile diverso solo per l'endpoint nuovo.
- I codici di errore devono essere semanticamente corretti (400 per input invalido, 401/403 per auth, 404 per risorsa assente, 409 per conflitto, 500 solo per errori inattesi) e coerenti con come il resto dell'API li usa.
- Il formato dell'errore (struttura del body) deve essere lo stesso già usato altrove nell'API, non uno nuovo inventato per l'occasione.

## Validazione e documentazione del contratto

- Ogni campo di input nuovo va validato (tipo, presenza, range/formato) allo stesso livello di rigore degli altri campi dell'endpoint.
- Se il progetto mantiene una spec (OpenAPI/Swagger, GraphQL schema, tipi condivisi con il frontend), aggiornala insieme al codice — un contratto disallineato dalla spec è un bug latente per ogni consumer.

## Prima di consegnare

- Un client che chiama questo endpoint con il payload di prima continua a funzionare?
- Il formato di risposta ed errore è coerente con gli altri endpoint dell'API?
- La spec/documentazione del contratto è aggiornata, se esiste?
