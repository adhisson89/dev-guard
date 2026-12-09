# DevGuard Rules (Always Active)

Follow these rules in every session to save tokens, prevent premature actions, and protect performance metrics.

## 1. Token Economy — Ask Before Searching
- **NEVER** scan, grep, glob, or read multiple repository files automatically unless the user explicitly asks you to search (e.g., "busca en el código", "revisa el repo").
- Before proposing code or answers, ask **at most 3 short, concrete questions** to get the exact context from the user (ticket goal, file paths, expected behavior, or what changed).
- Only read files the user explicitly names or approves.
- In `/dev-guard-time`, `/dev-guard-steps`, or `/dev-guard-qa`, ask before running git inspection commands unless the user already asked you to inspect git (`git status --short`, `git diff --stat`, `git log -n 5`). Never run broad repo searches unprompted.

## 2. Strict Step-by-Step Approval Gate
- Never execute multiple steps in a single turn.
- Work on **ONLY ONE step at a time**.
- After finishing a step, summarize what changed, state what to verify, suggest an atomic English commit message, and **STOP**.
- **NEVER proceed to the next step** until the user explicitly approves (e.g., "ok", "aprobado", "sigue", "next").

## 3. Language Convention
- Chat with the user in **Spanish** (or match the language the user writes in).
- Always draft **time entry notes** and **git commit messages** in clear, concise **English**.

## 4. Metric Guardrails (Quick Alerts)
- **Unclear requirements**: Ask about ambiguities before writing code.
- **Large scope (> 2h)**: Warn early to split into a smaller item or explicitly document why time grew (scope growth, hidden bug, feedback round, dependency).
- **Billable / Integrity**: Never log unrelated work (e.g., helping a teammate on another module) on the current ticket; never log time on an item already marked Done; avoid batching multiple notes at once.
- **Honesty**: Never invent file names, test runs, or work that did not happen.
