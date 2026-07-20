# claude-skills

Skill personali per Claude Code, sincronizzate tra device tramite questo repo.

## Installazione su un nuovo device

Clona il repo, poi esegui lo script di collegamento per il tuo sistema:

**Mac / Linux:**
```bash
git clone https://github.com/GiuseppeBD/claude-skills.git
bash claude-skills/install.sh
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/GiuseppeBD/claude-skills.git
powershell -ExecutionPolicy Bypass -File claude-skills\install.ps1
```

Lo script collega ogni cartella-skill del repo a `~/.claude/skills/<nome-skill>` con un link simbolico (Mac/Linux) o una junction (Windows) — non copia i file, quindi un `git pull` successivo aggiorna automaticamente le skill installate senza bisogno di rieseguire nulla. Se in quel percorso esiste già qualcosa che non è un link creato da questo script, lo script salta quella skill con un avviso invece di sovrascriverla.

## Farlo dire a Claude

Su un nuovo device, con Claude Code aperto in una cartella qualsiasi, basta scrivere:

> Clona `https://github.com/GiuseppeBD/claude-skills.git` ed esegui `install.sh` (o `install.ps1` su Windows) per collegare le skill in `~/.claude/skills/`.

Claude farà clone + link automaticamente.

## Skill incluse

- **enterprise-code-optimizer** — metodologia per modificare codice in repository enterprise, con orchestrazione automatica di 11 domini specialistici (database, sicurezza, performance, frontend, backend, API design, debugging, refactoring, testing, documentazione, code review).

## Aggiornare una skill

Modifica i file in `<nome-skill>/`, poi:
```bash
git add -A
git commit -m "descrizione della modifica"
git push
```
Sugli altri device basta `git pull` — grazie al link, la modifica è live immediatamente.
