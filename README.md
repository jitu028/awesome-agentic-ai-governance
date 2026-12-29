# Awesome Agentic AI Governance [![Awesome](https://awesome.re/badge.svg)](https://awesome.re) [![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md) [![License: CC0-1.0](https://img.shields.io/badge/License-CC0%201.0-lightgrey.svg)](LICENSE)

> A curated, community-driven list of open-source frameworks, policy engines, identity standards, runtime guardrails, evaluation tools, and compliance resources for **governing autonomous and multi-agent AI systems in production**.

Contributions are warmly welcome! Please read the [Contribution Guidelines](CONTRIBUTING.md) or [submit a resource via Issue/PR](https://github.com/jitu028/awesome-agentic-ai-governance/issues/new?template=add-resource.yml).

---

## Contents

- [Standards, Regulations & Frameworks](#standards-regulations--frameworks)
- [Agent Identity & Policy-as-Code](#agent-identity--policy-as-code)
- [Runtime Guardrails & Governance SDKs](#runtime-guardrails--governance-sdks)
- [Agent Evaluation & Reliability](#agent-evaluation--reliability)
- [Data Lineage, Grounding & Privacy](#data-lineage-grounding--privacy)
- [Observability, Tracing & Audit](#observability-tracing--audit)
- [Research, Taxonomies & Guides](#research-taxonomies--guides)

---

## Standards, Regulations & Frameworks

- [Enterprise Agent Governance Framework (EAGF)](https://github.com/jitu028/enterprise-agent-governance-framework) — 6-pillar defense-in-depth architecture covering Non-Human Agent (NHA) identity, policy boundaries, MCP gateways, RAG lineage, and audit chains.
- [EU AI Act](https://artificialintelligenceact.eu/) — Official European Union regulatory framework for high-risk AI systems, risk management, transparency, and Annex IV technical documentation.
- [ISO/IEC 42001](https://www.iso.org/standard/81230.html) — International standard specifying requirements for establishing, implementing, and continually improving an AI Management System (AIMS).
- [NIST AI Risk Management Framework (AI RMF 1.0 & GenAI Profile)](https://www.nist.gov/itl/ai-risk-management-framework) — Voluntary framework and Generative AI profile (`NIST AI 600-1`) for managing AI risks across Govern, Map, Measure, and Manage functions.
- [OWASP Top 10 for LLM & Agentic Applications](https://github.com/OWASP/www-project-top-10-for-large-language-model-applications) — Industry-standard taxonomy of critical risks in LLM and autonomous agent deployments.
- [Singapore Model AI Governance Framework for Agentic AI](https://www.imda.gov.sg/) — Practical governance guidance on bounding agent autonomy, human accountability, and risk controls.

## Agent Identity & Policy-as-Code

- [Cedar Policy](https://github.com/cedar-policy/cedar) — Expressive, fast, and analyzable policy-as-code language (originally by AWS) for fine-grained authorization of agent tool calls.
- [composio](https://github.com/ComposioHQ/composio) — The integration layer for AI agents, with 2,500+ toolkits, managed authentication, tool search, and sandboxed execution.
- [OpenFGA](https://github.com/openfga/openfga) — High-performance relationship-based authorization (Zanzibar-inspired) for modeling user, tenant, and agent permissions.
- [Open Policy Agent (OPA)](https://github.com/open-policy-agent/opa) — General-purpose policy engine (`Rego`) for enforcing unified authorization and compliance rules across Kubernetes, APIs, and AI gateways.
- [Permify](https://github.com/Permify/permify) — Open-source authorization service for building fine-grained RBAC and ReBAC access control.
- [SPIFFE / SPIRE](https://github.com/spiffe/spire) — Production workload identity framework for issuing cryptographic SVIDs to non-human agents and microservices.
- [ZAL (ZeroLog Agent Language)](https://github.com/ZerologCH/zal) — Early-stage statically typed agent language and VM enforcing compile-time capability policies, nested budgets, sealed secret tracking, and append-only JSONL journaling (BSL 1.1 source-available, converts to Apache 2.0 after 4 years).

## Runtime Guardrails & Governance SDKs

- [alma](https://github.com/yetone/alma) — AI agent harness and the GUI client for herdr on macOS, Windows, Linux, iPhone and Android
- [ArcReel](https://github.com/ArcReel/ArcReel) — Agent 驱动的开源 AI 视频创作工作台：将小说、剧本、商品素材或一句灵感转化为角色一致、过程可控、可继续编辑的视频与剪映草稿 - Agent-driven, open-source AI video creation workspace
- [autoclip](https://github.com/zhouxiaoka/autoclip) — AutoClip｜The open-source OpusClip alternative — local-first AI clipping & MCP server, zero subscriptions. 一个链接，一键出片。开源 AI 视频剪辑桌面工具，将播客、访谈、课程
- [AutoGPT](https://github.com/Significant-Gravitas/AutoGPT) — AutoGPT gives you a team of AI experts for research, content, sales, and operations. Use the managed platform or self-host with your own inf
- [bytebase](https://github.com/bytebase/bytebase) — Database governance built for humans and agents — controlling changes and access across every major database.
- [cherry-studio](https://github.com/CherryHQ/cherry-studio) — Open-source AI workspace for multi-model chat and workflow automation. Build AI agents with Skills, MCP, and computer use.
- [cindy](https://github.com/makecindy/cindy) — Consider it done. The open-source AI agent that works out of the box · 想到，就能做到。开源、开箱即用的 AI Agent。
- [claude-mem](https://github.com/thedotmack/claude-mem) — Persistent Context Across Sessions for Every Agent – Captures everything your agent does during sessions, compresses it with AI, and injects
- [ClickHouse](https://github.com/ClickHouse/ClickHouse) — ClickHouse® is a real-time analytics database management system
- [dbx](https://github.com/t8y2/dbx) — lightweight cross-platform database client for 100+ databases, including MySQL, PostgreSQL, SQLite, Redis, MongoDB, DuckDB, SQL Server, and 
- [deepagents](https://github.com/langchain-ai/deepagents) — The batteries-included agent harness.
- [dify](https://github.com/langgenius/dify) — Build Agentic workflows, RAG pipelines, with rich AI model and tool support on one collaborative workspace. Deploy on cloud, VPC, or self-ho
- [gods-eye-view](https://github.com/bilawalsidhu/gods-eye-view) — God's Eye View: a spy satellite simulator in your browser, except the data is real. Live open source spatial intelligence on a photorealisti
- [Guardrails AI](https://github.com/guardrails-ai/guardrails) — Python framework for adding structural, type, and semantic validators to LLM inputs and outputs.
- [hermes-agent](https://github.com/NousResearch/hermes-agent) — The agent that grows with you
- [hyperframes](https://github.com/heygen-com/hyperframes) — Open-source AI video editor: edit your own footage, or create and remake any video with Claude Code, Codex or the free Studio app. Write HTM
- [infisical](https://github.com/Infisical/infisical) — Infisical is the open-source platform for securing secrets, certificates, access, and AI Agents.
- [kilocode](https://github.com/Kilo-Org/kilocode) — Kilo is the all-in-one agentic engineering platform. Build, ship, and iterate faster with the most popular open source coding agent.
- [LLM Guard](https://github.com/protectai/llm-guard) — Security toolkit for scanning prompts and responses for PII, toxicity, prompt injection, and sensitive data leakage.
- [n8n](https://github.com/n8n-io/n8n) — Fair-code workflow automation platform with native AI capabilities. Combine visual building with custom code, self-host or cloud, 400+ integ
- [nocobase](https://github.com/nocobase/nocobase) — NocoBase is the open-source platform for building, running, and evolving business systems with AI. Agents write the code and do the work, No
- [NVIDIA NeMo Guardrails](https://github.com/NVIDIA/NeMo-Guardrails) — Programmable toolkit for adding topical, safety, and dialog rails to LLM-based conversational and agentic systems.
- [omnigent](https://github.com/omnigent-ai/omnigent) — Omnigent is an open-source AI agent framework and meta-harness: orchestrate Claude Code, Codex, Cursor, Pi, and custom agents — swap harness
- [open-design](https://github.com/nexu-io/open-design) — The 1st Collaborative AI Design Agent Workspace. Local-first and open source. Create motion, prototypes, websites, apps, dashboards, present
- [open-pencil](https://github.com/open-pencil/open-pencil) — AI-native design editor. Open-source Figma alternative.
- [openbot](https://github.com/openbot-hub/openbot) — OpenBot — Run a team of AI agents on your computer. Bring Codex, Claude Code, Gemini and Grok together in one local-first desktop workspace.
- [OpenBot](https://github.com/CopilotKit/OpenBot) — The open, self-hostable alternative to closed AI bots. Production-ready, fully customizable, and plugs into every stack: any agent, any mode
- [openclaw](https://github.com/openclaw/openclaw) — The AI that really does things. Any OS. Any Platform. The lobster way. 🦞
- [opengame](https://github.com/nexu-io/opengame) — The Super Game Agent — ship your first $100K game with AI. Unity & Unreal for 20+ coding agents (Claude Code, Codex, DeepSeek) with 100+ vir
- [OpenViking](https://github.com/volcengine/OpenViking) — Self-evolving Context Database for AI Agents. Unify Agent Memory, Knowledge RAG and Skills.
- [paperclip](https://github.com/paperclipai/paperclip) — The open-source app everyone uses to manage agents at work
- [pi](https://github.com/earendil-works/pi) — AI agent toolkit: unified LLM API, agent loop, TUI, coding agent CLI
- [qwen-code](https://github.com/QwenLM/qwen-code) — Open-source AI coding agent for terminal, IDE, desktop, browser & chat — MCP, subagents, skills, multi-model (OpenAI/Anthropic/Gemini/Qwen) 
- [ray](https://github.com/ray-project/ray) — Ray is an AI compute engine. Ray consists of a core distributed runtime and a set of AI Libraries for accelerating ML workloads.
- [rea](https://github.com/morluto/rea) — Reverse engineer anything with agents, from app behavior down to native binaries.
- [rmux](https://github.com/Helvesec/rmux) — Universal Rust multiplexer with a typed SDK — drive any CLI or TUI app from code. Native on Linux, macOS, and Windows.
- [semantica](https://github.com/semantica-agi/semantica) — Graph-Native Semantic Layer for Trustworthy Enterprise AI
- [t3code](https://github.com/pingdotgg/t3code) — The best way to control Claude Code, Codex and more from any computer or phone
- [twenty](https://github.com/twentyhq/twenty) — The open alternative to Salesforce, designed for AI.
- [unsloth](https://github.com/unslothai/unsloth) — Run and train LLMs and diffusion models locally. Supports GGUF, MLX, Qwen4, DeepSeek-V4.1, Gemma 4, FLUX and more.

## Agent Evaluation & Reliability

- [agentmemory](https://github.com/rohitg00/agentmemory) — #1 Persistent memory for AI coding agents based on real-world benchmarks
- [Arize Phoenix](https://github.com/Arize-ai/phoenix) — Open-source AI observability and evaluation platform for tracing, dataset curation, and LLM-as-a-judge scoring.
- [Decepticon](https://github.com/BitterSecurity/Decepticon) — Autonomous Hacking Agent for Red Team
- [DeepEval](https://github.com/confident-ai/deepeval) — Open-source LLM evaluation framework for unit-testing RAG faithfulness, tool-use correctness, and agent trajectories.
- [future-agi](https://github.com/future-agi/future-agi) — Open-source, end-to-end platform for evaluating, observing, and improving LLM and AI agent applications. Tracing · Evals · Simulations · Dat
- [goose](https://github.com/aaif-goose/goose) — an open source, extensible AI agent that goes beyond code suggestions - install, execute, edit, and test with any LLM
- [iFixAi](https://github.com/ifixai-ai/iFixAi) — Independent Auditing of AI Agents. Run by human or the agent itself, to answer the most crucial question in the AI Agent Economy. Is the age
- [Inspect AI](https://github.com/UKGovernmentBEIS/inspect_ai) — UK AI Safety Institute's open-source framework for evaluating model capabilities, agentic tasks, and safety benchmarks.
- [litellm](https://github.com/BerriAI/litellm) — The fastest, litest AI Gateway. Rust core with Python SDK. Call 100+ LLM APIs in OpenAI (or native) format with cost tracking, guardrails, l
- [mlflow](https://github.com/mlflow/mlflow) — The open source AI engineering platform for agents, LLMs, and ML models. MLflow enables teams of all sizes to debug, evaluate, monitor, and 
- [mockserver-monorepo](https://github.com/mock-server/mockserver-monorepo) — MockServer is an HTTP(S) mock server and proxy for testing that lets you mock APIs, inspect and modify live traffic, and inject failures. It
- [PageIndex](https://github.com/VectifyAI/PageIndex) — 📑 PageIndex: Document Index for Vectorless, Reasoning-based RAG
- [Promptfoo](https://github.com/promptfoo/promptfoo) — CLI and library for testing prompts, RAG pipelines, and red-teaming agents in CI/CD.
- [Ragas](https://github.com/explodinggradients/ragas) — Evaluation framework for measuring Retrieval-Augmented Generation (RAG) context precision, recall, and groundedness.
- [ragflow](https://github.com/infiniflow/ragflow) — RAGFlow is an agent-native database: a Retrieval-Augmented Generation (RAG) engine that grew into context infrastructure.
- [TruLens](https://github.com/truera/trulens) — Evaluation and tracking library for measuring groundedness, relevance, and feedback functions across LLM apps.
- [windmill](https://github.com/windmill-labs/windmill) — Code-first platform for workflows, apps and AI agents, on the fastest self-hostable orchestrator (benchmarked against Airflow, Prefect and T

## Data Lineage, Grounding & Privacy

- [anarlog](https://github.com/fastrepl/anarlog) — Open-source, local-first AI notepad for private meetings. Bot-free, local SQLite, BYOK & native Rust/GPUI alternative to Granola.
- [Marquez](https://github.com/MarquezProject/marquez) — Open-source metadata service for collecting, aggregating, and visualizing OpenLineage data provenance.
- [Microsoft Presidio](https://github.com/microsoft/presidio) — Context-aware PII detection, anonymization, and redaction SDK for text and structured payloads.
- [OpenLineage](https://github.com/OpenLineage/OpenLineage) — Open standard for metadata and lineage collection across data and AI pipelines.

## Observability, Tracing & Audit

- [bifrost](https://github.com/maximhq/bifrost) — Open-source, high-performance AI gateway that works as your LLM gateway, MCP gateway and agent gateway. One OpenAI-compatible API for 10,000
- [Helicone](https://github.com/Helicone/helicone) — Open-source LLM observability gateway for request logging, latency tracking, caching, and cost attribution.
- [impeccable](https://github.com/pbakaus/impeccable) — The design vocabulary for your coding agent. Steer with polish and bolder, review with critique and audit, catch AI slop before it ships.
- [Langfuse](https://github.com/langfuse/langfuse) — Open-source LLM engineering platform for agent traces, prompt management, cost analytics, and evaluation datasets.
- [lean-ctx](https://github.com/yvgude/lean-ctx) — LeanCTX is the Context Gateway for AI Systems. Select task-relevant context, apply supported controls, connect local knowledge and inspect r
- [NeoMundi Evidence Gateway](https://github.com/neomundi-io/neomundi-evidence-gateway) — Open-source verifier for signed AI evidence archives with documented integrity checks and a public conformance corpus.
- [netdata](https://github.com/netdata/netdata) — Full-stack observability · Metrics · Logs · Traces · Flows · Topology · Infrastructure · APM · NPM · DBM · RUM · Synthetics · Cloud · AI SRE
- [OpenLLMetry](https://github.com/traceloop/openllmetry) — OpenTelemetry-based instrumentation for tracing LLM calls, vector DBs, and multi-agent frameworks.
- [OpenTelemetry](https://github.com/open-telemetry/opentelemetry-python) — Vendor-neutral observability standard for distributed tracing, metrics, and audit telemetry.
- [radar](https://github.com/skyhook-io/radar) — The missing open-source Kubernetes UI with a built-in MCP server for AI agents. See what's broken, why, and what changed. Issues, Topology, 
- [worldmonitor](https://github.com/koala73/worldmonitor) — Open-source real-time global intelligence dashboard, REST API, and MCP server — live geopolitics, conflicts, shipping chokepoints, markets, 

## Research, Taxonomies & Guides

- [MIT AI Risk Repository](https://airisk.mit.edu/) — Comprehensive, living taxonomy of AI risks curated by MIT FutureTech.
- [Partnership on AI — Responsible Practices for Synthetic Media & Agents](https://partnershiponai.org/) — Multi-stakeholder guidance on transparency, provenance, and safe deployment.

---

## Contributing

Found an open-source governance tool, policy engine, evaluation benchmark, or standard missing from this list?

1. Fork this repository.
2. Add your entry in alphabetical order under the relevant section (concise, neutral 1-line description).
3. Open a Pull Request — automated CI checks will verify link validity and formatting!

See [CONTRIBUTING.md](CONTRIBUTING.md) for full details.
