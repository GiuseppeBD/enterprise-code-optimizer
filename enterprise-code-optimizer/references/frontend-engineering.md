# Frontend Engineering

Regole specifiche per modifiche a UI, componenti, stato applicativo e styling. Il framework generale resta quello di SKILL.md.

## Stato

- Prima di aggiungere nuovo stato locale, verifica se il dato esiste già altrove (props, store globale, contesto, query cache) — duplicare lo stato è la causa più comune di UI incoerente.
- Colloca lo stato al livello più basso della gerarchia di componenti che lo condivide realmente ("lift state up" solo quanto serve, non di più).
- Distingui stato derivato (calcolabile da altro stato) da stato indipendente: il primo non va salvato, va calcolato al bisogno.

## Componenti

- Prima di crearne uno nuovo, verifica se un componente esistente può essere riusato con props diverse invece di duplicarlo.
- Mantieni la separazione già presente nel progetto tra componenti di presentazione e componenti connessi a stato/logica, se quel pattern esiste.
- Le props nuove aggiunte a un componente condiviso devono avere un default sicuro per non rompere gli usi esistenti.

## Rendering e performance

- Calcoli pesanti dentro il corpo del componente vanno memoizzati se il componente si ri-renderizza spesso.
- Le liste renderizzate hanno bisogno di una key stabile (non l'indice dell'array, se l'ordine può cambiare).
- Verifica che un effetto (useEffect o equivalente) abbia le dipendenze corrette: mancanti causano bug su dati stale, in eccesso causano loop o esecuzioni inutili.

## Accessibilità e styling

- Elementi interattivi (bottoni, link, input) devono restare navigabili da tastiera e avere un ruolo/etichetta accessibile — non rimuoverli o sostituirli con `div` cliccabili senza compensare.
- Rispetta i token di design (colori, spacing, tipografia) già definiti nel progetto invece di introdurre valori hardcoded nuovi.
- Il contrasto colore per testo e stati interattivi deve restare leggibile (indicativamente WCAG AA) quando modifichi palette o stati hover/focus/disabled.

## Prima di consegnare

- Il nuovo stato/componente duplica qualcosa che già esiste?
- La modifica resta accessibile da tastiera e screen reader?
- Il comportamento su viewport piccoli (mobile) è stato considerato, se il progetto è responsive?

## Skill esterne opzionali

Queste regole coprono modifiche tecniche (stato, componenti, rendering, a11y). Per compiti che vanno oltre, valuta — solo se il task lo richiede davvero, non di default:

- **frontend-design** (Anthropic) — design estetico di alto livello: landing page, layout, componenti visivi curati, evitando pattern generici (font Inter, gradienti viola). Attiva su "design", "landing page", "ridisegna", "estetica", "interfaccia". Non copre state/forms/API. Install: `npx skills add anthropics/skills@frontend-design`
- **UI-UX-Pro-Max** — UX strategy e design system per prodotti reali: user flow, comportamento utente, componenti per stack specifici (React, Next.js, Vue, Svelte, SwiftUI, ecc). Attiva su "UX", "user flow", "design system", "product design". Install: `npx skills add nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max`
- **web-design-guidelines** (Vercel) — solo per **audit/review** di UI già esistente (100+ principi: spacing, tipografia, responsive, a11y). Non per creare da zero. Attiva su "review my UI", "check accessibility", "audit design". Install: `npx skills add dreric-labs/agent-skills@web-design-guidelines`
