# DevGuard Plugin

Plugin multi-agente diseñado para trabajar con **disciplina paso a paso**, **ahorro estricto de tokens** (optimizado también para modelos locales en VS Code Copilot Chat), **entradas de tiempo a prueba de flags de auditoría IA**, **Code Reviews estructurados**, **prevención de returns en QA** y **verificación de gates de CI/build**.

## Comandos (prefijo único `/dev-guard`)

Al escribir `/dev-guard` en Antigravity o VS Code Copilot Chat, todos los comandos aparecen juntos en el autocompletado:

| Comando | Para qué sirve | Métricas que protege |
| :--- | :--- | :--- |
| `/dev-guard` | Referencia rápida de comandos (también acepta `/dev-guard steps`, `time`, `cr`, `qa`, `build`). | Acceso rápido |
| `/dev-guard-steps` | Pide contexto sin quemar tokens, confirma entendimiento antes de codificar, divide la tarea en pasos pequeños con commits `<num_item>: <Description>` y **se detiene tras cada paso esperando tu aprobación**. | **Efficiency**, **Rework**, **Misunderstood request** |
| `/dev-guard-time` | Audita 6 riesgos de flag (incluye justificación acumulada desde >1.5h) y genera una nota de tiempo en inglés lista para copiar/pegar (*What + Where + Why + How tested*). | **Integrity**, **Billable**, **Record adjustment (-42%)** |
| `/dev-guard-cr` | Code Review de PRs propios o de terceros (PR creado/enlazado, `Staging`/migraciones, coverage thresholds, SQL/auth/BOM/nulls) con comentarios en inglés en formato `FileName.ext (Line N / Lines A–B & C–D): ...` agrupados por prioridad (**Bloqueantes / Mejoras / Opcionales**). | **Code Reviews**, **Quality**, **First pass** |
| `/dev-guard-qa` | Checklist funcional pre-QA de 7 compuertas (matriz de combinaciones y totales, tabs/variantes + persistencia, flujo completo hasta PDF/reportes, control negativo, UI responsive, re-prueba del caso exacto fallido y alcance facturable). | **First pass**, **Quality**, **Rework**, **Returns** |
| `/dev-guard-build` | Rastrea los workflows/scripts de CI y hooks del repo, audita estáticamente los archivos cambiados (imports, *case-sensitivity* Windows→Linux, lockfiles, env vars, *untracked*) y corre secuencialmente los gates locales de CI (`lint`, `format:check`, `typecheck`, tests, coverage — excluyendo `npm run build` por defecto) para evitar que el GitHub Action se rompa. | **CI Stability**, **First pass**, **Rework** |

### Regla siempre activa (`rules/AGENTS.md` / `~/.copilot/instructions/dev-guard.instructions.md`)
- **Ahorro de tokens (Pregunta antes de buscar):** el agente nunca escanea ni busca archivos por su cuenta salvo que se lo pidas explícitamente. Primero hace máximo 3 preguntas cortas.
- **Compuerta de aprobación estricta:** trabaja en **un solo paso a la vez** y se detiene hasta recibir tu aprobación explícita (`ok`, `aprobado`, `sigue`).
- **Idioma y formato:** conversación en español; **notas de tiempo, comentarios de CR y commits (`<num_item>: Description`) en inglés**.

---

## Instalación en Windows (PowerShell)

```powershell
# VS Code Copilot Chat global (~\.copilot\skills + ~\.copilot\instructions, optimizado para modelos locales)
.\install.ps1 -Target vscode-global

# Antigravity (~/.gemini/config/plugins/dev-guard)
.\install.ps1 -Target antigravity

# Todos los agentes locales (Antigravity + VS Code Copilot + ~/.agents/skills + Claude Code)
.\install.ps1 -Target all

# Por proyecto (VS Code/Copilot o Cursor)
.\install.ps1 -Target vscode-project -ProjectPath "C:\ruta\a\tu\proyecto"
.\install.ps1 -Target cursor -ProjectPath "C:\ruta\a\tu\proyecto"
```

---

## Instalación en Linux / macOS (Bash)

Clona el repositorio en tu laptop Linux y ejecuta `bash install.sh` (o dale permisos con `chmod +x install.sh`):

```bash
chmod +x install.sh

# VS Code Copilot Chat global (~/.copilot/skills + ~/.copilot/instructions)
./install.sh vscode-global

# Antigravity (~/.gemini/config/plugins/dev-guard)
./install.sh antigravity

# Todos los agentes locales (Antigravity + VS Code Copilot + ~/.agents/skills + Claude Code)
./install.sh all

# Por proyecto (VS Code/Copilot o Cursor)
./install.sh vscode-project /ruta/a/tu/proyecto
./install.sh cursor /ruta/a/tu/proyecto
```

*(También puedes correrlo sin `chmod` usando `bash install.sh all`.)*

---

## Instalación desde GitHub (`npx skills`)

Una vez subido a GitHub:
```bash
npx skills add <tu-usuario>/dev-guard
```
