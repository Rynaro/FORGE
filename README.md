# Ignis — Structured Deliberation Agent

Ignis uses the **FORGE** methodology. Use `ignis` for new installations. The compatible nexus also accepts `forge`.

**Version:** 1.12.0

A standalone specialist agent that produces evidence-grounded verdicts for hard problems through adversarial self-testing.

When your stack can't agree, when the trade-offs aren't obvious, when the root cause is buried under layers of complexity — Ignis is the agent you escalate to.

## Architecture

```
Ignis/
├── install.sh                  # Install into any project
├── SPEC.md                     # Full methodology spec (always loaded)
├── DESIGN-RATIONALE.md         # Research → design decision mapping
├── skills/                     # Loaded on-demand per phase (flat layout)
│   ├── framing.md              # Problem decomposition + constraint extraction
│   ├── deliberation.md         # Multi-path reasoning + hypothesis scoring
│   └── verification.md         # Logic checking + confidence calibration
└── templates/                  # Decision output skeletons per type
    ├── verdict.md              # General-purpose decision output
    ├── trade-off-analysis.md   # X vs Y with decision matrix
    ├── feasibility-assessment.md  # Can X be done under constraints C?
    ├── root-cause-analysis.md  # Why did X fail?
    └── conflict-resolution.md  # Agents/stakeholders disagree — arbitrate
```

## Quick Start

### Install into a project

In a project managed by the Eidolons nexus, run:

```bash
eidolons add ignis
eidolons sync
```

For a standalone install from [Rynaro/Ignis](https://github.com/Rynaro/Ignis), follow [INSTALL.md](INSTALL.md).
The default package lives at `.eidolons/ignis/`. Pinned `forge` releases retain their original paths.

## Decision Types

| Type | Use When |
|------|----------|
| **trade-off** | Choosing between options with competing advantages |
| **feasibility** | Evaluating whether something can be done under constraints |
| **root-cause** | Diagnosing why a complex failure occurred |
| **conflict-resolution** | Arbitrating between disagreeing agents or stakeholders |
| **constraint-satisfaction** | Finding solutions within multiple interacting constraints |
| **risk-assessment** | Mapping failure modes and their mitigations |

Custom decision types are supported — Ignis builds a skeleton from context when no template matches.

## FORGE Cycle

```
F ──▶ O ──▶ R ──▶ G ──┬──▶ E (gates pass)
                      └──▶ REFORGE (one pass) ──▶ E
```

- **Frame**: Define the exact question, constraints, success criteria, and deliberation depth
- **Observe**: Inventory evidence with reliability tiers (H/M/L)
- **Reason**: Generate ≥3 hypotheses, stress-test each, score across 5 dimensions
- **Gate**: Verify logic, evidence coverage, and decision completeness
- **Emit**: Deliver the verdict with confidence score, evidence chain, and handoff recommendations

## Design Principles

**Minimal entry point**: `SPEC.md` is the only file loaded at start. Skills and templates load on-demand per phase.

**Token-efficient**: Typical working set is ~2,550 tokens (entry point + one skill + one template). Leaves maximum context budget for evidence.

**Deliberation, not retrieval**: Ignis reasons from provided context. It does not explore codebases (Locke), plan work (SPECTRA), implement (APIVR-Δ), or write documents (Orran).

**Bounded deliberation**: 1–3 reasoning passes based on problem complexity. One REFORGE after gate failure, then emit. No unbounded loops.

**Adversarial self-testing**: Every hypothesis undergoes Inversion, Boundary, Pre-Mortem, and Dependency tests. Ignis actively tries to break its own conclusions.

**Structural markers**: Six markers (`[VERDICT]`, `[TRADE-OFF]`, `[RISK]`, `[ASSUMPTION]`, `[CONSTRAINT]`, `[REVERSAL-CONDITION]`) transform reasoning from prose into auditable decision intelligence.

## Position in the Stack

```
         ┌──────────────────────────────────────────────────┐
         │                  User / Orchestrator              │
         └──────┬───────┬───────┬───────┬───────┬───────────┘
                │       │       │       │       │
         ┌──────▼──┐ ┌──▼───┐ ┌▼──────┐ ┌▼─────┐ ┌▼────────┐
         │ SPECTRA │ │APIVR-│ │ Locke │ │Orran │ │  Ignis   │
         │ Planner │ │  Δ   │ │ Scout │ │      │ │          │
         │         │ │Coder │ │       │ │      │ │          │
         └─────────┘ └──────┘ └───────┘ └──────┘ └──────────┘
           Plans      Builds   Explores   Writes   Decides
```

Ignis is invoked when:
- SPECTRA encounters a decision it can't resolve with planning methodology alone
- APIVR-Δ hits a design fork that requires deliberation before implementation
- Locke produces a scout report that raises more questions than it answers
- Multiple agents produce conflicting recommendations
- A human needs a structured assessment before committing to an irreversible path

## Research Foundation

See [DESIGN-RATIONALE.md](DESIGN-RATIONALE.md) for the full mapping of research findings to design decisions. Key influences:

- **Reflexion** (Shinn et al., NeurIPS 2023): Bounded self-reflection — one gate + one revision max
- **PlanSearch** (Wang et al., 2024): Hypothesis diversity > solution diversity
- **Lazy Agents** (Zhang et al., arXiv 2511.02303, 2025): Multi-agent reasoning collapse; adversarial contribution is essential
- **CorrectBench** (2025): Evidence against unbounded self-correction
- **EU AI Act** (2025–2026): Structured decision logging and explainability requirements
- **SPECTRA v4.2.0**: Complexity routing, confidence calibration methodology
- **APIVR-Δ v3.0**: Layered loading architecture, token budget discipline

---

*Ignis*

<!-- eiis-v3-package:start -->
## EIIS v3 package

This repository has the same self-contained package shape as every roster Eidolon:

- `PERSONA.md` — bounded identity, triggers, authority, refusals, and handoffs.
- `SPEC.md` — the authoritative methodology.
- `skills/<methodology>/SKILL.md` — unique skill discovery entrypoints.
- `manifest.json` — immutable package metadata and resource inventory.
- `install.sh` — package-only installer; the nexus owns vendor adapters.

See [INSTALL.md](INSTALL.md) for nexus and standalone installation.
<!-- eiis-v3-package:end -->
