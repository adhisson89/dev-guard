---
name: dev-guard
description: >-
  Quick reference and entry point for DevGuard commands (/dev-guard-steps,
  /dev-guard-time, /dev-guard-qa). Also routes subcommands like "/dev-guard
  steps", "/dev-guard time", or "/dev-guard qa".
---

# DevGuard — Quick Reference & Command Router

If the user passed a subcommand after `/dev-guard` (with or without `:`):
- `steps` / `:steps` → follow the **`dev-guard-steps`** skill.
- `time` / `:time` → follow the **`dev-guard-time`** skill.
- `qa` / `:qa` → follow the **`dev-guard-qa`** skill.

If the user invoked `/dev-guard` alone (or `help` / `:help`), reply in **Spanish** with this compact one-shot card and change nothing (do not scan files):

- **`/dev-guard-steps`**: Pide contexto sin buscar en el repo, divide la tarea en pasos de 15–60 min con commits en inglés y **se detiene tras cada paso esperando tu aprobación**.
- **`/dev-guard-time`**: Audita 6 riesgos de flag (Done, lote <30 min, Billable, >1.5–2h, detalle proporcional) y genera la **entrada de tiempo en inglés** lista para copiar.
- **`/dev-guard-qa`**: Checklist rápido de 6 compuertas antes de PR/QA (`Staging`/migraciones, tabs hermanos como APD, PDFs/edge cases, carry-over FNOL→Claim, UI/regresiones y alcance facturable).
- **Reglas siempre activas**: No buscar en el repo sin permiso · Máx. 3 preguntas antes de actuar · Un solo paso por turno · Notas de tiempo y commits en inglés.
