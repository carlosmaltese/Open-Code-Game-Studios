# MIGRATION.md

## Objetivo

Migrar Claude-Code-Game-Studios desde Claude Code hacia Cursor y OpenCode.

## Estado

En progreso.

## Migrado

- [x] AGENTS.md
- [x] .cursor/rules/project-overview.mdc
- [x] .cursor/rules/game-studio-workflow.mdc
- [x] .cursor/rules/agents.mdc
- [x] .cursor/rules/architecture.mdc
- [x] .cursor/rules/qa.mdc
- [x] .opencode/commands/start.md
- [x] .opencode/commands/brainstorm.md
- [x] .opencode/commands/setup-engine.md
- [x] .opencode/commands/dev-story.md
- [x] .opencode/commands/code-review.md
- [x] .opencode/commands/qa-plan.md
- [x] .opencode/commands/release-checklist.md
- [x] .opencode/commands/create-epics.md
- [x] .opencode/commands/create-stories.md
- [x] .opencode/agents/creative-director.md
- [x] .opencode/agents/technical-director.md
- [x] .opencode/agents/producer.md
- [x] .opencode/agents/lead-programmer.md
- [x] .opencode/agents/qa-lead.md
- [x] .opencode/agents/game-designer.md
- [x] .opencode/agents/godot-specialist.md
- [x] .opencode/agents/unity-specialist.md
- [x] .opencode/agents/unreal-specialist.md
- [x] .opencode/rules/general.md
- [x] .opencode/rules/architecture.md
- [x] .opencode/rules/coding-standards.md
- [x] .opencode/rules/documentation.md
- [x] .opencode/rules/qa.md
- [x] scripts/validate-project.sh
- [x] scripts/run-tests.sh
- [x] scripts/format-code.sh
- [x] scripts/check-docs.sh
- [x] .github/workflows/ci.yml
- [x] CONVERSION_AUDIT.md

## Pendiente

- [ ] Migrar comandos secundarios restantes del catálogo Claude.
- [x] Revisar hooks y mapear hook→script/checklist.
- [ ] Añadir ejecución real a scripts placeholders por motor.
- [ ] Validar en Cursor.
- [ ] Validar en OpenCode.
- [ ] Actualizar README.

## Plan CI local/remoto con matriz por motor

### Objetivo

Definir un pipeline único y portable que funcione en local y en remoto, con ejecución por matriz de motor.

### Motores objetivo

- Godot
- Unity
- Unreal

### Estrategia de detección de motor

Orden de precedencia:

1. Variable explícita `GAME_ENGINE`.
2. Auto-detección por estructura de proyecto.
3. Fallback a modo `generic` con checks documentales.

### CI local (scripts)

Scripts base ya creados:

- [`scripts/validate-project.sh`](scripts/validate-project.sh)
- [`scripts/check-docs.sh`](scripts/check-docs.sh)
- [`scripts/run-tests.sh`](scripts/run-tests.sh)
- [`scripts/format-code.sh`](scripts/format-code.sh)

Extensión prevista:

- `run-tests.sh` debe enrutar por motor y ejecutar comandos reales.
- `format-code.sh` debe enrutar por motor y ejecutar formatter/lint reales.

Estado actual de implementación:

- [`scripts/run-tests.sh`](scripts/run-tests.sh) implementa detección de motor (`GAME_ENGINE` o auto-detección) con bloques `godot | unity | unreal | generic`.
- [`scripts/format-code.sh`](scripts/format-code.sh) implementa detección de motor (`GAME_ENGINE` o auto-detección) con bloques `godot | unity | unreal | generic`.
- Se aplica política de **skip seguro** cuando faltan binarios/herramientas del motor.

### CI remoto (matriz)

Definir una matriz con ejes:

- `engine`: `godot | unity | unreal | generic`
- `stage`: `validate | test | format | docs`

Reglas:

- `generic` siempre corre `validate + docs`.
- `engine` específico corre su bloque de test/format si detecta herramientas.
- Si faltan binarios del motor, marcar job como `skipped` con mensaje explícito.

Estado actual de implementación:

- CI remoto base activo en [`.github/workflows/ci.yml`](.github/workflows/ci.yml).
- Matriz activa: `engine = generic|godot|unity|unreal` × `stage = validate|docs|test|format`.
- `GAME_ENGINE` se inyecta por job para reutilizar scripts locales en remoto.

### Contrato mínimo por motor

#### Godot

- Test: ejecutar pruebas de proyecto si existen.
- Format/lint: ejecutar validación de scripts según tooling disponible.

#### Unity

- Test: modo batch de tests edit/play si existen.
- Format/lint: comandos C# si están configurados.

#### Unreal

- Test: smoke/automation tests si están disponibles.
- Format/lint: validaciones C++/Blueprint según tooling configurado.

### Criterios de aceptación del plan CI

- [ ] Existe detección de motor en scripts locales.
- [ ] `validate-project.sh` y `check-docs.sh` siguen pasando en todos los motores.
- [ ] `run-tests.sh` enruta por motor y no falla en `generic`.
- [ ] `format-code.sh` enruta por motor y no falla en `generic`.
- [ ] Existe documentación de matriz local/remota y reglas de skip.

### Rollout incremental

1. Implementar detección de motor en scripts locales.
2. Activar `generic` estable en remoto.
3. Activar bloque Godot.
4. Activar bloque Unity.
5. Activar bloque Unreal.
6. Endurecer gates para ramas protegidas cuando la señal sea estable.

## Mapeo de hooks (estado)

Mapeo documentado en [`CONVERSION_AUDIT.md`](CONVERSION_AUDIT.md).

Resumen:

- Hooks de validación: convergen en [`scripts/validate-project.sh`](scripts/validate-project.sh) y [`scripts/check-docs.sh`](scripts/check-docs.sh).
- Hooks de sesión: convergen en flujo explícito con [`.opencode/commands/start.md`](.opencode/commands/start.md) y checklist documental.
- Hooks de logging/notificación/compactación: no migrados al MVP por dependencia de runtime de Claude Code.

## Decisiones

- Cursor como editor principal.
- AGENTS.md como capa portable.
- `.claude/` como referencia durante la migración.

## Riesgos

- Diferencias entre Claude Code, Cursor y OpenCode.
- Reglas duplicadas.
- Hooks incompatibles.

## Próximos pasos

1. Validar uso en Cursor.
2. Validar uso en OpenCode.
3. Completar mapeo de hooks Claude a scripts/checklists.
4. Migrar comandos/agentes secundarios según prioridad real de uso.
