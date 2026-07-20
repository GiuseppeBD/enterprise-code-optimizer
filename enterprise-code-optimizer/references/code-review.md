# Code Review

Regole specifiche per l'auto-revisione critica di una modifica prima di consegnarla, come se fossi il reviewer di una Pull Request altrui. Il framework generale (inclusa la checklist VERIFY) resta quello di SKILL.md — questo file si attiva per revisioni formali o modifiche di rischio medio/alto.

## Postura del reviewer

Rileggi la modifica con distacco, come se non l'avessi scritta tu: cerca attivamente ragioni per cui potrebbe essere sbagliata, invece di cercare conferma che sia giusta. Un self-review che si limita a rileggere "sembra a posto" non vale nulla.

## Cosa cercare

- **Bug**: casi limite non gestiti (null, vuoto, zero, negativo, concorrenza), condizioni al contorno negli indici/range, logica booleana invertita.
- **Regressioni**: comportamento preesistente non richiesto che questa modifica altera involontariamente — confronta esplicitamente prima/dopo per i percorsi non toccati intenzionalmente.
- **Duplicazione introdotta**: la modifica ha ricreato qualcosa che esisteva già altrove nel codebase?
- **Incoerenza**: naming, stile, gestione errori o struttura che si discostano dal resto del file/modulo senza motivo.
- **Scope creep**: file o righe modificate che non erano necessarie per l'obiettivo del task.
- **Test**: se il progetto ha test per questo modulo, sono stati aggiornati per riflettere la modifica? Se non esistono e la modifica è non banale, vale la pena segnalarlo nell'output invece di ignorarlo silenziosamente.

## Severità

Quando trovi un problema, classificalo prima di decidere se bloccare la consegna:

| Severità | Esempio | Azione |
|---|---|---|
| Bloccante | bug che rompe il caso d'uso principale, falla di sicurezza, perdita dati | Correggi prima di consegnare |
| Da segnalare | edge case raro non gestito, debito tecnico preesistente notato di passaggio | Menziona nell'output, non bloccare per questo |
| Stilistico | preferenza personale non condivisa dal progetto | Ignora se non contraddice le convenzioni esistenti |

## Prima di consegnare

- Ho riletto la modifica cercando attivamente difetti, non conferme?
- Ogni problema bloccante trovato è stato corretto, non solo annotato?
- L'output finale comunica chiaramente eventuali problemi non bloccanti lasciati intenzionalmente?

## Skill esterne opzionali

Per revisioni formali di PR con processo strutturato multi-fase, valuta — solo se richiesto esplicitamente, non di default:

- **code-review-skill** — processo a 4 fasi (Context Gathering → High-Level → Line-by-Line → Summary), con severity labeling (blocking, important, nit, suggestion, learning, praise) e supporto per 20+ linguaggi/framework (React, Vue, Rust, TypeScript, TanStack Query, Java, Python, Go, ecc). Attiva su richiesta esplicita di "code review" formale, o modifiche che toccano più moduli/contratti pubblici. Disponibile in `awesome-claude-code`.
- Nota: `/code-review ultra` (integrato in Claude Code) copre già una review multi-agent cloud del branch/PR corrente — valuta prima quella se è disponibile nell'ambiente, prima di installare una skill esterna equivalente.
