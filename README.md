# TGTFCrawler-POC

A Godot-based proof of concept for a modular, data-driven RPG framework using component-based composition and event-driven architecture. Exploring grid-based environments, turn-based gameplay, configurable encounters, reusable gameplay components and TG/TF transformation mechanics.

## Our playground

This repository is a disposable test bed, not the production game or a commitment to one. Experiment, play, learn, and write down discoveries in [LEARNINGS.md](LEARNINGS.md). Rough prototypes and changing direction are welcome. No deadlines, fixed feature order or production-quality expectations. Our architecture guides experiments; it must not stop us from trying something fun. When we understand enough, we intend to archive this repository and start a separate real-game project if we choose to proceed, carrying forward useful lessons and selectively reusable code.

## Purpose

Validate a reusable RPG foundation before committing to a particular story or production game. The initial exploration direction is a first-person, grid-based dungeon crawler inspired by classic RPGs. Transformations are supported as meaningful gameplay and narrative events, rather than merely appearance changes.

## Scope

- Editable Godot scenes and reusable components.
- Grid-based exploration, interactive environments and turn-based combat.
- Data-driven triggers, conditions, effects and character states.
- Reusable adventure content, including traps, NPCs, party interactions and transformations.
- Incremental, playable experiments supported by automated tests.

No story, final graphical style, production assets or release commitment has been established. Assets will be considered separately. Any experimental assets must have documented provenance and appropriate usage rights.

## Project documentation

- [Architecture](ARCHITECTURE.md): authoritative architectural principles and standards.
- [Agent instructions](AGENTS.md): development rules for AI coding agents.
- [Requirements](REQUIREMENTS.md): living POC requirements and acceptance criteria.
- [Decisions](DECISIONS.md): architectural decision log.
- [Learnings](LEARNINGS.md): our simple, non-technical notebook of experiments, discoveries and open questions.

## Current status

The initial editable Godot dungeon prototype has been imported, alongside the architecture documents. It is experimental, not a verified general RPG engine. The editor view has been observed in the user's environment; full runtime and plug-in validation remain to be recorded.

## Playground experiments

- [Experiment 001 — Passage playground](experiments/passages/README.md): nine editable passage examples, with test keys and switches. F5 opens this experiment; the original dungeon remains available at scenes/dungeon.tscn (F6).

## Development

Use small branches and pull requests. Keep each experiment runnable and independently reviewable. Record the Godot version, test results and limitations when implementation begins. Do not assume a successful static check means the project runs in Godot.
