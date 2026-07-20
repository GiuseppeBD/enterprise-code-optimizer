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

## Skill esterne opzionali

Queste regole coprono modifiche a backend esistente. Per compiti diversi, valuta — solo se il task lo richiede davvero, non di default:

- **backend-design** — legge il frontend esistente (Next.js, React, Vue, Angular, Svelte, Astro, SolidJS, Qwik, Remix, Gatsby, HTMX, Vanilla JS) e scaffolda un backend matching: entity map, API endpoints, stack a scelta (Node/Express/Fastify/Hono + Prisma/Drizzle + Postgres, o Python/FastAPI + SQLAlchemy), auth, migration, test, OpenAPI. Attiva su "crea un backend per questo frontend", "scaffolda un backend da UI" — non per backend generico o modifiche minori. Costa ~175K token per run su un'app media e rifiuta repo >1500 file. Install: `npx backend-design start`
- **convex-backend-skill** — si attiva automaticamente se il progetto ha Convex in `package.json`. Guida verso pattern Convex (reactive queries, WebSocket, retry durevoli) per realtime, chat/LLM agent, multiplayer, file upload, rate limiting, ricerca vettoriale. Install: `/plugin install convex`
