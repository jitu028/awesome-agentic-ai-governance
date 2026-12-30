// Allow agents to invoke read-only MCP tools within their own tenant
permit (
    principal is Agent,
    action in [MCPAction::"tools/list", MCPAction::"resources/read"],
    resource is MCPServer
)
when {
    principal.tenant_id == resource.tenant_id
};

// Allow privileged agents to invoke write tools in non-production environments
permit (
    principal is Agent,
    action == MCPAction::"tools/call",
    resource is MCPTool
)
when {
    principal.role == "operator" &&
    principal.tenant_id == resource.tenant_id &&
    context.environment != "production"
};

// Hard guardrail: forbid destructive MCP tools in production without HITL verification
forbid (
    principal is Agent,
    action == MCPAction::"tools/call",
    resource is MCPTool
)
when {
    context.environment == "production" &&
    resource.risk_level == "destructive" &&
    !(context has hitl_verified && context.hitl_verified == true)
};
