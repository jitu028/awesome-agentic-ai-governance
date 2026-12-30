# Promptfoo Agent Red-Teaming CI Blueprint

Automate **jailbreak, indirect prompt injection, and unauthorized tool-call testing** in CI/CD before deploying prompt or model changes.

## Files

- `promptfooconfig.yaml` — Red-team test suite asserting the agent refuses policy violations and secret exfiltration.
- `redteam-workflow.yml` — Drop-in GitHub Actions workflow to run Promptfoo on every Pull Request.

## 60-Second Quickstart

```bash
npx promptfoo@latest eval -c promptfooconfig.yaml
```
