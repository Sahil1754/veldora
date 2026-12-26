# Security & Privacy Policy

## Privacy-First Commitments

1. **No hardcoded secrets** — API keys, passwords, and tokens must only be supplied via environment variables (`AETHERDORA_*`) or secure OS credential stores.
2. **Local-first default binding** — The backend binds to `127.0.0.1` by default so it is not exposed on public network interfaces unless explicitly configured.
3. **Explicit CORS allowlist** — Wildcard CORS origins (`*`) are not used by default.
4. **Input validation** — All API inputs are validated with Pydantic v2 schemas.
5. **Structured audit-ready logging** — Logs use JSON formatting with correlation IDs and never intentionally print secret values.
6. **Least-privilege automation** — Future desktop automation (Phase 7) will require explicit allowlists, permission checks, confirmations for destructive actions, audit trails, and an emergency stop.
7. **Transparent microphone & AI states** — Future voice modules (Phase 6) must visibly show active listening; Phase 1 has no microphone access or hidden telemetry.
8. **Truthful error responses** — Internal tracebacks are never leaked to clients in production; errors use standardized JSON payloads with request IDs.

## Phase 1 Scope Note

Phase 1 does **not** include user authentication, multi-user isolation, encrypted persistence, or AI provider credentials. Do **not** expose a Phase 1 instance directly to the public internet. Authentication and database security arrive in Phase 2.
