# Open-Code-Game-Studios (Cursor + OpenCode)

Este repositorio adapta el enfoque de **Claude-Code-Game-Studios** a una estructura portable para **Cursor** y **OpenCode**.

## Objetivo

Construir una plantilla de estudio de desarrollo de videojuegos asistido por IA que permita:

- Ideación y dirección creativa.
- Diseño de mecánicas y arquitectura.
- Planificación de producción.
- Implementación, revisión y QA.
- Preparación de release.

## Estructura principal

- [`AGENTS.md`](AGENTS.md): contexto portable principal.
- [`.cursor/rules/`](.cursor/rules/): reglas específicas de Cursor.
- [`.opencode/commands/`](.opencode/commands/): comandos operativos para OpenCode.
- [`.opencode/agents/`](.opencode/agents/): roles de agentes para OpenCode.
- [`.opencode/rules/`](.opencode/rules/): reglas base para OpenCode.
- [`scripts/`](scripts/): utilidades de validación/documentación iniciales.
- [`MIGRATION.md`](MIGRATION.md): estado y trazabilidad de la migración.
- [`CONVERSION_AUDIT.md`](CONVERSION_AUDIT.md): auditoría y plan incremental de conversión.

## Estado de migración

La migración está **en progreso** y se ejecuta por fases para evitar sobreingeniería.

Estado detallado en:

- [`MIGRATION.md`](MIGRATION.md)
- [`CONVERSION_AUDIT.md`](CONVERSION_AUDIT.md)

## Uso rápido

1. Abrir el repo en Cursor.
2. Revisar [`AGENTS.md`](AGENTS.md).
3. Usar reglas de [`.cursor/rules/`](.cursor/rules/).
4. Ejecutar flujo con comandos en [`.opencode/commands/`](.opencode/commands/).

## Validaciones básicas

Scripts iniciales disponibles:

- [`scripts/validate-project.sh`](scripts/validate-project.sh)
- [`scripts/check-docs.sh`](scripts/check-docs.sh)
- [`scripts/run-tests.sh`](scripts/run-tests.sh)
- [`scripts/format-code.sh`](scripts/format-code.sh)

## Referencia original

El material original se conserva en [`Claude-Code-Game-Studios/`](Claude-Code-Game-Studios/) y especialmente en [`Claude-Code-Game-Studios/.claude/`](Claude-Code-Game-Studios/.claude/) como referencia durante la transición.
