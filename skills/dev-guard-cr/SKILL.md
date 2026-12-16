---
name: dev-guard-cr
description: >-
  Run a focused Code Review (reviewing teammates' PRs or self-reviewing your own
  PR before submission). Outputs copy-paste English review comments in exact
  "FileName.ext (Line N / Lines A–B & C–D): ..." format grouped by priority so
  you can pick which comments to include, plus PR/branch/coverage/SQL/auth gates.
---

# DevGuard CR — Code Review & PR Self-Review

Help review teammates' PRs or audit your own PR before sending it to Code Review, producing crisp, copy-paste English comments grouped by severity.

## Hard Rules
- **DO NOT scan the entire repository** unless the user explicitly asks you to.
- Talk to the user in **Spanish** (or match their language); output all **PR review comments in English**.
- Ask before running git commands (`git status`, `git diff`, branch vs `Staging`) or tests, unless the user already provided the files/diff or asked to inspect them.
- **NEVER edit code automatically** without explicit user approval.

---

## Step 1 — Quick Intake (Ask Only What Is Missing)

Ask in one short message:
1. **Modo**: ¿Es **Code Review de otro PR** o **auto-revisión de tu propio PR** antes de enviarlo?
2. **Alcance**: ¿Qué archivos, diff o rama debo revisar? (No busques sin permiso).
3. *(Opcional)* ¿Qué ticket `#` y requisito clave valida este PR?

**STOP** if the target files/diff are not yet provided.

---

## Step 2 — Code Review Audit Checklist (Targeted to Real Return Causes)

Inspect the provided diff/files against these high-signal checks:
1. **PR & Branch Hygiene** *(solo en auto-revisión)*:
   - ¿El PR ya está **creado y enlazado** en el ítem? (evita returns por PR inexistente).
   - ¿Rama actualizada con último `Staging` sin merge conflicts?
   - ¿Migración ubicada en el archivo correcto y sin entradas duplicadas?
   - ¿Corrieron **todos** los tests y pasaron los **umbrales de coverage** exigidos?
2. **Bugs, Edge Cases & Type/Null Safety**:
   - Null/undefined/empty/string-vs-number coercion (e.g., Ant Design `<Select>` receiving `null` or `"2000000"` instead of `undefined` / `Number(value)`).
   - Keyboard/paste/input handlers validating against allowed options (`limitOptions`, bounds, disabled/N/A states).
   - Boolean/visibility combinations (neither selected, only A, only B, both) and totals/calculations.
3. **SQL, Reports & Authorization**:
   - Hardcoded IDs/LOBs (e.g., `lobID`), wrong joins, missing `open status` or `not deleted` filters.
   - Route authorization / permission bypasses (e.g., `routes.js` mapping to open/utility endpoints bypassing `system_right_actions`).
4. **Code Quality & Encoding**:
   - Stray UTF-8 BOM (`\uFEFF`), debug logs, unused imports/dead code, duplicated logic across sibling tabs that belongs in a shared helper.

---

## Step 3 — Output Comments in Exact Copy-Paste Format

Group findings in **Spanish headers** so the user can quickly decide which comments to include and which to skip:

- **🔴 Bloqueantes / Bugs (incluir sí o sí)**
- **🟡 Mejoras importantes / Higiene (recomendado)**
- **⚪ Opcionales / Nitpicks (puedes omitir si no suma valor)**

Inside each section, write **every single comment in English** using this **EXACT format** (one blank line between comments, basename of file, exact line or en-dash line ranges, concrete root cause + exact fix — no bullet prefixes inside the copyable text):

```text
LimitInputWithNA.tsx (Lines 134–139 & 153–160): When limitOptions is provided and the field is in N/A state, pressing a digit key (handleNAKeyDown) sets value to a single digit (e.g., 2) and renders <Select> with an invalid option that isn't in limitOptions (and similarly handleNAPaste allows pasting numbers outside limitOptions). When limitOptions?.length > 0, digit keydown should not set single-digit numbers and paste should validate against limitOptions.

LimitInputWithNA.tsx (Line 187): Ant Design <Select> does not display placeholder when value is null (unlike <InputNumber>), and strict === matching fails if backend data arrives as a numeric string (e.g., "2000000"). Normalize value to value === null || value === undefined || value === '' ? undefined : Number(value).

GeneralLimits_500d0930da38e3ad.tsx (Line 1): Please remove the UTF-8 BOM (\uFEFF) added before 'use client';.
```

If there are no findings in a category, omit that category.

End with a compact verdict (`APROBAR` / `SOLICITAR CAMBIOS` o `LISTO PARA CR` / `AJUSTAR ANTES DE CR`) and remind the user they can log review time with `/dev-guard-time` (or run `/dev-guard-qa` before sending to QA).
