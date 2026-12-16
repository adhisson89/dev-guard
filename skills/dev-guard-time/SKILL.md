---
name: dev-guard-time
description: >-
  Generate an AI-audit-proof English time entry note when finishing an item or
  work block. Prevents automatic time-tracking flags (thin descriptions,
  overstated item hours, batched notes, logging after Done, unrelated work)
  without blindly scanning the codebase.
---

# DevGuard Time — AI-Audit-Proof Time Log Generator

Draft a concise, specific, ready-to-paste **English** time entry that passes automated AI performance audits and prevents permanent flags.

## Hard Rules
- **DO NOT search the codebase** unless the user explicitly asks you to.
- Talk to the user in **Spanish** (or match their language); output the **time entry note in English**.
- **NEVER fabricate** files, screens, tests, or work that the user did not actually perform.
- Ask permission before running even lightweight git commands (`git log -n 5 --oneline`, `git diff --stat`), unless the user already asked you to read git commits.

---

## Step 1 — Gather Minimum Required Context

Check what is already in the current conversation. Ask **only for missing fields** in one compact message:
1. **Ticket `#` y título** (si no está en el chat).
2. **Duración de esta entrada** (minutos u horas) y **horas totales acumuladas** en este item.
3. **Estado del item**: ¿Sigue abierto o ya fue marcado como *Done*?
4. **Resumen breve de qué hiciste** (qué cambiaste, en qué pantalla/archivo/tabla, por qué, y cómo lo probaste) — o dime si quieres que revise solo tus últimos commits (`git log`/`git diff --stat`).
5. *(Obligatorio si el total acumulado en el item > 1.5h)*: **Motivo real de duración acumulada** (crecimiento de alcance, ronda adicional de feedback QA/UAT, bug pre-existente en UAT/Staging, requisitos de cobertura global, benchmarks o espera de terceros).

**STOP** until the user provides the missing facts.

---

## Step 2 — Run the 6-Point Anti-Flag Audit (Internal Check + Warnings)

Before drafting, evaluate every flag risk and **explicitly warn the user in Spanish** if any trigger fires:

1. **Item already Done (`Logged >5 days after Done`)**:
   - If the item is already Done → **WARN**: *"⚠️ Riesgo de flag: no registres tiempo en un item ya marcado como Done; crea un item nuevo para trabajo posterior (los flags ya no se limpian después de Done)."*
2. **Batching (`Many notes entered at once`)**:
   - Remind/warn if the user is entering multiple notes in a short window (<30 min): *"⚠️ Evita subir varias notas seguidas en menos de 30 minutos; registra conforme avanzas cada día."*
3. **Item relevance (`Billable / Integrity`)**:
   - If the work belongs to another ticket or helping a teammate on another module → **WARN**: *"⚠️ Este trabajo no corresponde a este item; regístralo en el item correcto para no afectar Billable/Integrity."*
4. **Overstated cumulative hours (`Hours far above similar items` — similar items average ~1.1h)**:
   - If total item hours exceed **1.5h** → **MANDATORY**: embed an explicit **cumulative duration justification** right in the opening sentence (e.g., *"total time increased due to a second QA feedback round, a pre-existing save/reload bug in UAT/Staging, and global test coverage threshold requirements"*) AND advise splitting any new scope into a separate item BEFORE the item is marked Done!
5. **Thin description vs duration (`Description doesn't support the time`)**:
   - Never output vague notes like *"Fixed feedback"* or *"Updated portal screens"*.
   - Match detail level to duration:
     - **15–45 min**: 1–2 specific sentences.
     - **45–120 min**: 1 summary sentence (with duration reason if item >1.5h) + 2–4 concrete bullets.
     - **>120 min**: Detailed breakdown (root cause + specific changes per screen/file/endpoint + why it took longer + how it was tested).
6. **4-Element Proof Formula** (required in every note):
   - **What**: exact change, fix, refactor, investigation, or PR review scope.
   - **Where**: exact screen/route, file name, component, field names, endpoint, or DB table.
   - **Why**: requirement, root cause, or specific QA/PR feedback item addressed.
   - **How tested**: unit/integration tests, coverage checks, benchmarks, or screens verified.

---

## Step 3 — Output the Ready-to-Paste Time Entry

Present the result in this exact structure:

### 1. Alertas de Auditoría
- ✅ / ⚠️ Estado del item (Abierto vs Done)
- ✅ / ⚠️ Justificación de horas acumuladas en el ítem (si total > 1.5h)
- ✅ / ⚠️ Correspondencia con el ticket (Billable)
- ✅ / ⚠️ Detalle proporcional a los minutos (`<X> min`)
- 💡 Recordatorio: registrar hoy mismo, sin acumular notas en bloque.

### 2. Time Entry Ready to Copy (English)
```text
<Specific English summary naming screen/route, files/components/tables, what changed, why (including cumulative duration reason if item total > 1.5h), and how it was verified. Add concrete bullets if >= 45 min.>
```

### 3. Passing Style Reference (for consistency)
Match the tone of proven passing notes (`#8618`, `#8483`, `#8419`, `#8390`):
- Concise, technical, factual, past tense.
- Names concrete artifacts (`Table_dc7ecfa0283d81a5.tsx`, `reportclaim.js`, `CoverageGroup_654ad83f76ed43c9.tsx`, `routes.js`).
- Explicitly explains extra time when item total >1.5h (*"total time increased due to..."*, *"duration reflects..."*).

Ask: *"¿Te sirve así o quieres ajustar algún archivo/detalle antes de pegarla?"*
