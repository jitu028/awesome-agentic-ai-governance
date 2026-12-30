# OPA Agent Tool-Call Policy Blueprint

Enforce deterministic runtime governance over autonomous AI agent tool calls using **Open Policy Agent (OPA)**.

## What This Policy Enforces

1. **Default-Deny Tool Execution** — Agents can only invoke explicitly allowlisted tools.
2. **Destructive Action Blocking** — Blocks high-risk tools (`drop_table`, `delete_bucket`, `shell_exec`) unless a verified human-in-the-loop (HITL) approval token is present.
3. **Spend / Token Budget Caps** — Denies tool calls once an agent session exceeds its configured cost ceiling.

## 60-Second Quickstart

```bash
# Test with OPA CLI (https://www.openpolicyagent.org/docs/latest/#running-opa)
opa eval -d policy.rego -i <(echo '{
  "agent": {"id": "support-bot", "tier": "standard", "session_cost_usd": 1.20, "max_budget_usd": 5.00},
  "tool": {"name": "query_kb", "risk": "low"},
  "hitl_approved": false
}') "data.agent.governance.allow"
```

Expected output: `true` for `query_kb`, `false` for `drop_table` without `hitl_approved: true`.
