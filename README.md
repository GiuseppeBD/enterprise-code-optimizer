# enterprise-code-optimizer

Skill per Claude Code: metodologia per modificare codice in repository enterprise di qualsiasi tipo (frontend, backend, mobile, desktop, API, microservizi, monoliti, librerie, sistemi legacy, infrastruttura, database), in qualsiasi linguaggio o framework. Orchestra automaticamente 11 domini specialistici (database, sicurezza, performance, frontend, backend, API design, debugging, refactoring, testing, documentazione, code review), caricando solo quelli davvero rilevanti per ogni task.

## Installazione su un nuovo device

Clona il repo, poi esegui lo script di collegamento per il tuo sistema:

**Mac / Linux:**
```bash
git clone https://github.com/GiuseppeBD/enterprise-code-optimizer.git
bash enterprise-code-optimizer/install.sh
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/GiuseppeBD/enterprise-code-optimizer.git
powershell -ExecutionPolicy Bypass -File enterprise-code-optimizer\install.ps1
```

Lo script collega la cartella della skill a `~/.claude/skills/enterprise-code-optimizer` con un link simbolico (Mac/Linux) o una junction (Windows) — non copia i file, quindi un `git pull` successivo aggiorna automaticamente la skill installata senza bisogno di rieseguire nulla. Se in quel percorso esiste già qualcosa che non è un link creato da questo script, lo script salta con un avviso invece di sovrascriverlo.

## Farlo dire a Claude

Su un nuovo device, con Claude Code aperto in una cartella qualsiasi, basta scrivere:

> Clona `https://github.com/GiuseppeBD/enterprise-code-optimizer.git` ed esegui `install.sh` (o `install.ps1` su Windows) per installare la skill in `~/.claude/skills/`.

Claude farà clone + link automaticamente.

## Struttura

```
enterprise-code-optimizer/
├── SKILL.md                                   # workflow + orchestrazione (CLASSIFY)
├── references/                                # 11 domini, letti on-demand
│   ├── database-architect.md
│   ├── security-audit.md
│   ├── performance-optimizer.md
│   ├── frontend-engineering.md
│   ├── backend-engineering.md
│   ├── api-design.md
│   ├── debugging.md
│   ├── refactoring-expert.md
│   ├── testing-strategy.md
│   ├── documentation.md
│   └── code-review.md
└── enterprise-code-optimizer.original-backup.md  # versione precedente, archiviata
```

## Aggiornare la skill

Modifica i file, poi:
```bash
git add -A
git commit -m "descrizione della modifica"
git push
```
Sugli altri device basta `git pull` — grazie al link, la modifica è live immediatamente.
