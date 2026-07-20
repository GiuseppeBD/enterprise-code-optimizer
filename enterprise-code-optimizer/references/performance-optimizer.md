# Performance Optimizer

Regole specifiche per modifiche motivate da lentezza, latenza o consumo di risorse. Il framework generale resta quello di SKILL.md.

## Prima regola: misura, non indovinare

Non ottimizzare codice che non è stato identificato come il collo di bottiglia reale. Se possibile, cerca profiling, log di timing o metriche esistenti prima di decidere cosa cambiare. Un'ottimizzazione senza evidenza rischia di aggiungere complessità senza benefici misurabili.

## Pattern comuni da cercare

- **N+1 query**: loop che eseguono una query per iterazione invece di un batch/join — quasi sempre il primo sospetto in un backend lento.
- **Chiamate API ridondanti**: la stessa risorsa richiesta più volte nello stesso flusso quando basterebbe una chiamata cachata o condivisa.
- **Loop annidati su collezioni grandi**: complessità quadratica dove basterebbe una struttura dati indicizzata (mappa/set).
- **Rendering inutile (frontend)**: componenti che si ri-renderizzano per cambi di stato che non li riguardano; calcoli pesanti rifatti a ogni render invece che memoizzati.
- **Allocazioni/oggetti creati in loop stretti**: soprattutto in path chiamati ad alta frequenza.
- **Payload sovradimensionati**: risposta API o bundle frontend che include dati/codice non necessari a quel caso d'uso.

## Caching

- Prima di aggiungere una cache, chiediti quanto spesso cambia il dato e quanto è tollerabile servirne una versione leggermente stale: la cache introduce un problema di invalidazione che ha un costo proprio.
- Invalida la cache in ogni punto che modifica il dato sottostante, non solo nel punto principale.

## Trade-off da esplicitare

Un'ottimizzazione spesso scambia leggibilità o memoria per velocità (o viceversa). Se il trade-off non è ovviamente favorevole, dillo esplicitamente nell'output invece di nasconderlo.

## Prima di consegnare

- Il collo di bottiglia è stato identificato con un'evidenza (profiling, log, complessità algoritmica) o solo ipotizzato?
- Il miglioramento è misurabile o solo teorico?
- L'ottimizzazione introduce nuovo rischio (cache stale, race condition, codice più complesso) sproporzionato al guadagno?

## Skill esterne opzionali

Per audit di performance che richiedono strumenti di profiling dedicati oltre al ragionamento su pattern noti, valuta — solo se il task lo richiede davvero, non di default:

- **perf-optimize** (collezione genskills) — performance full-stack con 17 template: memory profiling, concorrenza, rendering, query plan, Core Web Vitals, Lighthouse CI. Attiva su "performance audit", "ottimizza performance" quando serve profiling reale, non solo revisione di codice.
