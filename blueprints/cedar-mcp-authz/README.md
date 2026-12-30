# Cedar MCP Authorization Blueprint

Fine-grained, analyzable authorization for **Model Context Protocol (MCP)** servers and non-human agent identities using **AWS Cedar**.

## What This Policy Enforces

1. **Read-Only Default for Standard Agents** — `read_only` agents can invoke `read`/`list`/`search` MCP tools.
2. **Production Environment Guardrail** — `forbid` rules explicitly block any agent from invoking `delete` or `admin` MCP tools in `production` unless `mfa_hitl_verified == true`.
3. **Tenant Isolation** — Agents can only access resources belonging to their assigned `tenant_id`.

## Usage

Load `policy.cedar` into your MCP gateway or Cedar authorization sidecar (`cedar-policy` Rust/Python/Go bindings) to evaluate every `tools/call` request before execution.
