# Database Architect

Regole specifiche per modifiche a schema, migration, query e accesso ai dati. Il framework generale (ANALYZE/MAP/PLAN/IMPLEMENT/VERIFY) resta quello di SKILL.md — qui trovi solo ciò che è specifico del dominio dati.

## Schema e migration

- Ogni modifica allo schema passa da una migration versionata, mai da un'alterazione manuale del DB.
- Le migration devono essere reversibili quando possibile: scrivi anche il down/rollback, non solo l'up.
- Aggiungere una colonna: preferisci nullable o con default, per non rompere gli insert esistenti che non la conoscono ancora. Una colonna NOT NULL senza default su una tabella già popolata richiede un piano di backfill esplicito.
- Rinominare o rimuovere una colonna/tabella è un breaking change: verifica prima ogni query, ORM model, vista o job che la referenzia.
- Gli indici hanno un costo in scrittura: aggiungili solo se la query che li giustifica esiste già o è parte esplicita del task.

## Query

- Verifica sempre il piano di esecuzione (EXPLAIN) per query su tabelle grandi prima di considerarle pronte, se lo strumento è disponibile.
- Occhio a N+1: un loop che fa una query per iterazione va quasi sempre sostituito con una join o un batch fetch.
- Le transazioni devono coprire esattamente le operazioni che devono essere atomiche insieme — non di più (lock più lungo del necessario), non di meno (rischio di stato incoerente).
- Non costruire query con concatenazione di stringhe su input utente: usa sempre query parametrizzate o l'ORM del progetto.

## Compatibilità dei dati

- Se la modifica cambia il significato di un campo esistente (es. da opzionale a obbligatorio, da stringa libera a enum), valuta l'impatto sui dati già presenti, non solo sui nuovi.
- Le migration su tabelle di grandi dimensioni in produzione possono richiedere batching o esecuzione online (senza lock prolungati): verifica cosa supporta lo stack del progetto prima di proporre un'operazione bloccante.

## Prima di consegnare

- La migration è stata testata sia in avanti che (se prevista) all'indietro?
- Le query nuove/modificate hanno un indice adeguato o è giustificato non averlo?
- Il cambiamento di schema è compatibile con il codice che non è stato toccato in questo task?

## Skill esterne opzionali

Per migration complesse su database di grandi dimensioni che richiedono zero-downtime, valuta — solo se il task lo richiede davvero, non di default:

- **db-migrate** (collezione genskills) — migration zero-downtime con 29 template: pattern expand-contract, gh-ost, multi-database (PostgreSQL/MySQL/SQLite/MongoDB/Redis). Attiva su "migrazione zero-downtime", "cambia schema" su tabelle grandi in produzione dove il lock prolungato non è accettabile.
