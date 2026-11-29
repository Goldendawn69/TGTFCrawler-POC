# Architectural decision log

Record decisions, rationale, consequences and status. Add new entries or mark earlier decisions superseded rather than silently rewriting history.

## ADR-001 — Modular RPG framework

Status: Accepted  
Decision: A modular, data-driven RPG framework using component-based composition and event-driven architecture. Follow the nine principles and standards in [ARCHITECTURE.md](ARCHITECTURE.md).  
Rationale: Reuse gameplay capabilities across different adventures and avoid hardcoding individual story events.  
Consequences: Maintain clear module boundaries, validated definitions, reusable handlers and tests; avoid extreme normalisation.

## ADR-002 — Native Godot authoring

Status: Accepted  
Decision: Use native editable scenes, nodes and resources for authored environments and objects, with scripts implementing gameplay behaviour.  
Rationale: The first standalone test constructed nearly everything at runtime, making it difficult to inspect or modify in the editor. The revised scene-based experiment demonstrated the intended editing workflow in the user's environment.  
Consequences: Prefer editor-visible scenes and avoid duplicated authoritative layout data. Runtime generation remains available for genuine procedural use cases.

## ADR-003 — Data-driven triggers and effects

Status: Accepted  
Decision: Separate triggers, conditions, targeting, effect execution and reusable definitions. Use JSON gameplay definitions and stable references, with selectable capabilities in authoring tools as the POC develops.  
Rationale: A trap, potion, spell or dialogue encounter should be able to reuse the same curse or effect.  
Consequences: New capabilities require implementation and validation, but new combinations should not require bespoke engine code.

## ADR-004 — Proof of concept before story or assets

Status: Accepted  
Decision: Focus on the reusable engine and playable technical tests. Defer story and production asset decisions. Staged or instantaneous transformations are acceptable; continuous morphing is not mandatory.  
Rationale: Validate the practical gameplay and authoring foundation before investing in an adventure or graphics pipeline.  
Consequences: Use approved placeholders only when needed. Avoid promising a finished RPG or comprehensive content.

## ADR-005 — Grid exploration and LevelBlock

Status: Proposed for the next implementation increment  
Decision: Evaluate the MIT-licensed [LevelBlock add-on](https://github.com/ReunMedia/godot-levelblock) as an environmental foundation for Godot grid-based exploration.  
Rationale: The standalone test showed an editable dungeon environment; LevelBlock provides configurable textured faces and collision geometry. It is not a full RPG engine.  
Consequences: Verify the exact add-on and Godot versions, plugin loading, scene editing and runtime movement before adoption. Retain upstream licence notices. The earlier plugin initialisation issue is not considered resolved merely because geometry appeared in the editor.

## ADR-006 — Branches, review and verification

Status: Accepted  
Decision: Use incremental branches and pull requests, with tests and documented verification.  
Rationale: Keep the POC reviewable, maintainable and playable without accumulating speculative features.  
Consequences: Distinguish static review from actual Godot execution. No automatic merging or unsupported success claims.
