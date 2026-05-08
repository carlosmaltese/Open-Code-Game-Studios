# Conversión — Audit inicial del repositorio original

## Contexto

Se auditó el árbol original en [`Claude-Code-Game-Studios/`](Claude-Code-Game-Studios/) para preparar la siguiente fase de conversión sobre la base ya creada en [`AGENTS.md`](AGENTS.md) + [`.cursor/rules/`](.cursor/rules/) + [`.opencode/`](.opencode/).

## Hallazgos cuantitativos

- Agentes en Claude: **49** (ruta: [`Claude-Code-Game-Studios/.claude/agents/`](Claude-Code-Game-Studios/.claude/agents/))
- Skills en Claude: **72** (ruta: [`Claude-Code-Game-Studios/.claude/skills/`](Claude-Code-Game-Studios/.claude/skills/))
- Hooks en Claude: **12** (ruta: [`Claude-Code-Game-Studios/.claude/hooks/`](Claude-Code-Game-Studios/.claude/hooks/))
- Comandos OpenCode actuales: **5** (ruta: [`.opencode/commands/`](.opencode/commands/))
- Agentes OpenCode actuales: **5** (ruta: [`.opencode/agents/`](.opencode/agents/))
- Reglas OpenCode actuales: **5** (ruta: [`.opencode/rules/`](.opencode/rules/))

## Gap principal

1. Existe un **delta grande** entre [`skills`](Claude-Code-Game-Studios/.claude/skills/) y [`.opencode/commands/`](.opencode/commands/).
2. Existe un **delta grande** entre [`agents`](Claude-Code-Game-Studios/.claude/agents/) y [`.opencode/agents/`](.opencode/agents/).
3. Los [`hooks`](Claude-Code-Game-Studios/.claude/hooks/) aún no tienen estrategia de conversión a scripts/checklists en [`scripts/`](scripts/) (carpeta pendiente de creación).

## Hooks detectados (para clasificación)

- [`validate-push.sh`](Claude-Code-Game-Studios/.claude/hooks/validate-push.sh)
- [`validate-skill-change.sh`](Claude-Code-Game-Studios/.claude/hooks/validate-skill-change.sh)
- [`detect-gaps.sh`](Claude-Code-Game-Studios/.claude/hooks/detect-gaps.sh)
- [`session-stop.sh`](Claude-Code-Game-Studios/.claude/hooks/session-stop.sh)
- [`pre-compact.sh`](Claude-Code-Game-Studios/.claude/hooks/pre-compact.sh)
- [`log-agent-stop.sh`](Claude-Code-Game-Studios/.claude/hooks/log-agent-stop.sh)
- [`validate-commit.sh`](Claude-Code-Game-Studios/.claude/hooks/validate-commit.sh)
- [`log-agent.sh`](Claude-Code-Game-Studios/.claude/hooks/log-agent.sh)
- [`session-start.sh`](Claude-Code-Game-Studios/.claude/hooks/session-start.sh)
- [`post-compact.sh`](Claude-Code-Game-Studios/.claude/hooks/post-compact.sh)
- [`notify.sh`](Claude-Code-Game-Studios/.claude/hooks/notify.sh)
- [`validate-assets.sh`](Claude-Code-Game-Studios/.claude/hooks/validate-assets.sh)

## Mapeo propuesto hook → destino portable

