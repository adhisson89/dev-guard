---
name: dev-guard
description: >-
  Quick reference and entry point for DevGuard commands (/dev-guard-steps,
  /dev-guard-time, /dev-guard-cr, /dev-guard-qa, /dev-guard-build). Also routes
  subcommands like "/dev-guard steps", "/dev-guard time", "/dev-guard cr",
  "/dev-guard qa", or "/dev-guard build".
---

# DevGuard — Quick Reference & Command Router

If the user passed a subcommand after `/dev-guard` (with or without `:`):
- `steps` / `:steps` → follow the **`dev-guard-steps`** skill.
- `time` / `:time` → follow the **`dev-guard-time`** skill.
- `cr` / `:cr` → follow the **`dev-guard-cr`** skill.
- `qa` / `:qa` → follow the **`dev-guard-qa`** skill.
- `build` / `:build` → follow the **`dev-guard-build`** skill.

If the user invoked `/dev-guard` alone (or `help` / `:help`), reply in **Spanish** with this compact one-shot card and change nothing (do not scan files):

- **`/dev-guard-steps`**: Pide contexto sin buscar en el repo, confirma entendimiento antes de codificar, divide la tarea en pasos de 15–60 min con commits `<num_item>: <English description>` y **se detiene tras cada paso esperando tu aprobación**.
- **`/dev-guard-time`**: Audita 6 riesgos de flag (Done, lote <30 min, Billable, horas acumuladas >1.5h, detalle proporcional) y genera la **entrada de tiempo en inglés** lista para copiar.
- **`/dev-guard-cr`**: Code Review de PRs propios o de terceros (PR enlazado, `Staging`/migraciones, coverage thresholds, SQL/auth/edge cases) con comentarios listos para pegar en formato `FileName.ext (Line N): ...` agrupados por prioridad.
- **`/dev-guard-qa`**: Checklist funcional pre-QA (matriz de combinaciones, flujo completo hasta PDF/reportes, datos no deseados, variantes/persistencia, UI responsive y re-prueba sobre el caso exacto fallido).
- **`/dev-guard-build`**: Rastrea los workflows/scripts de CI y hooks del repo, audita estáticamente los archivos cambiados (imports, *case-sensitivity*, lockfiles, env vars, *untracked*) y corre en secuencia los gates de CI (`lint`, `format:check`, `typecheck`, tests, coverage — excluyendo `npm run build` por defecto) para evitar que el Action de GitHub se rompa.
- **Reglas siempre activas**: No buscar en el repo sin permiso · Máx. 3 preguntas antes de actuar · Un solo paso por turno · Notas de tiempo, comentarios de CR y commits (`<num_item>: Description`) en inglés.
