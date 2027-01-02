<div align="center">

# 🛡️ Awesome Agentic AI Governance

[![Awesome](https://awesome.re/badge.svg)](https://awesome.re)
[![GitHub Stars](https://img.shields.io/github/stars/jitu028/awesome-agentic-ai-governance?style=flat&color=gold)](https://github.com/jitu028/awesome-agentic-ai-governance)
[![GitHub Forks](https://img.shields.io/github/forks/jitu028/awesome-agentic-ai-governance?style=flat&color=blue)](https://github.com/jitu028/awesome-agentic-ai-governance/forks)
[![GitHub Contributors](https://img.shields.io/github/contributors/jitu028/awesome-agentic-ai-governance?style=flat&color=brightgreen)](#contributors--star-history)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://makeapullrequest.com)
[![License: CC0-1.0](https://img.shields.io/badge/License-CC0%201.0-lightgrey.svg)](LICENSE)

</div>

> The definitive open-source directory and starter blueprints for governing autonomous and multi-agent AI systems in production. Also see our sister repository: [Awesome Agentic AI Security](https://github.com/jitu028/awesome-agentic-ai-security).

---

## Contents

- [Why This Repository](#why-this-repository)
- [The Agentic Governance Stack](#the-agentic-governance-stack)
- [60-Second Quickstart: Governance Blueprints](#60-second-quickstart-governance-blueprints)
- [Standards, Regulations & Frameworks](#standards-regulations--frameworks)
- [Agent Identity & Policy-as-Code](#agent-identity--policy-as-code)
- [Runtime Guardrails & Governance SDKs](#runtime-guardrails--governance-sdks)
- [Agent Evaluation & Reliability](#agent-evaluation--reliability)
- [Data Lineage, Grounding & Privacy](#data-lineage-grounding--privacy)
- [Observability, Tracing & Audit](#observability-tracing--audit)
- [Research, Taxonomies & Guides](#research-taxonomies--guides)

---

## Why This Repository

Deploying autonomous AI agents without governance leads to **privilege escalation, unmonitored tool calls, PII leakage, and zero auditability**. Unlike generic link lists, this repository combines:

**Rigorously Vetted Open-Source Tools & Standards** — Policy engines, non-human identity, runtime guardrails, data lineage, evaluation frameworks, and audit gateways.

**Copy-Paste Governance Blueprints (`blueprints/`)** — Production-ready OPA/Rego policies, Cedar MCP authorization rules, Guardrails configs, and EU AI Act / NIST AI RMF checklists you can drop into your agent stack in **under 60 seconds**.

**Agent-Readable Context (`llms.txt`)** — Structured so coding agents (Claude Code, Cursor, Gemini CLI, Codex) can read and apply these governance blueprints directly.

---

## The Agentic Governance Stack

```mermaid
flowchart LR
    A["1. Standards & Risk<br/>(EU AI Act, NIST, ISO 42001)"] --> B["2. Identity & Policy-as-Code<br/>(SPIFFE, OPA, Cedar, OpenFGA)"]
    B --> C["3. Runtime Guardrails<br/>(NeMo, LLM Guard, Gateways)"]
    C --> D["4. Data Lineage & Privacy<br/>(OpenLineage, Presidio, Marquez)"]
    D --> E["5. Evaluation & Reliability<br/>(DeepEval, Inspect AI, Promptfoo)"]
    E --> F["6. Observability & Audit<br/>(OpenTelemetry, Langfuse, Phoenix)"]
```

---

## 60-Second Quickstart: Governance Blueprints

Clone and drop our ready-to-use governance templates into your agent repository:

```bash
git clone https://github.com/jitu028/awesome-agentic-ai-governance.git
cd awesome-agentic-ai-governance/blueprints
```

| Blueprint                            | What It Solves                                                                                      | Stack / Standard           | Path                                                                                      |
| :----------------------------------- | :-------------------------------------------------------------------------------------------------- | :------------------------- | :---------------------------------------------------------------------------------------- |
| **OPA Tool-Call Policy**             | Block destructive agent tool calls (`drop_table`, `shell_exec`), enforce budget & human-in-the-loop | Open Policy Agent (`Rego`) | [`blueprints/opa-agent-tool-policy/`](blueprints/opa-agent-tool-policy/README.md)         |
| **Cedar MCP Authorization**          | Fine-grained RBAC/ABAC for Model Context Protocol (MCP) servers & agent identities                  | AWS Cedar                  | [`blueprints/cedar-mcp-authz/`](blueprints/cedar-mcp-authz/README.md)                     |
| **Guardrails AI PII & Injection**    | Block prompt injection on inputs and redact PII / leaked secrets on outputs                         | Python / Guardrails AI     | [`blueprints/guardrails-ai-pii/`](blueprints/guardrails-ai-pii/README.md)                 |
| **OTel Agent Audit Trail**           | Emit OpenTelemetry governance spans for agent identity, tool risk, and HITL status                  | OpenTelemetry / Langfuse   | [`blueprints/otel-agent-audit/`](blueprints/otel-agent-audit/README.md)                   |
| **Promptfoo Red-Team CI**            | Automated jailbreak, prompt-injection, and unauthorized tool-call CI tests                          | Promptfoo / GitHub Actions | [`blueprints/promptfoo-agent-redteam/`](blueprints/promptfoo-agent-redteam/README.md)     |
| **EU AI Act Annex IV Template**      | Technical documentation template for high-risk & autonomous agentic AI systems                      | EU AI Act / ISO 42001      | [`blueprints/eu-ai-act-annex-iv/`](blueprints/eu-ai-act-annex-iv/README.md)               |
| **Agent Governance Checklist**       | Pre-production readiness audit mapped to EU AI Act, NIST AI 600-1 & ISO/IEC 42001                   | Markdown / Compliance      | [`blueprints/agent-readiness-checklist/`](blueprints/agent-readiness-checklist/README.md) |
| **Agent Coding Rules (`AGENTS.md`)** | Drop-in governance guardrails for AI coding assistants (Cursor, Claude Code, Gemini CLI)            | `AGENTS.md`                | [`blueprints/agent-coding-guardrails/`](blueprints/agent-coding-guardrails/README.md)     |

> Have a governance policy, Rego/Cedar rule, or compliance template? Submit a Blueprint PR via the Contributing section below.

---

## Standards, Regulations & Frameworks

- [Enterprise Agent Governance Framework (EAGF)](https://github.com/jitu028/enterprise-agent-governance-framework) - 6-pillar defense-in-depth architecture covering Non-Human Agent (NHA) identity, policy boundaries, MCP gateways, RAG lineage, and audit chains.
- [EU AI Act](https://artificialintelligenceact.eu/) - Official European Union regulatory framework for high-risk AI systems, risk management, transparency, and Annex IV technical documentation.
- [ISO/IEC 42001](https://www.iso.org/standard/81230.html) - International standard specifying requirements for establishing, implementing, and continually improving an AI Management System (AIMS).
- [NIST AI Risk Management Framework (AI RMF 1.0 & GenAI Profile)](https://www.nist.gov/itl/ai-risk-management-framework) - Voluntary framework and Generative AI profile (`NIST AI 600-1`) for managing AI risks across Govern, Map, Measure, and Manage functions.
- [OWASP Top 10 for LLM & Agentic Applications](https://github.com/OWASP/www-project-top-10-for-large-language-model-applications) - Industry-standard taxonomy of critical risks in LLM and autonomous agent deployments.
- [Singapore Model AI Governance Framework for Agentic AI](https://www.imda.gov.sg/) - Practical governance guidance on bounding agent autonomy, human accountability, and risk controls.

## Agent Identity & Policy-as-Code

- [Cedar Policy](https://github.com/cedar-policy/cedar) - Expressive, fast, and analyzable policy-as-code language (originally by AWS) for fine-grained authorization of agent tool calls.
- [Composio](https://github.com/ComposioHQ/composio) - Integration layer for AI agents with managed authentication, scoped toolkits, and sandboxed execution.
- [failproofai](https://github.com/FailproofAI/failproofai) - Observability and enforcement for AI agent harnesses. Capture every run and runtime reliability with policy enforcement.
- [Infisical](https://github.com/Infisical/infisical) - Open-source platform for securing secrets, certificates, machine identities, and AI agent credentials.
- [OpenFGA](https://github.com/openfga/openfga) - High-performance relationship-based authorization (Zanzibar-inspired) for modeling user, tenant, and agent permissions.
- [Open Policy Agent (OPA)](https://github.com/open-policy-agent/opa) - General-purpose policy engine (`Rego`) for enforcing unified authorization and compliance rules across Kubernetes, APIs, and AI gateways.
- [Permify](https://github.com/Permify/permify) - Open-source authorization service for building fine-grained RBAC and ReBAC access control.
- [SPIFFE / SPIRE](https://github.com/spiffe/spire) - Production workload identity framework for issuing cryptographic SVIDs to non-human agents and microservices.
- [ZAL (ZeroLog Agent Language)](https://github.com/ZerologCH/zal) - Statically typed agent language and VM enforcing compile-time capability policies, nested budgets, sealed secret tracking, and append-only JSONL journaling.

## Runtime Guardrails & Governance SDKs

- [atmosphere](https://github.com/Atmosphere/atmosphere) - Portable AI agent runtime for the JVM. One @Agent class runs on Spring AI, LangChain4j, Anthropic, or 9 more behind one SPI. Token...
- [Bifrost](https://github.com/maximhq/bifrost) - High-performance open-source LLM, MCP, and agent gateway with centralized routing, governance, and access controls.
- [Bytebase](https://github.com/bytebase/bytebase) - Database governance built for humans and AI agents, controlling schema changes, SQL reviews, and data access.
- [Claude-Mem](https://github.com/thedotmack/claude-mem) - Persistent session memory and context governance layer capturing and compressing agent actions across sessions.
- [DeepAgents](https://github.com/langchain-ai/deepagents) - Batteries-included agent harness with structured execution loops and runtime controls.
- [Dify](https://github.com/langgenius/dify) - Open-source LLM app and agentic workflow platform with VPC/self-hosted deployment, RBAC, and model governance.
- [Guardrails AI](https://github.com/guardrails-ai/guardrails) - Python framework for adding structural, type, and semantic validators to LLM inputs and outputs.
- [LiteLLM](https://github.com/BerriAI/litellm) - Open-source AI gateway to call 100+ LLM APIs in OpenAI format with virtual keys, spend budgets, rate limits, and guardrails.
- [LLM Guard](https://github.com/protectai/llm-guard) - Security toolkit for scanning prompts and responses for PII, toxicity, prompt injection, and sensitive data leakage.
- [NVIDIA NeMo Guardrails](https://github.com/NVIDIA-NeMo/Guardrails) - Programmable toolkit for adding topical, safety, and dialog rails to LLM-based conversational and agentic systems.
- [ODAP Gateway](https://github.com/open-data-agent-platform/odap-gateway) - Checks delegated requests for read-only aggregates against the approved metric version and records the query outcome for offline verification.
- [OpenViking](https://github.com/volcengine/OpenViking) - Context database for AI agents unifying agent memory, knowledge RAG, and skill governance.
- [Semantica](https://github.com/semantica-agi/semantica) - Graph-native semantic layer for trustworthy, verifiable enterprise AI.

## Agent Evaluation & Reliability

- [Arize Phoenix](https://github.com/Arize-ai/phoenix) - Open-source AI observability and evaluation platform for tracing, dataset curation, and LLM-as-a-judge scoring.
- [comet](https://github.com/rpamis/comet) - Agent skill harness for turning ideas into evaluated workflows.
- [DeepEval](https://github.com/confident-ai/deepeval) - Open-source LLM evaluation framework for unit-testing RAG faithfulness, tool-use correctness, and agent trajectories.
- [Future AGI](https://github.com/future-agi/future-agi) - End-to-end open-source platform for evaluating, simulating, and monitoring LLM and AI agent applications.
- [giskard-oss](https://github.com/Giskard-AI/giskard-oss) - 🐢 Open-Source Evaluation & Testing library for LLM Agents.
- [iFixAi](https://github.com/ifixai-ai/iFixAi) - Independent auditing framework for AI agents, verifying behavior and reliability before production deployment.
- [Inspect AI](https://github.com/UKGovernmentBEIS/inspect_ai) - UK AI Safety Institute's open-source framework for evaluating model capabilities, agentic tasks, and safety benchmarks.
- [MLflow](https://github.com/mlflow/mlflow) - Open-source AI engineering platform for versioning, evaluating, tracing, and governing agents, LLMs, and ML models.
- [Opik](https://github.com/comet-ml/opik) - Open-source platform for debugging, evaluating, and monitoring LLM applications, RAG systems, and agentic workflows with tracing and automated evaluations.
- [Promptfoo](https://github.com/promptfoo/promptfoo) - CLI and library for testing prompts, RAG pipelines, and red-teaming agents in CI/CD.
- [Ragas](https://github.com/vibrantlabsai/ragas) - Evaluation framework for measuring Retrieval-Augmented Generation (RAG) context precision, recall, and groundedness.
- [rocketride-server](https://github.com/rocketride-org/rocketride-server) - RocketRide is an open source AI meta-harness with the only enterprise-grade runtime built on C++. Build, test and publish durable agents...
- [SkillEvaluator](https://github.com/NVIDIA/SkillEvaluator) - Multi-tier framework for evaluating AI agent skills and plugins with quality gates, security scanning, harness compatibility checks,...
- [TruLens](https://github.com/truera/trulens) - Evaluation and tracking library for measuring groundedness, relevance, and feedback functions across LLM apps.

## Data Lineage, Grounding & Privacy

- [Marquez](https://github.com/MarquezProject/marquez) - Open-source metadata service for collecting, aggregating, and visualizing OpenLineage data provenance.
- [Microsoft Presidio](https://github.com/data-privacy-stack/presidio) - Context-aware PII detection, anonymization, and redaction SDK for text and structured payloads.
- [OpenLineage](https://github.com/OpenLineage/OpenLineage) - Open standard for metadata and lineage collection across data and AI pipelines.

## Observability, Tracing & Audit

- [cpamp](https://github.com/cpamp-hq/cpamp) - Self-hosted AI gateway observability, token cost analytics, and operations control plane for CPA / CLIProxyAPI v8 — SQLite request...
- [Helicone](https://github.com/Helicone/helicone) - Open-source LLM observability gateway for request logging, latency tracking, caching, and cost attribution.
- [Langfuse](https://github.com/langfuse/langfuse) - Open-source LLM engineering platform for agent traces, prompt management, cost analytics, and evaluation datasets.
- [LeanCTX](https://github.com/yvgude/lean-ctx) - Context gateway for AI systems to select task-relevant context, apply controls, and inspect retrieval.
- [NeoMundi Evidence Gateway](https://github.com/neomundi-io/neomundi-evidence-gateway) - Open-source verifier for signed AI evidence archives with documented integrity checks and a public conformance corpus.
- [Netdata](https://github.com/netdata/netdata) - Real-time full-stack observability across infrastructure, logs, traces, and AI SRE workloads.
- [OpenLLMetry](https://github.com/traceloop/openllmetry) - OpenTelemetry-based instrumentation for tracing LLM calls, vector DBs, and multi-agent frameworks.
- [OpenTelemetry](https://github.com/open-telemetry/opentelemetry-python) - Vendor-neutral observability standard for distributed tracing, metrics, and audit telemetry.
- [signoz](https://github.com/SigNoz/signoz) - An open-source, OpenTelemetry-native observability platform for your team and their AI agents. Get logs, metrics, and traces...

## Research, Taxonomies & Guides

- [MIT AI Risk Repository](https://airisk.mit.edu/) - Comprehensive, living taxonomy of AI risks curated by MIT FutureTech.
- [Partnership on AI - Responsible Practices for Synthetic Media & Agents](https://partnershiponai.org/) - Multi-stakeholder guidance on transparency, provenance, and safe deployment.

---

## Contributing

Contributions are welcome from practitioners, security engineers, governance leads, and open-source maintainers.

- [Suggest a Tool or Standard](https://github.com/jitu028/awesome-agentic-ai-governance/issues/new?template=add-resource.yml) - Propose an open-source repository, standard, or paper in alphabetical order.
- [Contribute a Governance Blueprint](https://github.com/jitu028/awesome-agentic-ai-governance/issues/new?template=add-blueprint.yml) - Add a reusable OPA/Rego policy, Cedar rule, Guardrails config, or compliance checklist under `blueprints/`.
- [Report Broken Links or Off-Topic Entries](https://github.com/jitu028/awesome-agentic-ai-governance/issues/new?template=report-issue.yml) - Help keep the directory clean and accurate.

See [CONTRIBUTING.md](CONTRIBUTING.md) for formatting and quality guidelines.

---

### Contributors & Star History

[![Contributors](https://contrib.rocks/image?repo=jitu028/awesome-agentic-ai-governance)](https://github.com/jitu028/awesome-agentic-ai-governance/graphs/contributors)

[![Star History Chart](https://api.star-history.com/svg?repos=jitu028/awesome-agentic-ai-governance&type=Date)](https://www.star-history.com/#jitu028/awesome-agentic-ai-governance&Date)
