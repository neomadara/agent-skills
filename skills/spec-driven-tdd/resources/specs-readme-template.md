# Registro de Especificaciones (`specs/`)

Este directorio contiene la historia trazable de todas las funcionalidades (`feature`), correcciones de errores (`bugfix`) y mejoras (`chore`) del proyecto.

## Índice de Especificaciones

| ID | Nombre | Tipo | Estado | Documento |
| :--- | :--- | :--- | :---: | :--- |
| `001` | Nombre inicial | `feature` | `IN_PROGRESS` 🚧 | [001-nombre-corto/SPEC.md](./001-nombre-corto/SPEC.md) |

---

## Convención de Trabajo

1. **Una carpeta por cambio:** Cada nueva funcionalidad, refactor importante o bugfix se registra en una carpeta numerada secuencialmente: `NNN-nombre-corto/`.
2. **Archivo principal:** Cada carpeta contiene un `SPEC.md` con metadatos de estado (`DRAFT 📝`, `IN_PROGRESS 🚧`, `CLOSED ✅`), objetivos, diseño técnico, plan TDD y criterios de aceptación.
3. **Cierre obligatorio:** Al completar una spec (con tests en verde y build verificado), se actualiza su estado a `CLOSED ✅` tanto en su `SPEC.md` como en la tabla superior de este `README.md`.
