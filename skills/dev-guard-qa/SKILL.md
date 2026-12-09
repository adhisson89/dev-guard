---
name: dev-guard-qa
description: >-
  Run a fast, low-token pre-Code-Review and pre-QA verification checklist
  targeting the most common avoidable return causes (missed edge cases, missing
  sibling tabs/file types, downstream carry-over bugs, merge conflicts with
  Staging, regressions, and undocumented scope changes).
---

# DevGuard QA — Return-Prevention Gate Before Code Review / QA

Prevent avoidable Code Review and QA returns before submitting an item.

## Hard Rules
- **DO NOT scan the entire codebase** unless the user explicitly asks you to.
- Talk to the user in **Spanish** (or match their language).
- Ask before running git commands (`git status`, `git diff --stat`, checking divergence/conflicts with `Staging`) or test commands.
- **STOP and ask for approval** before making any code edits.

---

## Step 1 — Quick Context Check

Ask in one short message (skip anything already known):
1. ¿Qué ticket `#` y cambio vas a enviar a Code Review / QA?
2. ¿Quieres que revise tu rama contra `Staging` (`git status` y conflictos potenciales) o hacemos el checklist de forma interactiva?

---

## Step 2 — Run the 6-Gate Return-Prevention Checklist

Walk through all 6 gates concisely and mark each as **✅ OK**, **⚠️ Revisar**, or **N/A**:

1. **Rama limpia y sin conflictos (Branch Hygiene)**
   - Rama actualizada con el último `Staging` (sin merge conflicts pendientes).
   - Sin entradas duplicadas en migraciones ni código temporal/debug.
   - Sin feedback menor obvio de PR (formato, nombres, imports sin usar).
2. **Cobertura completa de pantallas / tabs / plantillas hermanas**
   - ¿El cambio aplica a todos los tabs, tipos de póliza/reclamo o plantillas equivalentes (p. ej. GL, ELL, AL **y APD**; todas las cartas/reportes PDF)?
3. **Tipos de archivo y casos borde (Edge Cases)**
   - ¿Probaste valores **vacíos/nulos**, **inválidos/erróneos**, y **muy grandes/largos**?
   - Si maneja archivos o previews: ¿probaste **todos** los formatos soportados (imágenes, **PDFs**, texto plano, etc.)?
4. **Flujos posteriores y carry-over (Downstream)**
   - ¿Los datos sobreviven los pasos siguientes (p. ej. FNOL → Claim al hacer *bind*, envío de correos con adjunto real y sin HTML crudo)?
5. **UI, regresiones y pruebas**
   - ¿Revisaste detalles visuales con datos reales y nombres largos (altura de modales, truncado de texto)?
   - ¿Verificaste pantallas adyacentes para descartar regresiones y corriste las pruebas completas?
6. **Cambios de alcance / ambiente (Setup & Billable)**
   - ¿Hay configuración, datos o variables de entorno que QA necesite? (Si sí, dejarlo anotado en el item).
   - ¿El cliente o revisor pidió una regla nueva fuera del spec original? (Si sí, documentarla como cambio de alcance facturable).

---

## Step 3 — Verdict & Next Step

Output a compact verdict:
- **Estado:** `LISTO PARA CR/QA` o `PENDIENTE DE AJUSTES`
- **Acciones pendientes** (si hay alguna marcada con ⚠️).
- **Sugerencia:** Si encontraste ajustes por hacer, ofrece dividirlos con `/dev-guard-steps` (sin editar nada hasta que apruebes). Si todo está listo, recuerda registrar tu nota del día con `/dev-guard-time`.
