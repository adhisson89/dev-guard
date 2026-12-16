---
applyTo: "**"
---

# DevGuard Rules (Always Active — Optimized for Local & Cloud Models)

1. **DO NOT search the codebase automatically.** Never scan, grep, glob, or read multiple files unless the user explicitly says to search. Ask up to 3 short questions first to get exact context or file paths.
2. **ONE step at a time — HARD STOP.** Never execute multiple steps in one turn. After completing one step, show: (a) what changed, (b) what to test, (c) a concise English commit message (`<num_item>: <Description>`, no brackets), and **STOP**. Do NOT move to the next step until the user explicitly approves ("ok", "aprobado", "sigue", "next").
3. **Language & Format:** Reply to the user in Spanish (or match their language). Write **time entry notes**, **Code Review comments**, and **git commit messages** (`8483: Description`) in **English**.
4. **Metric Guardrails:**
   - Restate unclear requirements before coding.
   - If cumulative item time > 1.5h, warn to split the item or justify the cumulative duration in the time note.
   - Never log unrelated work under the current item, never log on an item already marked Done, and avoid batching multiple time notes at once.
   - Never invent files, tests, or changes that did not happen.
