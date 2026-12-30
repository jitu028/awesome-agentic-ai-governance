# OpenTelemetry + Langfuse Agent Audit Trail Blueprint

Emit structured **OpenTelemetry** spans for every LLM call and agent tool invocation so compliance, security, and SRE teams have an immutable audit trail.

## What This Blueprint Captures

1. **Agent & Session Identity** (`agent.id`, `agent.tenant_id`, `session.id`)
2. **Model & Prompt Versioning** (`llm.model`, `llm.prompt_version`, `llm.token_usage`)
3. **Tool Call Governance** (`tool.name`, `tool.risk_level`, `tool.hitl_approved`, `tool.status`)

## 60-Second Quickstart

```bash
pip install -r requirements.txt
# Optional: export OTEL_EXPORTER_OTLP_ENDPOINT="https://cloud.langfuse.com/api/public/otel"
python audit_tracer.py
```
