# Security Audit

Regole specifiche per modifiche che toccano autenticazione, autorizzazione, input utente o dati sensibili. Il framework generale resta quello di SKILL.md.

## Principio guida

Ogni input che arriva da fuori il confine di fiducia del sistema (utente, client, API esterna, file caricato, query string, header) è ostile finché non è validato. Non fidarti mai della validazione lato client come unica difesa: deve esistere anche lato server.

## Checklist per input e injection

- SQL/NoSQL: query parametrizzate, mai concatenazione di stringhe con input utente.
- Comandi di sistema: evita di costruire comandi shell da input utente; se inevitabile, usa allowlist rigide, mai escaping "a mano".
- Output verso HTML: assicurati che l'input utente sia sempre escapato/sanitizzato prima del render (protezione XSS), soprattutto se il framework lo fa automaticamente solo in alcuni casi.
- Upload di file: verifica tipo reale (non solo estensione), dimensione, e dove viene salvato il file.

## Autenticazione e autorizzazione

- Una modifica che tocca un endpoint o una risorsa protetta deve preservare il controllo di autorizzazione esistente — verifica che il check ci sia ancora dopo la modifica, non solo che il codice compili.
- Attenzione agli IDOR: un endpoint che accetta un ID deve verificare che l'utente corrente abbia il permesso su *quella* risorsa, non solo di essere autenticato.
- Non ridurre lo scope di un token/permesso "per far funzionare più in fretta" un test o una feature: se serve un permesso più ampio, va deciso esplicitamente, non aggirato.

## Segreti e dati sensibili

- Nessun secret, token, password o chiave API hard-coded nel codice, nei log o nei messaggi di errore.
- I dati sensibili (PII, credenziali, dati di pagamento) non vanno loggati in chiaro.
- CSRF: se la modifica introduce un endpoint che cambia stato (POST/PUT/DELETE) raggiungibile da browser, verifica che la protezione CSRF del framework sia applicata.

## Prima di consegnare

- Un utente non autorizzato può raggiungere questa funzionalità aggirando i controlli?
- Un utente autorizzato ma su un'altra risorsa può accedere a dati non suoi?
- C'è un solo punto in cui l'input entra nel sistema, ed è validato lì?

## Skill esterne opzionali

Queste regole coprono le modifiche di sicurezza "normali" durante l'IMPLEMENT. Per un audit formale e strutturato, valuta — solo se richiesto esplicitamente, non di default:

- **security-audit-skill** (Cloudflare) — audit di sicurezza multi-fase con findings verificabili indipendentemente: OWASP Top 10, vulnerabilità nelle dipendenze, secret detection, analisi CSP. Attiva su "audit di sicurezza", "security review", "OWASP". Disponibile in `awesome-claude-code`.
