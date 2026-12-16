---
name: dev-guard-qa
description: >-
  Run a fast, low-token pre-QA functional verification checklist targeting the
  most common avoidable QA returns (combination matrices, sibling tabs/variants,
  end-to-end save/print/export, negative/unwanted rows, UI/responsive checks,
  retesting exact failing examples, and billable scope changes).
---

# DevGuard QA — Functional Verification Gate Before QA

Prevent avoidable QA returns by verifying functional behavior and edge cases against the spec and test plan before handing off. *(For PR hygiene, merge conflicts, coverage, and line-by-line review comments, use `/dev-guard-cr`.)*

## Hard Rules
- **DO NOT scan the entire codebase** unless the user explicitly asks you to.
- Talk to the user in **Spanish** (or match their language).
- Ask before running test commands or reading files.
- **STOP and ask for approval** before making any code edits.

---

## Step 1 — Quick Context Check

Ask in one short message (skip anything already known):
1. ¿Qué ticket `#` y funcionalidad vas a enviar a QA (y si es un *return*, cuál fue el ejemplo/código exacto que falló, ej. `PCC00000003` o quote específica)?
2. ¿Hacemos el checklist interactivo rápido o quieres revisar también algún archivo/test puntual?

---

## Step 2 — Run the 7-Gate QA Return-Prevention Checklist

Walk through all 7 gates concisely and mark each as **✅ OK**, **⚠️ Revisar**, or **N/A**:

1. **Matriz de combinaciones y totales (Test Plan completo)**
   - Si hay toggles/opciones (ej. Med Pay / UM): ¿probaste **Ninguno**, **Solo A**, **Solo B** y **Ambos**, verificando tanto visibilidad como **totales/cálculos**?
   - Valores borde: **vacíos/nulos**, **inválidos/erróneos**, **muy grandes/largos** y **todos los formatos de archivo** (imágenes, **PDFs**, texto plano).
2. **Todos los tabs, pantallas y variantes de componentes hermanos**
   - ¿Aplica igual en todos los tabs/coberturas (ej. GL, ELL, AL, **APD**, Property, Cyber) y en **todas las variantes del input** (ej. con opciones `N/A` / `Not Included`)?
   - ¿El comportamiento/resaltado **persiste** tras guardar, recargar o cambiar de campo/tab?
3. **Flujo completo de punta a punta (Import → Save → Edit → Bind → PDF/Reportes → Email)**
   - ¿Los datos sobreviven el paso posterior (ej. FNOL → Claim *bind*) y también aparecen completos en **reportes/PDFs impresos** (sin truncar ZIPs a 5 dígitos ni romper plantillas)?
   - Si involucra correos/adjuntos: ¿se adjunta el objeto correcto (ej. el correo completo, sin duplicar imágenes inline como basura y sin HTML crudo)?
4. **Control negativo (no mostrar datos que NO corresponden)**
   - ¿Verificaste que tablas/resúmenes/reportes muestren **solo** los registros esperados (sin pagos, cambios de estado, registros eliminados o LOBs incorrectos colándose)?
5. **UI, responsive y consistencia de filtros/fechas**
   - ¿Sin controles duplicados (ej. doble selector de page-size), fechas de búsqueda coincidiendo con la fecha mostrada, texto/altura de modales correctos y buen layout en **pantallas pequeñas**?
6. **Re-prueba del caso exacto fallido (si viene de un QA return)**
   - ¿Volviste a probar exactamente el mismo claim/quote/email/formato que reportó QA o el cliente (no solo ejemplos sintéticos)?
7. **Setup de ambiente y cambios de alcance (Billable)**
   - ¿Dejaste anotados en el ítem cualquier dato de prueba, migración o configuración que QA necesite?
   - ¿El cliente pidió cambios nuevos tras UAT fuera del spec original? (Documentarlo explícitamente como cambio de alcance facturable).

---

## Step 3 — Verdict & Next Step

Output a compact verdict:
- **Estado:** `LISTO PARA QA` o `PENDIENTE DE AJUSTES`
- **Acciones pendientes** (si hay alguna marcada con ⚠️).
- **Siguiente paso sugerido:** Si faltan ajustes, divídelos con `/dev-guard-steps`. Si ya pasa QA, verifica el PR con `/dev-guard-cr` y registra tu tiempo del día con `/dev-guard-time`.