| Hook Claude | Destino recomendado | Acción |
|---|---|---|
| [`detect-gaps.sh`](Claude-Code-Game-Studios/.claude/hooks/detect-gaps.sh) | [`.opencode/commands/start.md`](.opencode/commands/start.md) + [`scripts/check-docs.sh`](scripts/check-docs.sh) | Convertir lógica de “gap detection” en checklist/documentación y chequeo base de docs |
| [`validate-commit.sh`](Claude-Code-Game-Studios/.claude/hooks/validate-commit.sh) | [`scripts/validate-project.sh`](scripts/validate-project.sh) | Mantener validación pre-commit como script manual/CI |
| [`validate-push.sh`](Claude-Code-Game-Studios/.claude/hooks/validate-push.sh) | Checklist en [`MIGRATION.md`](MIGRATION.md) + CI posterior | No bloquear localmente; mover control a política de ramas/CI |
| [`validate-skill-change.sh`](Claude-Code-Game-Studios/.claude/hooks/validate-skill-change.sh) | [`.opencode/commands/code-review.md`](.opencode/commands/code-review.md) + proceso QA documental | Reemplazar aviso automático por flujo explícito de revisión |
| [`validate-assets.sh`](Claude-Code-Game-Studios/.claude/hooks/validate-assets.sh) | [`scripts/validate-project.sh`](scripts/validate-project.sh) (fase 1) + script dedicado futuro | Empezar con validación mínima, extraer script de assets más adelante |
| [`notify.sh`](Claude-Code-Game-Studios/.claude/hooks/notify.sh) | Descartar en MVP | Dependiente de entorno local/hook runner |
| [`log-agent.sh`](Claude-Code-Game-Studios/.claude/hooks/log-agent.sh) | [`MIGRATION.md`](MIGRATION.md) + changelog manual | Sustituir trazas automáticas por trazabilidad documental |
| [`log-agent-stop.sh`](Claude-Code-Game-Studios/.claude/hooks/log-agent-stop.sh) | [`MIGRATION.md`](MIGRATION.md) + PR notes | Igual que anterior |
| [`session-start.sh`](Claude-Code-Game-Studios/.claude/hooks/session-start.sh) | [`.opencode/commands/start.md`](.opencode/commands/start.md) | Convertir en ritual de inicio explícito |
| [`session-stop.sh`](Claude-Code-Game-Studios/.claude/hooks/session-stop.sh) | Checklist en [`MIGRATION.md`](MIGRATION.md) | Convertir en cierre manual reproducible |
| [`pre-compact.sh`](Claude-Code-Game-Studios/.claude/hooks/pre-compact.sh) | Descartar en MVP | Específico del ciclo interno de Claude Code |
| [`post-compact.sh`](Claude-Code-Game-Studios/.claude/hooks/post-compact.sh) | Descartar en MVP | Específico del ciclo interno de Claude Code |

## Plan de conversión recomendado (siguiente iteración)

### Fase A — Extender comandos prioritarios

Crear en [`.opencode/commands/`](.opencode/commands/):

- [`qa-plan.md`](.opencode/commands/qa-plan.md)
- [`release-checklist.md`](.opencode/commands/release-checklist.md)
- [`create-epics.md`](.opencode/commands/create-epics.md)
- [`create-stories.md`](.opencode/commands/create-stories.md)

### Fase B — Extender agentes prioritarios

Crear en [`.opencode/agents/`](.opencode/agents/):

- [`game-designer.md`](.opencode/agents/game-designer.md)
- [`unreal-specialist.md`](.opencode/agents/unreal-specialist.md)
- [`unity-specialist.md`](.opencode/agents/unity-specialist.md)
- [`godot-specialist.md`](.opencode/agents/godot-specialist.md)

### Fase C — Conversión controlada de hooks

Crear [`scripts/`](scripts/) con:

- [`validate-project.sh`](scripts/validate-project.sh)
- [`run-tests.sh`](scripts/run-tests.sh)
- [`format-code.sh`](scripts/format-code.sh)
- [`check-docs.sh`](scripts/check-docs.sh)

Y documentar mapeo hook→script/checklist en [`MIGRATION.md`](MIGRATION.md).

## Criterios de aceptación para la siguiente iteración

- [ ] +4 comandos OpenCode nuevos creados y consistentes.
- [ ] +4 agentes OpenCode nuevos creados y consistentes.
- [ ] Carpeta [`scripts/`](scripts/) creada con 4 scripts base.
- [ ] [`MIGRATION.md`](MIGRATION.md) actualizado con estado y decisiones.
- [ ] Sin borrar contenido original en [`Claude-Code-Game-Studios/`](Claude-Code-Game-Studios/).
