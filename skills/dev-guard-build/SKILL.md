---
name: dev-guard-build
description: >-
  Mirror and verify CI / GitHub Actions gates before pushing or opening a PR so
  the build does not break. Traces CI workflows and referenced build scripts,
  inspects stack manifests and hooks, audits changed branch files statically
  (imports, case-sensitivity, lockfiles, env vars, untracked files), and runs
  localizable CI gates sequentially (lint, format:check, typecheck, tests,
  coverage) — excluding heavy production builds (e.g. npm run build / next
  build) unless explicitly requested.
---

# DevGuard Build — CI / GitHub Actions Build Mirror Gate

Discover **everything** the CI / GitHub Actions build checks for this repository, mirror those gates locally, and verify nothing will break the build when pushed or merged.

## Hard Rules
- **DO NOT scan source code folders** — inspect only CI workflows, referenced build scripts, root/1-level subproject manifests (excluding `node_modules`, `.git`, `.next`, `dist`, `bin`, `obj`, `logs`), git hooks, and changed files after user approval.
- **DO NOT run heavy production builds by default** (e.g., `npm run build`, `next build`, `vite build`, `webpack`, `dotnet publish`) — exclude them unless the user explicitly asks to include the build step, and mark them as `SKIPPED (excluido por defecto)` in the report.
- Talk to the user in **Spanish** (or match their language).
- Ask before running git inspection commands or local lint/format/typecheck/test commands, unless the user already approved them.
- **Run heavy lint/test commands SEQUENTIALLY** (never in parallel) to avoid CPU contention and false timeouts.
- **NEVER edit project code automatically** to fix errors — report findings first and wait for approval (or hand off to `/dev-guard-steps`).
- **Honesty & zero blind spots:** never invent results or silently skip a CI gate; if a CI step is excluded by default or cannot run locally (e.g., `npm run build`, cloud deploy/secrets, external private workflow, live DB), list it explicitly as `SKIPPED (reason)`.

---

## Step 1 — Quick Intake & Approval

Ask in one short message (skip anything already provided):
1. **Alcance:** ¿Verificamos los gates de CI del repo actual o enfocados en un subproyecto/carpeta específica (ej. `frontend/`, `Website/`, `customer-portal/`)?
2. **Permiso:** ¿Me das luz verde para leer los workflows/scripts de CI, revisar los archivos cambiados en git y ejecutar los gates locales (`lint`, `format:check`, `typecheck`, tests, coverage — sin correr `npm run build` salvo que me lo pidas)?

**STOP** until the user confirms.

---

## Step 2 — Trace the Full CI / Build Contract (Source of Truth First)

Start from the CI definitions and follow **every script they invoke** (never guess commands):

1. **CI Workflows & Pipelines:** `.github/workflows/*.yml`, `azure-pipelines.yml`, `.gitlab-ci.yml`, `Jenkinsfile`, `bitbucket-pipelines.yml`, `Dockerfile`, `docker-compose*.yml`, `Makefile`, `vercel.json`, `netlify.toml`.
2. **Delegated Build Scripts & Git Hooks:** read any scripts referenced by CI (e.g., `commands/ci_*.js`, `commands/pre_*.bat`, `ci/*.ps1`, `scripts/*`, `.husky/*`).
3. **Root & 1-Level Subproject Manifests** *(explicitly skipping `node_modules`, `.git`, `.next`, `dist`, `bin`, `obj`, `logs`)*:
   - **JS / TS / Node:** `package.json` (ALL gate scripts: `build`, `lint`, `format:check`, `typecheck`, `test:ci`, `test:coverage:check`, plus `engines`), lockfiles (`package-lock.json`, `pnpm-lock.yaml`, `yarn.lock`), `tsconfig*.json`, bundler configs (`next.config.*`, `vite.config.*`, `webpack.config.*`, `angular.json`), `.nycrc` / `.eslintrc*` / `.prettierrc*`.
   - **.NET / C#:** `*.sln`, `*.csproj`, `Directory.Build.props`, `Directory.Packages.props`, `global.json`, `appsettings*.json`.
   - **Python / Java / Go / Rust / Other:** `pyproject.toml`, `requirements*.txt`, `pom.xml`, `build.gradle*`, `go.mod`, `Cargo.toml`, `composer.json`, `pubspec.yaml`.
