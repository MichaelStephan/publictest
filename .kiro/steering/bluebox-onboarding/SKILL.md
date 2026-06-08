---
description: Bluebox onboarding — guides you through connecting your repos and setting up observability.
version: "1.2"
---

# Bluebox Onboarding

When the user says "onboard to bluebox" or "set up bluebox", follow these steps:

1. Run `bluebox setup` to start the full guided setup (TUI on interactive terminals).
2. The command prints the GitHub OAuth URL and asks before opening a browser. Wait for the user to complete it.
3. Once authenticated, the CLI scans local repos, installs skills, and hands off remote repo connection to the Bluebox web UI.
4. Dynatrace is connected in the Bluebox web app — the CLI reads any OTLP ingest config from the server for local instrumentation.

No GitHub handle is needed — identity comes from the OAuth flow.

## Available Commands
- `bluebox setup` — Full guided setup: GitHub workspace → skills → local instrumentation (TUI by default)
- `bluebox setup --demo` — Run the full flow in demo mode (mock GitHub, no browser)
- `bluebox setup <phase>` — Drive a single phase; use for agent automation
  - `bluebox setup github` — GitHub OAuth and workspace creation
  - `bluebox setup instrumentation` — Write local OTel instrumentation guidance/config
  - `bluebox setup local-repos` — Scan local project directories and record workspace context
  - `bluebox setup skills` — Install or reconcile Bluebox skill files for detected coding agents
- `bluebox setup status [--input <session-id>]` — Check onboarding progress
- `bluebox login` / `bluebox logout` — Authenticate or sign out
- `bluebox version` — Print CLI version

## Investigation
Once onboarded, ask Bluebox to investigate production issues:
- "investigate the latest production error"
- "check why the checkout service is slow"
- "analyze the most recent deployment"

## Instrumentation
Add observability to your services:
- "add OpenTelemetry to this service"
- "instrument the API endpoints"
- "set up distributed tracing"
