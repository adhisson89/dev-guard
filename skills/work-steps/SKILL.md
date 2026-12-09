---
name: work-steps
description: >-
  Break a development task or ticket into small, committable steps and execute
  strictly ONE step at a time, waiting for explicit user approval before moving
  on. Ask the user for context first instead of scanning the codebase. Use when
  starting a ticket, organizing work into atomic commits, or avoiding scope
  creep and rework.
---

# Work Steps — Gated Step-by-Step Execution & Atomic Commits

Break work into small, verifiable steps so every piece produces a clean commit and avoids rework, scope bloat, and wasted tokens.

## Hard Rules
- **DO NOT search or scan the codebase** unless the user explicitly tells you to search. Ask the user for missing file paths, ticket details, or context first.
- **NEVER execute more than one step per turn.**
- **NEVER advance to the next step** without explicit user approval ("ok", "aprobado", "sigue", "next").
- Talk to the user in **Spanish** (or match their language). Write **git commit messages** in **English**.

---

## Phase 0 — Context Intake (Ask First)

If the user has not already provided all required details, ask **only what is missing** in one short bullet list (max 4 questions):
1. **Ticket `#` y objetivo**: ¿Qué pide exactamente el item?
2. **Archivos / pantallas involucradas**: ¿Qué archivos o módulos vas a tocar? (No busques solo; pregunta si quieren que busques).
3. **Dudas / alcance**: ¿Hay reglas abiertas, tabs/tipos hermanos (p. ej. GL/ELL/AL/APD, imágenes/PDFs) o flujos posteriores (p. ej. FNOL → Claim bind) que deban incluirse?
4. **Tiempo estimado**: Si el trabajo supera ~1.5–2 horas, advierte que conviene dividirlo en items separados o dejar documentada la razón desde el inicio.

**STOP here** until the user answers.

---

## Phase 1 — Propose Step Plan (Wait for Approval)

Once you have the user's answers, present a concise plan of **2 to 6 small steps** (each ~15–60 min, independently testable and committable):

```markdown
### Plan de trabajo — #<ticket>
- [ ] **Paso 1:** <objetivo concreto>
  - Archivos: `<archivos indicados por el usuario>`
  - Verificación: <prueba puntual / caso borde>
  - Commit sugerido: `<type>(<scope>): <concise English summary> (#<ticket>)`
- [ ] **Paso 2:** ...
```

Also flag any **unclear requirement** to clarify before coding (prevents avoidable returns).

**HARD STOP:** Ask:
> "¿Apruebas este plan para iniciar con el **Paso 1**? (o dime qué cambiamos)"

---

## Phase 2 — Execute ONE Step at a Time

When the user approves Step N:
1. Perform **ONLY Step N** (only touching files agreed for Step N).
2. Output a compact step report:
   - **Cambios realizados:** exact files/functions modified.
   - **Qué verificar ahora:** concrete check (including edge cases: empty, invalid, large values, or sibling tabs/types if relevant).
   - **Commit sugerido (English):**
     ```text
     <type>(<scope>): <clear English commit message> (#<ticket>)
     ```
     (Do NOT run `git commit` automatically unless the user asks you to commit.)
   - **Recordatorio de tiempo:** If this step took meaningful effort (≥20–30 min), remind the user:
     *"Si quieres registrar este bloque hoy y evitar acumular notas, ejecuta `/time-entry` ahora."*
3. **HARD STOP:** Ask:
   > "¿Apruebas el **Paso N** para continuar con el **Paso N+1**? (o dime qué ajustar)"

When the final step is approved, suggest running `/pre-qa` before opening/updating the PR or sending to QA, and `/time-entry` to close out the day's time log cleanly.
