# Governed Coding Agent Blueprint

![Validate Agent Pack](https://github.com/LOB-PatrickT/governed-coding-agent-blueprint/actions/workflows/validate-pack.yml/badge.svg)
![Stack](https://img.shields.io/badge/Stack-Java%2021%20%7C%20Spring%20Boot-brightgreen)
![Architecture](https://img.shields.io/badge/Control%20Plane-Deterministic%20%2B%20HITL-blue)

A **reference blueprint and working starter** for a repository-local coding-agent governance system. It demonstrates policy-driven workflow and context declarations, evidence-linked architecture guidance, a pack validator, and CI validation. It is not a complete agent runtime or an enforcement boundary: the configuration describes intended behavior, while actual instruction following and tool permissions depend on the coding-agent host.

## What This Repository Demonstrates

- An agent entrypoint describing evidence-based conventions, a pre-build human checkpoint, tracer-slice-first delivery, and fresh verification.
- JSON examples for code-generation, review, and testing workflows, with corresponding context-loading cues and governance gates.
- A PowerShell validator that checks required files, JSON parsing, routing/context consistency, gate-to-guardrail references, and basic architecture-evidence integrity.
- A GitHub Actions workflow that runs the pack validator on pushes and pull requests targeting `main`.

The current pack is intentionally small. Its validator checks the consistency of the declarations; it does not execute the declared workflow gates, enforce agent permissions, verify agent compliance, or measure token usage.

## Architecture and Scope

| Tier | Current status | Scope |
| :--- | :--- | :--- |
| **T0 — Agent entrypoint** | Demonstrated | `.github/agents/backend-service.agent.md` describes the governed backend workflow. |
| **T1 — Governance configuration** | Starter examples | `.github/agents/runtime/`, `policy/`, and `arch-conventions/` contain initial routing, context, gate, guardrail, and evidence examples. |
| **T2 — Evaluation and growth** | Future extension | Behavioral evaluations, regression coverage, drift monitoring, and expanded policy catalogs are not included in this starter yet. |

## Design Goals

- **Evidence over invention:** Ground repository-specific conventions in cited source evidence.
- **Explicit context loading:** Describe which policy and architecture files apply to each workflow.
- **Human checkpoints:** Call out changes that should pause for approval, including non-trivial edits and public API changes.
- **Verification freshness:** Require verification to follow the final working-tree change.
- **Clear validation outcomes:** Treat missing or inconclusive verification as something other than success.

These are design goals expressed in the starter's instructions and configuration, not guarantees enforced by a runtime sandbox. The current validator emits `RESULT: PASS` or `RESULT: FAIL`; it does not implement the full `PASS | FAIL | UNKNOWN` behavior described by the broader design goal.

## Run the Pack Validator

Requires PowerShell 7+ (`pwsh`):

```powershell
pwsh -NoProfile -File .github/agents/scripts/pack/validate-agent-pack.ps1
```

## About

### Patrick Andrei Tolentino

**Senior Java & Spring Boot Engineer | Microservices Architect | Governed AI Control Planes**

I design and modernize Java 21 / Spring Boot microservices and repository-local AI coding-agent governance systems.

The following figures refer to broader deployments reported by the author, not functionality or results measured by this starter repository: **80–90% active adoption**, **44 guardrails**, **48 deterministic gates**, **10 human approval checkpoints**, **76 evidence-backed rules**, **50 behavioral evaluations**, up to **70% delivery-throughput improvement**, and approximately **15,000 fewer static prompt tokens per run**. Supporting measurement artifacts are not included here.

### Core Technical Focus

- **Backend & Distributed Systems:** Java 21, Spring Boot 3.x, Spring Security (OAuth2/OIDC), REST / OpenAPI contract-first design, Oracle, SQL, and jOOQ
- **Agentic AI Governance:** Orchestrator-skill routing, context engineering, sentinel gates, human-in-the-loop checkpoints, and behavioral evaluation
- **Quality, Observability & Delivery:** JUnit 5, Mockito, ArchUnit, SonarQube, Kubernetes, Helm, distributed tracing, and CI/CD

📫 **Connect on LinkedIn:** [linkedin.com/in/patrick-v-tolentino](https://www.linkedin.com/in/patrick-v-tolentino/)
