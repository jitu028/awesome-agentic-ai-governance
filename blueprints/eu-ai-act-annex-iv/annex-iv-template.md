# EU AI Act Annex IV — Technical Documentation (Agentic AI System)

## 1. System Identification & Intended Purpose
- **System Name & Version:** `<agent-system-name> v1.0`
- **Provider / Owner:** `<team-or-organization>`
- **Intended Purpose & Scope:** `<describe-tasks-and-authorized-users>`
- **Risk Classification:** `<High-Risk / Limited-Risk / Minimal-Risk>`

## 2. Agent Architecture & Tooling
- **Orchestration Pattern:** `<Single-Agent / Multi-Agent / Supervisor>`
- **Foundation Models Used:** `<model-name, provider, version>`
- **Authorized Tools / MCP Servers:** `<list-allowlisted-tools-and-scopes>`
- **Non-Human Identity (NHI):** `<SPIFFE / OIDC / IAM role>`

## 3. Human Oversight & Runtime Controls (Article 14)
- **Human-in-the-Loop (HITL) Gates:** `<actions-requiring-explicit-approval>`
- **Kill Switch / Circuit Breaker:** `<how-operators-halt-agent-execution>`
- **Budget & Iteration Caps:** `<max_steps, timeout_seconds, max_cost_usd>`

## 4. Data Governance, Lineage & Privacy
- **RAG / Knowledge Sources:** `<data-sources-and-OpenLineage-tracking>`
- **PII Detection & Redaction:** `<Presidio / LLM Guard / DLP controls>`

## 5. Testing, Evaluation & Post-Market Monitoring
- **Pre-Release Benchmarks:** `<DeepEval / Inspect AI / Ragas scores>`
- **Red-Teaming Evidence:** `<Promptfoo / Garak / PyRIT test results>`
- **Audit Logging & Retention:** `<OpenTelemetry / Langfuse retention policy>`
