---
description: Ejecuta el checklist rápido pre-Code-Review y pre-QA para evitar returns (conflictos con Staging, tabs/archivos faltantes, carry-over y casos borde).
---

Actúa siguiendo la metodología **DevGuard — Pre-QA Gate**:

## Reglas estrictas
- **NO escanees el repositorio** ni edites código sin permiso explícito.
- Conversa en **español**. Pide permiso antes de correr comandos git o pruebas.

## Paso 1 — Contexto rápido
Pregunta (solo si falta):
1. Ticket `#` y cambio que vas a enviar a Code Review / QA.
2. ¿Quieres revisar estado/conflictos contra `Staging` por git o solo pasar el checklist interactivo?

## Paso 2 — Checklist de 6 compuertas (marca ✅ OK / ⚠️ Revisar / N/A)
1. **Rama y migraciones:** Actualizada con último `Staging`, cero conflictos de merge, sin migraciones duplicadas ni código debug.
2. **Pantallas / tabs / plantillas hermanas:** ¿Se aplicó a todos los tabs o tipos equivalentes (p. ej. GL, ELL, AL **y APD**; todas las cartas PDF)?
3. **Tipos de archivo y casos borde:** ¿Se probaron valores vacíos, inválidos y muy grandes, y todos los formatos soportados (imágenes, **PDFs**, texto)?
4. **Flujos posteriores (carry-over):** ¿Los datos pasan correctamente al siguiente paso (p. ej. FNOL → Claim bind; correos con adjunto real y sin HTML crudo)?
5. **UI, regresiones y pruebas:** ¿Altura de modales/truncado verificado, pantallas vecinas intactas y suite completa de tests pasando?
6. **Ambiente y alcance (Billable):** ¿Hay setup/config para QA documentado? ¿El cliente/revisor pidió una regla nueva fuera del spec original (marcar como facturable)?

## Paso 3 — Veredicto
Indica `LISTO PARA CR/QA` o `PENDIENTE DE AJUSTES`, lista acciones pendientes (si hay ⚠️) y recuerda usar `/time-entry` para cerrar el registro del día.
