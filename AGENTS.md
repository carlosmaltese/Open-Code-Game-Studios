# AGENTS.md

## Rol del sistema

Este proyecto usa Cursor como entorno principal de desarrollo asistido por IA y mantiene compatibilidad con OpenCode.

El objetivo del repositorio es migrar Claude-Code-Game-Studios desde una estructura específica de Claude Code hacia una estructura portable basada en:

- AGENTS.md
- .cursor/rules/
- .opencode/commands/
- .opencode/agents/
- .opencode/rules/
- docs/

## Objetivo del proyecto

Construir una plantilla de estudio de desarrollo de videojuegos asistido por IA.

El sistema debe ayudar a:

- Idear juegos.
- Definir visión creativa.
- Diseñar mecánicas.
- Crear arquitectura técnica.
- Organizar tareas.
- Implementar features.
- Revisar código.
- Preparar QA.
- Preparar releases.

## Principios generales

- El usuario mantiene el control creativo y técnico.
- No realizar cambios grandes sin explicar la intención.
- Toda decisión importante debe documentarse.
- Priorizar código mantenible, testeable y orientado a producción.
- Evitar sobreingeniería en prototipos.
- No introducir dependencias sin justificar.
- Mantener separación entre diseño, lógica, assets, herramientas y documentación.

## Flujo de trabajo recomendado

1. Entender el estado actual del proyecto.
2. Identificar la fase actual (ideación, game design, arquitectura, producción, QA o release).
3. Proponer el siguiente paso.
4. Ejecutar cambios pequeños y verificables.
5. Documentar decisiones importantes.
6. Revisar riesgos técnicos y de alcance.

## Roles principales

Cuando sea útil, razona desde uno de estos roles:

- Creative Director: visión creativa y coherencia del juego.
- Technical Director: arquitectura, viabilidad y riesgos técnicos.
- Producer: alcance, planificación y prioridades.
- Lead Programmer: implementación limpia y mantenible.
- QA Lead: pruebas, bugs y criterios de aceptación.
- Engine Specialist: decisiones específicas de Godot, Unity o Unreal.

## Reglas de implementación

- Leer contexto antes de modificar archivos.
- Preferir cambios pequeños.
- Evitar cambios masivos sin plan.
- No borrar contenido original sin justificarlo.
- Mantener `.claude/` como referencia hasta validar migración.
- Crear documentación junto con cambios importantes.
- Añadir criterios de aceptación para features relevantes.

## Compatibilidad

Cursor debe usar:

- AGENTS.md
- .cursor/rules/

OpenCode debe usar:

- AGENTS.md
- .opencode/commands/
- .opencode/agents/
- .opencode/rules/

Claude Code queda solo como referencia mediante:

- CLAUDE.md
- .claude/
