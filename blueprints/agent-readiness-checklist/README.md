# Pre-Production Agentic AI Governance Readiness Checklist

Use this checklist before promoting any autonomous or multi-agent system to production. Mapped to **EU AI Act**, **NIST AI 600-1**, and **ISO/IEC 42001**.

## 1. Non-Human Agent (NHA) Identity & Access
- [ ] Agent operates under a dedicated non-human identity (e.g., SPIFFE SVID / OIDC workload identity), not a shared human API key.
- [ ] Tool permissions follow least-privilege (explicit allowlist per agent role).
- [ ] Secrets are injected via a secrets manager (e.g., Infisical, Vault) with short-lived credentials.

## 2. Policy-as-Code & Runtime Guardrails
- [ ] Destructive or external-facing actions (DB writes, payments, emails, shell execution) require Human-in-the-Loop (HITL) approval.
- [ ] Prompt injection and PII redaction scanners (e.g., LLM Guard, Presidio, NeMo Guardrails) are active on inputs and outputs.
- [ ] Hard iteration limits, timeouts, and per-session token/cost budgets are enforced at the gateway.

## 3. Data Lineage & Grounding
- [ ] RAG sources and retrieval chunks are logged with provenance metadata (e.g., OpenLineage / Marquez).
- [ ] Sensitive/regulated data (PII, PHI, PCI) is masked or filtered prior to LLM context injection.

## 4. Evaluation & Red-Teaming
- [ ] Automated CI/CD evals (DeepEval, Promptfoo, Ragas, Inspect AI) run on every prompt/model/tool change.
- [ ] Red-team suite tests for jailbreaks, indirect prompt injection, and unauthorized tool invocation.

## 5. Observability, Audit & Incident Response
- [ ] Full OpenTelemetry traces (model, prompt version, tool calls, latency, cost) are persisted in an immutable audit log.
- [ ] Emergency kill-switch / circuit breaker can disable an agent or revoke its tool tokens within seconds.
