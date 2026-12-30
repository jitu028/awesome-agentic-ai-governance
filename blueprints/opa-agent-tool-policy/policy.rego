package agent.governance

import rego.v1

default allow := false

# Allow low/medium risk tools if within budget and in allowlist
allow if {
	is_within_budget
	input.tool.name in allowed_tools
	input.tool.risk in {"low", "medium"}
}

# High-risk or destructive tools require explicit human-in-the-loop approval
allow if {
	is_within_budget
	input.tool.name in allowed_tools
	input.tool.risk == "high"
	input.hitl_approved == true
}

is_within_budget if {
	input.agent.session_cost_usd <= input.agent.max_budget_usd
}

allowed_tools := {
	"query_kb",
	"read_ticket",
	"create_draft_reply",
	"drop_table",
	"delete_bucket",
}

deny_reasons contains msg if {
	not is_within_budget
	msg := sprintf("Session cost ($%.2f) exceeds budget ($%.2f)", [input.agent.session_cost_usd, input.agent.max_budget_usd])
}

deny_reasons contains msg if {
	not input.tool.name in allowed_tools
	msg := sprintf("Tool '%s' is not in the agent allowlist", [input.tool.name])
}

deny_reasons contains msg if {
	input.tool.risk == "high"
	input.hitl_approved != true
	msg := sprintf("High-risk tool '%s' requires human-in-the-loop approval", [input.tool.name])
}
