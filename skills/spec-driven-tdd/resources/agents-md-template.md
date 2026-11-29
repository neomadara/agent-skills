# Guía para Agentes de IA (`AGENTS.md`)

Este repositorio utiliza **Spec-Driven Development + TDD** para mantener trazabilidad de cada funcionalidad, refactor o corrección de bug.

## Reglas Obligatorias

1. **Leer el historial antes de trabajar:**
   - Antes de proponer cambios o escribir código, revisa siempre [`specs/README.md`](./specs/README.md) para conocer qué funcionalidades están cerradas (`CLOSED ✅`), activas (`IN_PROGRESS 🚧`) o en borrador (`DRAFT 📝`).
2. **Registrar cada nuevo desarrollo o bugfix en `specs/`:**
   - Toda nueva funcionalidad o corrección de bug debe tener su propia carpeta numerada secuencialmente dentro de `specs/` (ej. `specs/003-nombre-corto/SPEC.md`).
   - Cada `SPEC.md` debe incluir: `ID`, `Tipo` (`feature` | `bugfix` | `chore`), `Estado`, objetivo, diseño técnico, plan TDD y criterios de aceptación.
3. **Ciclo TDD estricto:**
   - Escribir primero el test (🔴 RED), luego la implementación mínima para pasarlo (🟢 GREEN), y finalmente refactorizar (🔵 REFACTOR).
4. **Cerrar la Spec al finalizar:**
   - Al terminar la implementación y verificar que todos los tests y el build pasan, marcar `CLOSED ✅` tanto en el `SPEC.md` correspondiente como en [`specs/README.md`](./specs/README.md).
