---
name: dev-guard-time
description: >-
  Generate an AI-audit-proof English time entry note when finishing an item or
  work block. Prevents automatic time-tracking flags (thin descriptions,
  overstated hours, batched notes, logging after Done, unrelated work) without
  blindly scanning the codebase.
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
5. *(Solo si el total en el item > 1.5–2h)*: **Motivo de duración extra** (cambio de alcance, bug oculto, ronda de feedback, espera de terceros).

**STOP** until the user provides the missing facts.

---

## Step 2 — Run the 6-Point Anti-Flag Audit (Internal Check + Warnings)

Before drafting, evaluate every flag risk and **explicitly warn the user in Spanish** if any trigger fires:

1. **Item already Done (`Logged >5 days after Done`)**:
   - If the item is already Done → **WARN**: *"⚠️ Riesgo de flag: no registres tiempo en un item ya marcado como Done; crea un item nuevo para trabajo posterior."*
2. **Batching (`Many notes entered at once`)**:
   - Remind/warn if the user is entering multiple notes in a short window (<30 min): *"⚠️ Evita subir varias notas seguidas en menos de 30 minutos; registra conforme avanzas cada día."*
3. **Item relevance (`Billable / Integrity`)**:
   - If the work belongs to another ticket or helping a teammate on another module (e.g., debugging someone else's rating engine issue) → **WARN**: *"⚠️ Este trabajo no corresponde a este item; regístralo en el item correcto para no afectar Billable/Integrity."*
4. **Overstated hours (`Hours far above similar items`)**:
   - If total hours on the item exceed ~1.5–2h → **REQUIRE** an explicit justification sentence in the note (e.g., scope grew, hidden root cause, multi-screen feedback round, waiting on dependency) AND suggest splitting remaining work into a separate item.
5. **Thin description vs duration (`Description doesn't support the time`)**:
   - Never output vague notes like *"Fixed Miranda's feedback"* or *"Updated portal screens"*.
   - Match detail level to duration:
     - **15–45 min**: 1–2 specific sentences.
     - **45–120 min**: 1 summary sentence + 2–4 specific bullets.
     - **>120 min**: Detailed breakdown (root cause + specific changes per screen/file/endpoint + why it took longer + how it was tested).
6. **4-Element Proof Formula** (required in every note):
   - **What**: exact change, fix, refactor, or investigation.
   - **Where**: exact screen/route, file name, component, field numbers/names, endpoint, or DB table.
   - **Why**: requirement, root cause, or specific feedback item addressed.
   - **How tested**: unit/integration tests, edge cases, or screens verified.

---

## Step 3 — Output the Ready-to-Paste Time Entry

Present the result in this exact structure:

### 1. Alertas de Auditoría (solo si aplica; si todo está limpio, mostrar ✅)
- ✅ / ⚠️ Estado del item (Abierto vs Done)
- ✅ / ⚠️ Justificación de horas totales (si > 1.5–2h)
- ✅ / ⚠️ Correspondencia con el ticket (Billable)
- ✅ / ⚠️ Detalle proporcional a los minutos (`<X> min`)
- 💡 Recordatorio: registrar hoy mismo, sin acumular notas en bloque.

### 2. Time Entry Ready to Copy (English)
```text
<Specific English summary naming screen/route, files/components/tables, what changed, why, and how it was verified. Add bullets if >= 45 min. Include explicit scope/complexity reason if total item hours > 1.5–2h.>
```

### 3. Passing Style Reference (for consistency)
Match the tone of proven passing notes:
- Concise, technical, factual, past tense.
- Names concrete artifacts (e.g., `/report-a-claim`, `reportclaim.js`, `WORKFLOW.ejs`, `wf_activehistory`, specific field numbers/tabs/endpoints).
- Mentions verification (e.g., *"Verified inline preview for PDF, image, and plain text files and ran integration tests."*).

Ask: *"¿Te sirve así o quieres ajustar algún archivo/detalle antes de pegarla?"*