4. **Note bundler/CI flags that affect pass/fail:** e.g., `typescript.ignoreBuildErrors: true`, `--max-warnings=0`, `--check-coverage`, `engines`, Linux vs Windows runners.

Briefly output the **CI Build Map**: every gate CI runs (in order) and which ones apply locally.

---

## Step 3 — Static Build-Risk Audit (Build Files + Changed Branch Files)

Collect changed files safely:
- Check `git status --short` and `git diff --name-only` (plus `--cached`).
- **If working tree is clean on a feature branch**, diff against the base branch (`origin/Staging`, `origin/main`, or `origin/master`): `git diff --name-only <base>...HEAD`.

Audit **only** those changed/untracked files + build configs for silent CI breakers:
1. **Imports, exports y case-sensitivity (Windows → Linux CI):** imports rotos, alias no declarados, o rutas cuya capitalización no coincide exactamente con el archivo en disco.
2. **Archivos sin trackear (`??`):** archivos nuevos locales importados por archivos trackeados (compila local, rompe en CI).
3. **Dependencias y lockfiles:** paquetes importados ausentes en el manifest (o en `devDependencies` cuando producción los necesita), o manifest modificado sin actualizar lockfile (`npm ci` / `--frozen-lockfile`).
4. **Configuración, sintaxis y env vars:** JSON/YAML/XML inválido, conflictos de merge (`<<<<<<<`), nuevas variables de entorno ausentes en `.env.example` / `Dockerfile` / CI secrets, o divergencia de versión en `engines` / `global.json`.

---

## Step 4 — Execute Every Localizable CI Gate (Sequentially)

Run **every** non-destructive CI gate discovered in Step 2 **one at a time** (never in parallel, never skipping `lint`, `format:check`, `typecheck`, `test:ci`, or `coverage:check` when defined by CI/manifest):
- **Exclude heavy production build commands by default** (`npm run build`, `next build`, `vite build`, `webpack`, `dotnet publish`) unless the user explicitly asks to run them; report them as `SKIPPED (excluido por defecto)`.
- Never run deploys, publishes, DB migrations, or destructive clean installs (`npm ci` wiping `node_modules`) unless explicitly requested.
- When a gate reports errors/warnings, **separate clearly**:
  - **En archivos cambiados por tu rama** (riesgo directo)
  - **Preexistentes del repo o artefactos generados** (ej. `coverage/`, `dist/`, deuda histórica)
  - **¿Rompe realmente el Action de CI?** (`SÍ` / `NO`, según la configuración real de CI/bundler).
- Capture exact command, exit code, file path, and line number for every failure.

---

## Step 5 — Verdict & Next Step

Output a compact report in **Spanish**:

- **Estado de la Build:** `✅ BUILD VERDE` | `⚠️ BUILD CON RIESGOS (CI/Config)` | `❌ BUILD ROTA`
- **Mapa de CI verificado:** tabla con **Gate / Comando**, **Resultado** (`PASS` / `FAIL` / `WARN` / `SKIPPED`), y **¿Rompe CI?**.
- **Hallazgos:**
  - **Bloqueantes** *(rompen el GitHub Action / CI)* — con `Archivo (Línea N)`.
  - **Advertencias** *(toolchain, preexistentes, artefactos generados, pasos de CI externos no reproducibles en local)*.
- **Siguiente paso sugerido:** Si hay bloqueantes, pregunta aprobación antes de corregir (o usa `/dev-guard-steps`). Si la build está verde, sigue con `/dev-guard-qa` o `/dev-guard-cr`.
