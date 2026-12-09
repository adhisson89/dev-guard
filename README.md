# DevGuard Plugin

Plugin multi-agente diseñado para trabajar con **disciplina paso a paso**, **ahorro estricto de tokens** (optimizado también para modelos locales en VS Code Copilot Chat), **entradas de tiempo a prueba de flags de auditoría IA** y **prevención de returns en Code Review / QA**.

## Comandos (prefijo único `/dev-guard`)

Al escribir `/dev-guard` en Antigravity o VS Code Copilot Chat, todos los comandos aparecen juntos en el autocompletado:

| Comando | Para qué sirve | Métricas que protege |
| :--- | :--- | :--- |
| `/dev-guard` | Referencia rápida de comandos (también acepta `/dev-guard steps`, `/dev-guard time`, `/dev-guard qa`). | Acceso rápido |
| `/dev-guard-steps` | Pide contexto sin quemar tokens, aclara dudas antes de codificar, divide la tarea en pasos pequeños con commits atómicos en inglés y **se detiene tras cada paso esperando tu aprobación**. | **Efficiency**, **Rework**, **Code Reviews**, **Unclear requirements** |
| `/dev-guard-time` | Audita 6 riesgos de flag y genera una nota de tiempo en inglés lista para copiar/pegar (*What + Where + Why + How tested*). | **Integrity**, **Billable**, **Record adjustment (-44%)** |
| `/dev-guard-qa` | Checklist rápido de 6 compuertas antes de abrir PR o enviar a QA (conflictos con `Staging`, tabs/plantillas hermanas como APD, PDFs/edge cases, carry-over FNOL→Claim, UI/regresiones y alcance facturable). | **First pass**, **Quality**, **Rework**, **Returns** |

### Regla siempre activa (`rules/AGENTS.md` / `~/.copilot/instructions/dev-guard.instructions.md`)
- **Ahorro de tokens (Pregunta antes de buscar):** el agente nunca escanea ni busca archivos por su cuenta salvo que se lo pidas explícitamente. Primero hace máximo 3 preguntas cortas.
- **Compuerta de aprobación estricta:** trabaja en **un solo paso a la vez** y se detiene hasta recibir tu aprobación explícita (`ok`, `aprobado`, `sigue`).
- **Idioma:** conversación en español; **notas de tiempo y commits en inglés**.

---

## Instalación en tus agentes

### 1. VS Code Copilot Chat (runtime nuevo + modelos locales)

**Opción A — Global (en todos tus proyectos de VS Code):**
```powershell
.\install.ps1 -Target vscode-global
```
- Instala las skills en `~\.copilot\skills\dev-guard*` con `disable-model-invocation: true` (tu modelo local **no** las carga automáticamente ni gasta tokens; solo se activan cuando escribes `/dev-guard...`).
- Instala las instrucciones en `~\.copilot\instructions\dev-guard.instructions.md`.
- Limpia archivos antiguos de `%APPDATA%\Code\User\prompts\` para eliminar el aviso de migración.

**Opción B — Solo en un proyecto específico:**
```powershell
.\install.ps1 -Target vscode-project -ProjectPath "C:\ruta\a\tu\proyecto"
```

### 2. Antigravity
```powershell
.\install.ps1 -Target antigravity
```

### 3. Instalar en todos tus agentes locales a la vez
```powershell
.\install.ps1 -Target all
```
Instala simultáneamente en Antigravity, VS Code Copilot global (`~\.copilot\`), `~/.agents/skills` (Codex / Gemini CLI / OpenCode) y Claude Code (`~/.claude/skills`).

### 4. Cursor (por proyecto)
```powershell
.\install.ps1 -Target cursor -ProjectPath "C:\ruta\a\tu\proyecto"
```
