# Agent Skills (`neomadara/agent-skills`)

Colección de **Agent Skills** reutilizables compatibles con **Antigravity / Gemini** y **Claude Code** (formato estándar abierto `SKILL.md`).

---

## Skills Disponibles

| Skill | Descripción | Ruta |
| :--- | :--- | :--- |
| **`spec-driven-tdd`** | Flujo completo de **Spec-Driven Development + TDD estricto** con carpetas numeradas `specs/NNN-*/SPEC.md`, índice maestro `specs/README.md` y guía `AGENTS.md`. | [skills/spec-driven-tdd/SKILL.md](./skills/spec-driven-tdd/SKILL.md) |

---

## Instalación Rápida (macOS / Linux)

Clona este repositorio y ejecuta el instalador para enlazar los skills en **Antigravity/Gemini**, **Claude Code** y `~/.agents/skills`:

```bash
git clone https://github.com/neomadara/agent-skills.git
cd agent-skills
./install.sh
```

El script crea enlaces simbólicos (`symlinks`), de modo que cada vez que hagas `git pull`, todos tus agentes reciben las actualizaciones automáticamente.

---

## Cómo usar `spec-driven-tdd`

### En Antigravity / Gemini
- **Automático:** *"Inicializa el flujo de specs y TDD en este repo"* o *"Abre una nueva spec para implementar X con TDD"*.
- **Explícito:** *"Usa el skill `spec-driven-tdd` para planificar e implementar [funcionalidad/bug]"*.

### En Claude Code
- Usa el slash command `/spec-driven-tdd` seguido de tu instrucción, o menciona *"usa el skill `spec-driven-tdd`"*.

---

## Qué incluye `spec-driven-tdd`

```text
skills/spec-driven-tdd/
├── SKILL.md                               # Instrucciones del workflow completo
└── resources/
    ├── agents-md-template.md              # Plantilla de AGENTS.md para el repo
    ├── spec-template.md                   # Plantilla de specs/NNN-*/SPEC.md
    └── specs-readme-template.md           # Plantilla del índice maestro specs/README.md
```

### Ciclo de trabajo que aplica
1. **Bootstrap:** Crea `specs/README.md` y `AGENTS.md` si el repo aún no los tiene.
2. **Planificación trazable:** Abre `specs/NNN-nombre-corto/SPEC.md` (`DRAFT 📝` / `IN_PROGRESS 🚧`) y lo registra en `specs/README.md`.
3. **TDD estricto:** `🔴 RED` (test primero) → `🟢 GREEN` (implementación mínima) → `🔵 REFACTOR` + suite completa y build.
4. **Cierre formal:** Marca `CLOSED ✅` en el `SPEC.md` y en `specs/README.md`, actualiza documentación y hace commit convencional referenciando la spec.
