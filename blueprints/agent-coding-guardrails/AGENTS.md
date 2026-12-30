# AGENTS.md — Agentic Governance Rules for AI Coding Assistants

When generating or modifying AI agent code in this repository, you MUST enforce the following governance guardrails:

1. **No Hardcoded Secrets or Broad Permissions**
   - Never hardcode API keys, tokens, or credentials; always read from environment variables or a secrets manager and ship `.env.example`.
   - Scope agent tool definitions to least-privilege (read-only by default; explicit confirmation for writes/deletes).
2. **Bounded Execution**
   - Every agent loop MUST enforce `max_iterations` (or `max_steps`), request timeouts, and token/cost budgets.
3. **Input/Output Validation & PII Hygiene**
   - Validate all tool inputs/outputs with strict schemas (e.g., Pydantic / Zod) before execution.
   - Never log raw PII, secrets, or unredacted customer payloads to stdout or telemetry.
4. **Human-in-the-Loop (HITL) for High-Risk Tools**
   - Any tool that mutates production state, executes shell commands, or sends external communications must require an explicit approval gate.
5. **Deterministic Offline Tests**
   - Every new agent tool or policy must include unit tests with mocked LLM/network calls so CI can verify behavior without live API keys.
