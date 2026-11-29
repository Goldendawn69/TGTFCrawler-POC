# Living POC requirements

Status: a working list of ideas to test, not a delivery commitment. The initial Godot prototype is now in this repository, but the acceptance criteria below have not yet been formally verified here. Update this list from discoveries in [LEARNINGS.md](LEARNINGS.md). Requirements for a future real game will be informed by the experiments, not dictated by this list.

Architecture standards are authoritative in [ARCHITECTURE.md](ARCHITECTURE.md).

## Objectives

Validate a reusable engine that supports multiple adventures with configurable gameplay and transformation events. First prove the environment and gameplay foundation; story and production assets come later.

Priority labels are suggestions only: **Initial** = possible early experiment; **Later** = another experiment we may try. Either can be chosen at any time. No deadlines or completion targets.

| ID | Priority | Requirement | Acceptance evidence |
|---|---|---|---|
| POC-001 | Initial | Provide an importable, runnable Godot project with an explicitly recorded engine version. | Import and run in the agreed version; report actual results. |
| POC-002 | Initial | Support visually editable grid-based environments using native scenes and reusable level components. | Change a room or block in the editor and see the corresponding change during play without editing a duplicate map. |
| POC-003 | Initial | Support first-person grid movement, turning, strafing and blocked movement. | Move around a test level; verify walls prevent passage. |
| POC-004 | Initial | Support a generic world interaction contract rather than fixed object names. | Interact with multiple instances of reusable objects. |
| POC-005 | Initial | Support opening and closing doors, hidden passages or secret walls and switches. | Opening or closing changes both visible state and traversal; a switch can target a separate object. |
| POC-006 | Initial | Support reusable triggers, conditions, targeting and effect execution. | Two differently configured instances share behaviour; ordered effects and failed conditions behave as defined. |
| POC-007 | Initial | Discover and validate reusable JSON definitions by stable identifiers. | New valid content is registered without engine edits; duplicate IDs, missing references and invalid data produce clear diagnostics. |
| POC-008 | Initial | Support configurable traps and other event sources. | A placed trap references reusable effects and configurable activation; another source invokes the same effect without duplicate logic. |
| POC-009 | Initial | Establish automated test and diagnostic foundations. | Repeatable checks for core rules, invalid data and key interactions; event logs explain outcomes. |
| POC-010 | Later | Support enemies and encounter behaviour independent of visual representation. | Test an enemy encounter using placeholder graphics. |
| POC-011 | Later | Support turn-based combat, party and character management. | Demonstrate a small repeatable encounter with meaningful actions and outcomes. |
| POC-012 | Later | Support inventory, equipment and reusable item effects. | An item can invoke an existing effect and update runtime state. |
| POC-013 | Later | Support staged and instant transformations using configurable definitions. | Two configured transformations alter character state and persist through gameplay. |
| POC-014 | Later | Support reactive dialogue, quests, companion and world interactions. | An encounter reacts to a character state change; a transformation can continue or redirect an adventure rather than always end it. |
| POC-015 | Later | Support persistence of character, encounter and world state. | Save and restore a changed character and previously activated object; detect incompatible schema versions. |
| POC-016 | Later | Provide designer-friendly configuration and selection of available definitions in Godot. | Add a new valid definition and select it without modifying trap code or hardcoded dropdown options. |
| POC-017 | Later | Support multiple adventure packages using the same engine. | Two small test adventures reuse engine components without adventure-specific engine modifications. |

## Explicitly deferred

- Main storyline, setting, named protagonist and production content.
- Final graphical style, character art pipeline, audio and production assets.
- Continuous 3D character morphing (staged changes are sufficient for initial validation).
- Commercial release and distribution.

## Proposed validation sequence

1. Editable exploration scene and movement.
2. Reusable world interactions and configurable event/effect pipeline.
3. Character/party state and combat experiments.
4. Transformation and narrative reactions using test fixtures.
5. Persistence and authoring workflow.

The sequence is a suggested starting point, not a fixed roadmap. Review each playable increment before expanding scope. Do not use a large requirements document as a substitute for working tests.
