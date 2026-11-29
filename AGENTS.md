# Instructions for coding agents

These instructions apply throughout TGTFCrawler-POC. Read [ARCHITECTURE.md](ARCHITECTURE.md), [REQUIREMENTS.md](REQUIREMENTS.md) [DECISIONS.md](DECISIONS.md) and [LEARNINGS.md](LEARNINGS.md) before changing code.

## Project intent

This is a proof of concept for a modular, data-driven RPG framework using component-based composition and event-driven architecture. Do not turn it into a single hardcoded story. No final story or asset strategy has been selected.

This is a playground, not the production game. Prioritise small experiments that the user can see, play with or learn from. Do not impose a fixed delivery order or expand an experiment into an entire framework unnecessarily. Follow the architectural principles pragmatically; clearly label temporary shortcuts rather than presenting them as production designs. When we learn enough, we may archive this repository and start a separate game.

## Required implementation practices

- Follow the nine architectural principles and ARCH-001 through ARCH-012 in ARCHITECTURE.md.
- Inspect the actual repository, existing implementation and exact Godot version before proposing changes. Use the simplest low-risk approach first.
- Prefer native Godot scenes, nodes, resources and editor tools for authored content. Preserve editor visibility and editability. Do not generate the entire scene from a monolithic script.
- Separate engine behaviour, data definitions, runtime state, reusable components and adventure content.
- Implement capabilities once. Use stable IDs and validated references; avoid duplicated definitions, parallel sources of truth and story-specific branches in engine code.
- Compose reusable triggers, conditions and effects. Do not add a new specialised trap script when existing capabilities can express the behaviour.
- Keep related functionality together. Avoid unnecessary abstractions, excessive normalisation, giant scripts and unrelated refactors.
- Treat new gameplay rules, dependencies, version changes and architectural departures as explicit design decisions. Explain trade-offs and record significant decisions.
- Do not introduce production assets or external dependencies without agreement. Record provenance, licences and required notices for any approved third-party code/assets.
- Keep secrets and machine-local files out of this public repository.

## Workflow

1. Inspect the current state and identify the smallest independently testable increment.
2. Work on a branch, not directly on main, and use a pull request for review.
3. Make focused changes with clear names; maintain stable references and Godot UID files where relevant.
4. Add or update automated tests and validation for changed behaviour, including failure cases. Keep test fixtures separate from production content.
5. Run available tests and, when possible, import and execute the actual Godot project. Report exact results and tool/version details. Never claim an unexecuted test passed.
6. Update affected requirements, decisions and relevant documentation. Add a short plain-English entry to LEARNINGS.md when an experiment teaches us something, distinguishing observations from untested ideas. In the PR, explain what changed, how to test it, limitations and any assumptions.
7. Leave the project playable at each increment where practical. Do not merge your own PR unless explicitly asked.

If a requirement is ambiguous and materially affects design, resolve it before making a large or irreversible change. For small reversible choices, use a documented reasonable default. Avoid implementing unrequested features.

## Definition of done

A change is reviewable when it satisfies its acceptance criteria, respects the architecture, includes appropriate tests or documented manual checks, and identifies any verification that could not be performed. A proposed or untested capability must never be presented as implemented and verified.
