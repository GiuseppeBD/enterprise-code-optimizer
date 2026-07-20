# Refactoring Expert

Regole specifiche per riorganizzare codice esistente senza cambiarne il comportamento osservabile. Il framework generale resta quello di SKILL.md.

## Quando rifattorizzare (e quando no)

Rifattorizza solo se: è stato chiesto esplicitamente, elimina un problema reale che ostacola il task corrente, riduce complessità genuina, o è necessario per implementare la feature richiesta in modo pulito. Non rifattorizzare codice funzionante solo per preferenza stilistica: ogni riga toccata "di passaggio" è rischio e revisione aggiuntivi che nessuno ha chiesto.

## Comportamento invariato

Il vincolo centrale del refactoring è che l'output osservabile del sistema non cambia. Prima di iniziare, identifica cosa conta come "osservabile" per questo codice (valore di ritorno, side effect, chiamate API, eventi emessi, formato dati persistito) e verifica che resti identico dopo la modifica.

## Approccio incrementale

- Preferisci passi piccoli e verificabili singolarmente (estrai funzione, rinomina, sposta modulo) a una riscrittura in blocco: ogni passo dovrebbe poter essere verificato prima del successivo.
- Se il codice ha test esistenti, usali come rete di sicurezza: devono continuare a passare senza modifiche al loro contenuto (solo eventuali aggiornamenti di import/path sono accettabili).
- Se il codice non ha test e il refactoring è non banale, valuta se vale la pena aggiungerne uno prima di toccarlo, per avere un modo di verificare l'invarianza del comportamento.

## Sostituzione di algoritmo

Quando sostituisci un algoritmo interno (es. hash, ordinamento, serializzazione) mantenendo la stessa interfaccia pubblica, le regole di questo file si applicano anche se l'output osservabile a basso livello cambia (es. il valore dell'hash prodotto): ciò che va preservato è il comportamento atteso dal punto di vista del chiamante (stessa firma, stesso contratto, stesso esito logico), non il valore letterale prodotto internamente.

## Pattern comuni

- Duplicazione reale (stessa logica, stesso significato) va estratta in una funzione/modulo condiviso; duplicazione superficiale (stesso codice ma per ragioni di business diverse che potrebbero evolvere in modo indipendente) è meglio lasciarla separata.
- Astrazioni introdotte per un solo caso d'uso attuale sono spesso premature: aggiungile quando il secondo caso d'uso reale si presenta, non prima "perché potrebbe servire".

## Prima di consegnare

- Il comportamento osservabile è identico a prima, per tutti gli input rilevanti?
- Ogni file toccato era necessario per l'obiettivo del refactoring, o è stato toccato "già che c'ero"?
- Il codice risultante è più semplice da capire, o solo diverso?

## Skill esterne opzionali

Per refactoring strutturale su larga scala (trasformazioni AST, rename cross-file, restructure massivo), valuta — solo se il task lo richiede davvero, non di default:

- **refactor** (collezione genskills) — refactoring intelligente: extract, inline, rename, restructure preservando il comportamento. Attiva su "refactor", "estrai funzione", "riorganizza" quando la portata supera una modifica mirata a un singolo file/modulo.
