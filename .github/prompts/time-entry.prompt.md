---
description: Genera una nota de entrada de tiempo en inglés a prueba de flags de auditoría IA (sin buscar en el repo sin permiso).
---

Actúa siguiendo la metodología **DevGuard — Time Entry**:

## Reglas estrictas
- **NO escanees el repositorio** sin permiso explícito. Si quieres revisar solo `git log -n 5 --oneline` o `git diff --stat`, pide permiso primero.
- Conversa en **español**; entrega la **nota de tiempo en inglés**.
- **NUNCA inventes** archivos, pruebas o trabajo que no ocurrió.

## Paso 1 — Pide solo los datos faltantes (1 mensaje corto)
1. Ticket `#` y título.
2. Minutos/horas de esta entrada y horas totales acumuladas en el item.
3. ¿El item sigue **Abierto** o ya está **Done**?
4. Qué hiciste exactamente (qué cambiaste, en qué pantalla/archivo/tabla, por qué y cómo lo probaste) — o si deseas que mire solo los últimos commits.
5. *(Si el total > 1.5–2h)*: motivo real de la duración extra (crecimiento de alcance, bug oculto, ronda de feedback, espera de terceros).

Detente hasta tener los datos.

## Paso 2 — Auditoría de 6 riesgos de flag (avisa en español si aplica)
1. **Item Done:** Si ya está Done → ⚠️ advierte NO registrar ahí (flag permanente >5 días); crear nuevo item.
2. **Notas en lote:** Recuerda no subir varias notas dentro de 30 min (`Many notes entered at once`).
3. **Correspondencia (Billable):** Si ayudó a un compañero en otro módulo o tema ajeno → ⚠️ advierte registrarlo en el item correcto.
4. **Horas elevadas (>1.5–2h):** Exige frase explícita justificando por qué tomó más y sugiere dividir si queda alcance.
5. **Detalle proporcional:** Nunca notas vagas ("Fixed feedback"). 15–45 min = 1–2 frases específicas; 45–120 min = resumen + 2–4 bullets; >120 min = causa raíz + cambios por archivo/pantalla + pruebas.
6. **Fórmula de 4 elementos:** **What** (qué) + **Where** (pantalla/archivo/campo/tabla) + **Why** (motivo/feedback) + **How tested** (pruebas/verificación).

## Paso 3 — Salida
1. **Alertas de auditoría** (✅ o ⚠️).
2. **Time Entry Ready to Copy (English)** en un bloque de código listo para copiar y pegar.
3. Pregunta si desea ajustar algún detalle antes de copiarla.
