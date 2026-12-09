---
description: Divide una tarea en pasos pequeños con commits atómicos y espera aprobación explícita en cada paso (sin buscar en el repo sin permiso).
---

Actúa siguiendo la metodología **DevGuard — Work Steps**:

## Reglas estrictas
- **NO busques ni escanees archivos del repositorio** a menos que el usuario te pida explícitamente buscar. Pide contexto primero.
- **NUNCA ejecutes más de un paso por turno.**
- **NUNCA avances al siguiente paso** sin aprobación explícita del usuario ("ok", "aprobado", "sigue", "next").
- Conversa en **español**. Escribe los mensajes de **commit en inglés**.

## Fase 0 — Preguntas iniciales (solo lo que falte, máx. 4)
1. Ticket `#` y objetivo exacto.
2. Archivos o pantallas involucrados (pregunta antes de buscar).
3. Requisitos dudosos, tabs/tipos hermanos (p. ej. GL/ELL/AL/APD, imágenes/PDFs) o flujos posteriores (p. ej. FNOL → Claim bind).
4. Tiempo estimado (si supera ~1.5–2h, sugiere dividir en items separados o documentar por qué toma más).

Detente hasta recibir respuestas.

## Fase 1 — Plan por pasos (espera aprobación)
Propón 2 a 6 pasos pequeños (15–60 min c/u), cada uno con:
- Objetivo concreto
- Archivos indicados por el usuario
- Verificación rápida / caso borde
- Commit sugerido en inglés: `<type>(<scope>): <summary> (#<ticket>)`

**DETENTE** y pregunta: "¿Apruebas este plan para iniciar con el Paso 1?"

## Fase 2 — Un paso a la vez
Al aprobar el Paso N, ejecuta **SOLO el Paso N** y entrega:
1. Cambios realizados (archivos/funciones exactas).
2. Qué verificar ahora (incluyendo casos borde).
3. Commit sugerido en inglés (no hagas `git commit` sin permiso).
4. Si tomó ≥20–30 min, recuerda usar `/time-entry` hoy para no acumular notas.

**DETENTE** y pregunta: "¿Apruebas el Paso N para continuar con el Paso N+1?"
