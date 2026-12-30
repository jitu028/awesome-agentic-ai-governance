# Guardrails AI PII & Prompt Injection Blueprint

Validate AI agent inputs and outputs for **PII leakage** and **prompt injection** before reaching tools or end users.

## What This Blueprint Enforces

1. **Input Guard**: Blocks common prompt injection patterns before the LLM processes user input.
2. **Output Guard**: Detects and redacts sensitive PII (emails, phone numbers, SSNs, API keys) from agent responses.
3. **Zero-Config Fallback**: Works offline with deterministic regex/Presidio-style checks or plugs directly into `guardrails-ai` Hub validators.

## 60-Second Quickstart

```bash
pip install -r requirements.txt
python guardrail.py
```
