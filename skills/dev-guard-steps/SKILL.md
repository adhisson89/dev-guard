---
name: dev-guard-steps
description: >-
  Break a development task or ticket into small, committable steps and execute
  strictly ONE step at a time, waiting for explicit user approval before moving
  on. Clarifies requirements first to prevent misunderstandings and avoids
  scanning the codebase unprompted.
---

# DevGuard Steps — Gated Step-by-Step Execution & Atomic Commits

Break work into small, verifiable steps so every piece produces a clean commit and avoids rework, misunderstood requirements, scope bloat, and wasted tokens.

## Hard Rules
- **DO NOT search or scan the codebase** unless the user explicitly tells you to search. Ask the user for missing file paths, ticket details, or context first.
- **NEVER execute more than one step per turn.**
- **NEVER advance to the next step** without explicit user approval ("ok", "aprobado", "sigue", "next").
- Talk to the user in **Spanish** (or match their language). Write **git commit messages** in **English** using the exact format: `<num_item>: <concise English description>` (no brackets, e.g., `8483: Fix PDF preview error handling`).

---

## Phase 0 — Context Intake & Requirement Confirmation (Ask First)

If the user has not already provided all required details, ask **only what is missing** in one short bullet list (max 4 questions):
1. **Ticket `#` y objetivo**: ¿Qué pide exactamente el item?
2. **Archivos / pantallas involucradas**: ¿Qué archivos o módulos vas a tocar? (No busques solo; pregunta si quieren que busques).
3. **Dudas / alcance**: ¿Hay puntos ambiguos en el spec (ej. qué debe adjuntarse, formato exacto de texto, qué eventos/tabs/reportes PDF incluye o excluye)?
4. **Tiempo estimado**: Si el trabajo supera ~1.5 horas, advierte que conviene dividirlo en items separados o documentar desde ya la razón de complejidad/alcance (evita flags de `OverstatedHours`).

**STOP here** until the user answers.

---

## Phase 1 — Confirm Understanding & Propose Step Plan (Wait for Approval)

Once you have the user's answers:
1. Write a **1–2 sentence "Confirmación de entendimiento"** restating the exact expected behavior (incluir qué sí hace y qué NO debe hacer — listo para confirmar con quien pidió el ticket y evitar `Misunderstood request`).
2. Present a concise plan of **2 to 6 small steps** (each ~15–60 min, independently testable and committable):

```markdown
### Plan de trabajo — #<ticket>
- [ ] **Paso 1:** <objetivo concreto>
  - Archivos: `<archivos indicados por el usuario>`
  - Verificación: <prueba puntual / caso borde>
  - Commit sugerido: `<ticket>: <Concise English description>`
- [ ] **Paso 2:** ...
```

**HARD STOP:** Ask:
> "¿Confirmas el entendimiento y apruebas este plan para iniciar con el **Paso 1**? (o dime qué cambiamos)"

---

## Phase 2 — Execute ONE Step at a Time

When the user approves Step N:
1. Perform **ONLY Step N** (only touching files agreed for Step N).
2. Output a compact step report:
   - **Cambios realizados:** exact files/functions modified.
   - **Qué verificar ahora:** concrete check (including edge cases, negative data check, or sibling tabs/types if relevant).
   - **Commit sugerido (English):**
     ```text
     <ticket>: <Concise English description>
     ```
     (Do NOT run `git commit` automatically unless the user asks you to commit.)
   - **Recordatorio de tiempo:** If this step took meaningful effort (≥20–30 min), remind the user:
     *"Si quieres registrar este bloque hoy y evitar acumular notas, ejecuta `/dev-guard-time` ahora."*
3. **HARD STOP:** Ask:
   > "¿Apruebas el **Paso N** para continuar con el **Paso N+1**? (o dime qué ajustar)"

When the final step is approved, suggest running `/dev-guard-cr` (PR & coverage check) and `/dev-guard-qa` (functional checklist) before submitting, plus `/dev-guard-time` to close out the day's time log cleanly.
