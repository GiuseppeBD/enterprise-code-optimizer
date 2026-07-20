# Testing Strategy

Regole specifiche per scrivere o modificare unit test, integration test ed e2e test. Il framework generale resta quello di SKILL.md.

## Cosa testare a quale livello

- **Unit**: logica pura, funzioni con poche dipendenze, edge case matematici/di validazione — veloci, isolati, senza I/O reale.
- **Integration**: interazione tra due o più componenti reali del sistema (es. service + database reale o in-memory) — verifica che i pezzi si incastrino, non la logica interna di ciascuno.
- **E2E**: flusso completo dal punto di vista dell'utente/client — riservali ai percorsi critici, sono lenti e costosi da mantenere.

Segui il livello di test già prevalente nel progetto per il tipo di codice che stai toccando, invece di introdurne uno nuovo senza motivo.

## Cosa rende un test utile

- Testa il comportamento (cosa fa il codice per un dato input) non l'implementazione (come lo fa internamente) — un test troppo legato ai dettagli interni si rompe a ogni refactoring anche quando il comportamento è corretto.
- Copri il caso felice, almeno un edge case realistico, e il caso di errore/input invalido se la funzione può fallire.
- Un test deve fallire per una ragione chiara e specifica: se il nome/assert non basta a capire cosa si è rotto, va migliorato.

## Mock e doppi di test

- Mocka solo ciò che è esterno al confine del test (rete, filesystem, tempo, servizi terzi) — mockare la logica interna del sistema sotto test svuota il test del suo valore.
- Non mockare per far passare un test che altrimenti fallirebbe legittimamente: se il test fallisce, prima capisci se il bug è nel codice o nel test.

## Quando la fix richiede un test

Se hai corretto un bug, aggiungi (quando possibile) un test che lo avrebbe intercettato prima della fix — è la verifica più concreta che il problema è davvero risolto e non regredirà.

## Prima di consegnare

- I test nuovi verificano comportamento reale, non solo che il codice "non lanci eccezioni"?
- I test esistenti continuano a passare senza essere stati alterati per convenienza?
- Il livello di test scelto (unit/integration/e2e) è coerente con cosa si sta verificando?

## Skill esterne opzionali

Per scrittura massiva di test (non uno o due test mirati alla modifica corrente), valuta — solo se il task lo richiede davvero, non di default:

- **test-generator** (collezione genskills) — genera test suite complete per Jest, Vitest, pytest e altri framework. Attiva su "scrivi test per", "genera test suite", "aumenta coverage" su un modulo con copertura bassa o assente.
