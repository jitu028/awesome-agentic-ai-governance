"""OpenTelemetry audit-trail instrumentation for autonomous AI agents."""

from opentelemetry import trace
from opentelemetry.sdk.trace import TracerProvider
from opentelemetry.sdk.trace.export import ConsoleSpanExporter, SimpleSpanProcessor

provider = TracerProvider()
provider.add_span_processor(SimpleSpanProcessor(ConsoleSpanExporter()))
trace.set_tracer_provider(provider)

tracer = trace.get_tracer("agent.governance.audit")


def run_audited_tool_call(agent_id: str, tenant_id: str, tool_name: str, risk_level: str, hitl_approved: bool) -> dict:
    """Execute a tool call wrapped in an OpenTelemetry governance audit span."""
    with tracer.start_as_current_span("agent.tool.call") as span:
        span.set_attribute("agent.id", agent_id)
        span.set_attribute("agent.tenant_id", tenant_id)
        span.set_attribute("tool.name", tool_name)
        span.set_attribute("tool.risk_level", risk_level)
        span.set_attribute("tool.hitl_approved", hitl_approved)

        if risk_level == "high" and not hitl_approved:
            span.set_attribute("tool.status", "denied")
            return {"allowed": False, "reason": "HITL approval required"}

        span.set_attribute("tool.status", "allowed")
        return {"allowed": True, "tool": tool_name}


if __name__ == "__main__":
    print(run_audited_tool_call("finance-agent", "acme-corp", "wire_transfer", "high", False))
