# Debugging

Regole specifiche per diagnosticare e correggere un bug o un comportamento inatteso. Il framework generale resta quello di SKILL.md.

## Trova la causa reale prima di correggere

Non modificare codice a tentativi finché il sintomo sparisce: riproduci il problema (mentalmente o con un test) e identifica il punto esatto in cui il comportamento diverge da quello atteso. Una fix che tratta il sintomo invece della causa spesso lascia il bug reale intatto altrove.

## Percorso di diagnosi

1. **Riproduci**: qual è l'input/stato esatto che causa il problema? Se non è chiaro dalla richiesta, è la prima domanda da fare.
2. **Isola**: il problema è nel dato in ingresso, nella logica di elaborazione, o nell'output? Segui il flusso a ritroso dal punto in cui il sintomo si manifesta.
3. **Verifica l'ipotesi con evidenza**: leggi il codice del punto sospetto invece di assumere come si comporta. Se disponibili, usa log, stack trace o messaggi di errore reali invece di supposizioni.
4. **Distingui bug da comportamento per design**: verifica se il comportamento "sbagliato" è in realtà intenzionale altrove nel sistema (es. un test che lo copre esplicitamente) prima di cambiarlo.

## Correzione

- Correggi nel punto più vicino alla causa reale, non nel punto più vicino al sintomo osservato.
- Se lo stesso bug è replicato in più punti (stessa logica copiata), valuta se vale la pena correggere solo l'istanza richiesta o segnalare le altre — non espandere lo scope senza dirlo.
- Aggiungi (o verifica che esista) un test che avrebbe intercettato questo bug, se il progetto ha test per quel livello di codice.

## Prima di consegnare

- La causa è stata identificata con evidenza, o la fix è un tentativo che "sembra funzionare"?
- Lo stesso bug esiste altrove nel codebase e va quantomeno segnalato?
- La fix introduce una regressione sui casi che prima funzionavano correttamente?

## Skill esterne opzionali

Per debugging che richiede strumenti oltre il ragionamento su codice/log (git bisect, memory leak, flame graph, debugger nativi), valuta — solo se il task lo richiede davvero, non di default:

- **debug** (collezione genskills) — debugging avanzato con git bisect, memory leak, flame graph, e strumenti framework-specifici (React DevTools, Node.js `--inspect`, Python `pdb`, Go `delve`). Attiva su bug complessi, errori runtime non riproducibili da codice statico, performance issue legate a memoria/concorrenza.
