# DevGuard Plugin

Plugin multi-agente diseñado para trabajar con **disciplina paso a paso**, **ahorro estricto de tokens** (ideal también para modelos locales en VS Code Copilot Chat), **entradas de tiempo a prueba de flags de auditoría IA** y **prevención de returns en Code Review / QA**.

## Qué incluye

### Regla siempre activa (`rules/AGENTS.md` / `.github/instructions/dev-guard.instructions.md`)
- **Ahorro de tokens (Pregunta antes de buscar):** el agente nunca escanea ni busca archivos por su cuenta salvo que se lo pidas explícitamente. Primero hace máximo 3 preguntas cortas.
- **Compuerta de aprobación estricta:** trabaja en **un solo paso a la vez** y se detiene hasta recibir tu aprobación explícita (`ok`, `aprobado`, `sigue`).
- **Idioma:** conversación en español; **notas de tiempo y commits en inglés**.
- **Alertas de métricas:** avisa sobre alcance > 2h, requisitos ambiguos, trabajo no relacionado al ticket o notas en ítems ya marcados como *Done*.

### 3 Comandos / Skills

| Comando | Para qué sirve | Métricas que protege |
| :--- | :--- | :--- |
| `/work-steps` | Pide contexto sin quemar tokens, aclara dudas antes de codificar, divide la tarea en pasos pequeños con commits atómicos en inglés y se detiene tras cada paso esperando tu aprobación. | **Efficiency**, **Rework**, **Code Reviews**, **Unclear requirements** |
| `/time-entry` | Genera una nota de tiempo en inglés lista para copiar/pegar en WIP usando la fórmula de 4 elementos (*What + Where + Why + How tested*) y ejecuta una auditoría de 6 riesgos de flag antes de emitirla. | **Integrity**, **Billable**, **Record adjustment (-44%)** |
| `/pre-qa` | Checklist rápido de 6 compuertas antes de abrir PR o enviar a QA (conflictos con `Staging`, tabs/plantillas hermanas como APD, PDFs/edge cases, carry-over FNOL→Claim, UI/regresiones y alcance facturable). | **First pass**, **Quality**, **Rework**, **Returns** |

---

## Instalación en tus agentes

### 1. Antigravity
```powershell
.\install.ps1 -Target antigravity
```
Instala el bundle limpio en `~/.gemini/config/plugins/dev-guard`.

### 2. VS Code Copilot Chat (incluyendo modelos locales)

**Opción A — Global (en todos tus proyectos de VS Code):**
```powershell
.\install.ps1 -Target vscode-global
```
Copia `dev-guard.instructions.md` (con `applyTo: "**"`) y los 3 slash commands (`work-steps.prompt.md`, `time-entry.prompt.md`, `pre-qa.prompt.md`) en `%APPDATA%\Code\User\prompts\`.
En VS Code Copilot Chat podrás escribir directamente `/work-steps`, `/time-entry` y `/pre-qa`.

> **Tip para VS Code:** asegúrate de tener habilitado `chat.promptFiles` y `chat.useAgentsMdFile` en los settings de VS Code para que detecte los archivos `.prompt.md` e `.instructions.md`.

**Opción B — Solo en un proyecto específico:**
```powershell
.\install.ps1 -Target vscode-project -ProjectPath "C:\ruta\a\tu\proyecto"
```

### 3. Instalar en todos tus agentes locales a la vez
```powershell
.\install.ps1 -Target all
```
Instala simultáneamente en:
- Antigravity (`~/.gemini/config/plugins/dev-guard`)
- VS Code Copilot Chat global (`%APPDATA%\Code\User\prompts`)
- Estándar universal (`~/.agents/skills` — Codex, Gemini CLI, OpenCode, VS Code Skills)
- Claude Code (`~/.claude/skills`)

### 4. Cursor (por proyecto)
```powershell
.\install.ps1 -Target cursor -ProjectPath "C:\ruta\a\tu\proyecto"
```

### 5. Distribución por Git / `npx skills`
Si subes esta carpeta a un repositorio de GitHub, cualquiera podrá instalar las skills con:
```bash
npx skills add <tu-usuario>/dev-guard
```
