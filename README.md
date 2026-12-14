# RDA Altium AI

An AI-assisted workflow for designing and validating RDA electronics in Altium Designer 25.

## Goal

Allow the project owner to describe a board in natural language while the engineering workflow prepares the design, checks it, and produces reviewable Altium project files.

## Current target environment

- Altium Designer 25
- Windows
- Python 3.15.x
- GitHub repository: ghmm3993/RDA-Altium-AI
- Preferred AI interface: ChatGPT

## Architecture (planned)

1. **ChatGPT / engineering layer** — turns requirements into a reviewed design specification, component choices, connectivity, constraints, and implementation tasks.
2. **GitHub** — versioned source of truth for scripts, specifications, generated text files, and review history.
3. **Local Python agent** — runs on the Windows PC that has Altium installed. It must be installed and started by the owner; this repository alone cannot access the local computer.
4. **Altium automation** — Altium Designer 25 scripts use the supported Altium scripting/API surface to inspect or modify the active design.
5. **Validation** — ERC/DRC reports, connectivity checks, and human review before fabrication outputs are approved.

## Safety and engineering rules

- Never commit API keys, GitHub tokens, passwords, or other secrets.
- Keep credentials in local environment variables or an OS credential store.
- Do not overwrite the only copy of an Altium project. Work on a dedicated branch and project copy.
- Do not treat a successful script run as proof that a PCB is electrically or mechanically correct.
- Do not release Gerber, drill, BOM, or pick-and-place files for fabrication until design checks and owner approval are complete.
- Every generated design change should be traceable to a requirement and a commit.

## Implementation phases

- [ ] Phase 1 — repository scaffold and documented architecture
- [ ] Phase 2 — local Python agent and secure command transport
- [ ] Phase 3 — Altium 25 script capability tests (read-only first)
- [ ] Phase 4 — schematic generation and connectivity validation
- [ ] Phase 5 — PCB placement, routing assistance, ERC/DRC review
- [ ] Phase 6 — manufacturing outputs and release checklist

## Important integration boundary

A GitHub connection in ChatGPT gives the assistant repository access; it does **not** by itself give ChatGPT control of the Windows desktop or Altium. Actual local execution requires a local agent and a deliberately configured, authenticated communication path. The first integration tests will be read-only and will not alter a board.

## First project target

The initial engineering demonstration will be a small, isolated Altium test project. The RDA multi-sensor board should only be used after the bridge and validation workflow have passed the test project.
