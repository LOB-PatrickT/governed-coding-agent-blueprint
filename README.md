# Governed Coding Agent Blueprint

![Validate Agent Pack](https://github.com/LOB-PatrickT/governed-coding-agent-blueprint/actions/workflows/validate-pack.yml/badge.svg)
![Stack](https://img.shields.io/badge/Stack-Java%2021%20%7C%20Spring%20Boot%20-brightgreen)
![Architecture](https://img.shields.io/badge/Control%20Plane-Deterministic%20%2B%20HITL-blue)

## About

### Hi, I'm Patrick Andrei Tolentino 👋
**Senior Java & Spring Boot Engineer | Microservices Architect | Governed AI Control Planes**

I design and modernize high-security Java 21 / Spring Boot microservices and build **deterministic, self-validating AI coding-agent control planes** that accelerate enterprise delivery without compromising architectural boundaries or regulatory compliance.

Rather than embedding heavy LLM frameworks inside production JVM binaries, this project provides a repository-local AI governance harness (`.github/agents/`) that turns probabilistic coding assistants into auditable engineering partners:

- **Scale & Impact:** Scaled across enterprise microservice squads to **80–90% active adoption**, enforcing **44 guardrails, 48 deterministic gates, 10 human approval checkpoints, 76 evidence-backed rules, and 50 behavioral evals**—lifting delivery throughput by **up to 70%** and cutting static prompt overhead by **~15,000 tokens per run**.
- **Repository:** [governed-coding-agent-blueprint](https://github.com/LOB-PatrickT/governed-coding-agent-blueprint)

## Why This Exists

Most AI coding setups rely on monolithic prompt files and hope the model remembers architectural boundaries, security policies, and testing rules under heavy context load. In multi-service enterprise environments, that leads to four predictable failure modes:

1. **Hallucinated Conventions:** The agent invents style rules or abstractions that do not exist in the repository.
2. **Context Bloat vs. Context Starvation:** Loading every rule upfront wastes ~15,000+ tokens per run, while naive lazy-loading can cause a code-review workflow to execute with zero architectural rules loaded.
3. **Unverified Completion Claims:** Running tests *before* the final file edit—or misreading empty tool output as a pass.
4. **"Outrunning Headlights":** Generating massive multi-layer changes before proving a thin vertical slice compiles and clears downstream boundaries.

This blueprint addresses those failures by moving governance out of prompt prose and into **machine-checkable JSON contracts, deterministic gates, human approval checkpoints, and automated self-validation scripts**.

## Architecture Overview (T0 / T1 / T2)

| Tier | Component | Purpose |
| :--- | :--- | :--- |
| **T0 — Kernel** | `.github/agents/backend-service.agent.md` + `.github/agents/runtime/*.json` | Single governed entrypoint with progressive-disclosure specialist skills (`.skill.md`), preventing sub-agent gate bypass. |
| **T1 — Governance OS** | `.github/agents/policy/*.json`, `.github/agents/arch-conventions/rules.json`, `.github/agents/scripts/pack/` | Enforces deterministic gates (`CG-DET-*`), probabilistic risk tiers (`CG-PROB-*`), and human checkpoints (`CG-HUM-*`) backed by repository-evidenced rules. |
| **T2 — Eval & Growth** | Behavioral `evals/`, regression tests, and drift guards | Measures actual gate compliance and refusal discipline under context pressure—not just structural syntax. |

## Core Engineering Guarantees

- **Evidence Over Invention:** Architectural rules marked `OBSERVED` require $\ge 2$ independent repository occurrences with exact file paths, line ranges, and verbatim snippets (no `...` ellipses allowed).
- **The Sentinel Rule (`RESULT: PASS | FAIL | UNKNOWN`):** Every control script emits a single authoritative verdict line. Missing toolchains, timed-out commands, or empty outputs resolve to `UNKNOWN`—never a silent pass.
- **Two-Sided Context Bounds:** Routing regression checks enforce both an upper token ceiling (`MaxTokens`) and a lower file floor (`MinFiles >= 1`) so workflows never suffer from context starvation.
- **Mandatory Pre-Build Checkpoints (`CG-HUM-BUILD-001`):** Non-trivial edits require a structured `## PRE-BUILD REVIEW CHECKPOINT` (impact table + verification plan) and explicit human sign-off before production files are touched.
- **Zero Production Runtime Bloat:** All routing, rules, and verification live in `.github/agents/`, keeping production Java 21 / Spring Boot containers free of external LLM libraries.

## Running the Self-Validator Locally

Requires PowerShell 7+ (`pwsh`):

```powershell
pwsh -NoProfile -File .github/agents/scripts/pack/validate-agent-pack.ps1
```

## Core Technical Focus

- **Backend & Distributed Systems:** Java 21, Spring Boot 3.x, Spring Security (OAuth2/OIDC), REST / OpenAPI Contract-First Design, Oracle / SQL / jOOQ
- **Agentic AI Governance:** Orchestrator-Skill Routing, Context Engineering (`AGENTS.md`), Deterministic Sentinel Gates (`PASS | FAIL | UNKNOWN`), Human-in-the-Loop (HITL) Checkpoints, Behavioral Eval Harnesses
- **Quality, Observability & Delivery:** JUnit 5, Mockito, ArchUnit, SonarQube, Kubernetes, Helm, Distributed Correlation-ID Tracing, CI/CD Release Automation

📫 **Connect with me on LinkedIn:** [linkedin.com/in/patrick-v-tolentino](https://www.linkedin.com/in/patrick-v-tolentino/)
