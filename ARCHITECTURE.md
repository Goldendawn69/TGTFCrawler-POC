# Architecture

Status: agreed direction; implementation pending.

## Core architectural statement

**A modular, data-driven RPG framework using component-based composition and event-driven architecture.**

The framework supports multiple adventures without requiring core engine changes for each new story, encounter, character or transformation that uses existing capabilities.

## Foundational principles

| Principle | Application |
|---|---|
| Separation of Concerns (SoC) | Combat, transformations, dialogue and exploration have distinct responsibilities. |
| Single Responsibility Principle (SRP) | Each component has one clearly defined responsibility. |
| DRY – Don't Repeat Yourself | Define behaviour and reusable content once, reference it elsewhere. |
| Single Source of Truth (SSOT) | A curse has one authoritative definition, regardless of how it is applied. |
| Data-Driven Architecture | JSON definitions determine gameplay content rather than hardcoded scenarios. |
| Composition over Inheritance | Build complex behaviours by combining smaller reusable components. |
| Loose Coupling | Changing the combat system shouldn't require rewriting the dialogue system. |
| High Cohesion | Keep logically related functionality together rather than splitting everything unnecessarily. |
| Open/Closed Principle | Extend existing capabilities without unnecessarily modifying established engine code. |

Apply these pragmatically. Separate independent responsibilities and reusable definitions; keep cohesive information together. Do not enforce database normal forms mechanically, create one file per trivial property or introduce abstractions without a demonstrated need.

## Development standards

| ID | Standard |
|---|---|
| ARCH-001 | No adventure-specific logic within the core engine. |
| ARCH-002 | Use stable, unique identifiers to reference reusable definitions. |
| ARCH-003 | Dynamically discover and register content definitions wherever practical. |
| ARCH-004 | Separate immutable definitions from mutable runtime state. |
| ARCH-005 | Validate data structures and cross-references. |
| ARCH-006 | Use Godot's native scenes, nodes, resources and editor capabilities wherever appropriate. |
| ARCH-007 | Avoid monolithic scripts and unnecessary architectural complexity. |
| ARCH-008 | Prefer configurable, reusable components over specialised hardcoded behaviour. |
| ARCH-009 | Support automated testing of individual systems and their interactions. |
| ARCH-010 | Support diagnostic logging to explain gameplay events, decisions and errors. |
| ARCH-011 | Maintain versioned data structures to support future changes and save-game compatibility. |
| ARCH-012 | Ensure content can be created and configured without modifying engine code wherever practical. |

## Logical layers

- **Godot:** rendering, input, physics, scene lifecycle, animation and editor.
- **Engine:** exploration, interaction, event dispatch, conditions, effect execution, combat, characters, inventory, transformations, dialogue, quests and persistence. Introduce these incrementally; they are not all required for the first prototype.
- **Definitions:** JSON gameplay definitions, Godot resources and reusable assets. Each reusable definition has one authoritative source.
- **Components:** native scenes and nodes for doors, traps, containers, enemies, NPCs and other world objects. Configure instances using references and parameters.
- **Adventures:** location scenes, encounters, dialogue, quest content and adventure manifests. Depend on engine contracts, not the reverse.
- **Editor tools:** configuration and validation assistance; no requirement for a standalone editor.

Use native Godot scenes for editable environments, lighting, cameras, UI and reusable objects. Scripts implement behaviour; do not reconstruct an entire authored scene at runtime just to avoid scene files. Procedural generation is legitimate when explicitly required. Do not maintain parallel authoritative maps in scene and code.

## Triggers, conditions and effects

Separate what causes an event from what it does. A pressure plate, spell, chest or conversation may invoke the same effect definition. A trap references selectable capabilities rather than containing bespoke curse logic.

The engine implements effect handlers once. Definitions specify the handler, valid parameters, targets and reusable content references. Instances compose ordered effects with conditions, activation rules and targeting. Discover registered definitions dynamically; validate identifiers, parameter values and dependencies. Unknown handlers, duplicate IDs and missing references must be reported clearly, not silently ignored.

Use explicit orchestration for ordered actions and events for notifying interested systems of state changes. Avoid hidden global dependencies or uncontrolled event chains. A new capability may require a new handler; JSON alone cannot implement arbitrary behaviour.

## Definitions and state

Definitions describe what can happen. Runtime state describes what has happened to a particular character, object or world. A curse definition is not modified when a character acquires it. Track applied curses, progress, identity, relationships, quest status and encounter state separately. Use stable IDs and versioned schemas; decide actual schema formats through working prototypes.

Transformations can be staged or instantaneous and may affect gameplay, identity, memory, party reactions, quests and endings. Physical morphing is not mandatory. They are one capability of a general RPG framework, not the sole responsibility of the engine.

## Proposed directory boundaries

```text
engine/       # reusable gameplay logic
definitions/  # reusable gameplay content
components/   # reusable Godot scenes and scripts
adventures/   # story-specific scenes and data
assets/       # art/audio, when agreed
editor_tools/ # content authoring and validation
tests/        # automated tests and test fixtures
addons/       # approved third-party Godot plugins
```

This is a logical starting point, not a mandate to create empty directories or split small modules. Introduce structure as needed.

## Verification and governance

Use small playable increments, unit/integration tests and editor/runtime smoke tests. Validate both successful and invalid configurations. Document reproducible steps, results and untested areas. Record significant architectural changes in [DECISIONS.md](DECISIONS.md). See [REQUIREMENTS.md](REQUIREMENTS.md) for scope and [AGENTS.md](AGENTS.md) for agent workflow.
