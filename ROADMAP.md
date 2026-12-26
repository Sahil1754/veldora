# AETHERDORA — 10-Phase Development Roadmap

| Phase | Title | Status | Notes |
|------:|-------|--------|-------|
| **1** | **Foundation + Futuristic Dashboard** | **Implemented (`v0.1.0`)** | FastAPI backend, real `psutil` telemetry, Capability Registry, 7 AI states, React+TS+Vite dashboard, self-contained fallback UI, Windows desktop launcher, Docker files, tests, docs |
| **2** | **Identity + Database** | **Implemented (`v0.2.0`)** | Argon2id auth, RFC 7519 HS256 JWT + opaque refresh rotation & replay detection, rate limiting, SQLite/PostgreSQL SQLAlchemy 2.x models (all 8 entities), Alembic migration blueprint, devices, sessions, audit logs, hot SQLite backup, login/register/account UI |
| **3** | **Mobile Application Foundation** | **Implemented (`v0.3.0`, SDK build pending)** | Expo/React Native TypeScript app matching obsidian cyber-shield mockup, auth + SecureStore + single-flight refresh, Aether Core mobile, devices/heartbeat/push-token API, offline banner, EN/HI/MR i18n, Jest specs & 6 docs; native build awaits Node.js + Android SDK/EAS |
| **4** | **Nexus Sync** | **Implemented (`v0.4.0`)** | Opt-in consent, 6 sync tables (`0003`), monotonic cursors, idempotent batch push, 3 conflict policies, authenticated `/api/v1/sync/ws` + live revocation disconnect, Desktop JSON & Mobile offline queues, NEXUS dashboard, 8 docs |
| **5** | **Super AI Brain + Intelligence** | **Implemented (`v0.5.0`)** | `aether_core/` package, 12 DB tables (`0004`), 8 specialized agents, 8 permission-gated tools + approval workflow, privacy-first model router, context & injection fencing, SSE streaming, analytics & logs, Control Center UI, 30 personas |
| **6** | **Voice Intelligence** | **Implemented (`v0.6.0`)** | 9 DB tables (`0005`), strict voice state machine + stale-ID interrupt, RMS VAD, EN/HI/MR catalog, real `edge-tts` cloud TTS adapter, separated mic/cloud permissions, wake-word off by default, upgraded UI controls (pause/resume/replay/speed/volume) |
| **7** | **Nexus Device Control + Automation** | **Implemented (`v0.7.0`)** | 3 DB tables (`0006`), strict action/app allowlist (no arbitrary shell), sandboxed file ops with traversal protection, dry-run previews, confirmation gates, workflows, emergency kill switch |
| 8 | Life + Academy | Planned | Notes, tasks, reminders, learning roadmaps, flashcards, coding education |
| 9 | Memory + Oracle + Futuristic Intelligence | Planned | User-approved memory, cited web research, clearly labelled Astrology (traditional), Space Explorer, Future Vision scenarios with uncertainty |
| 10 | Shield Security + Global Release | Planned | Full security audit, dependency scanning, installers, production docs, backup/recovery verification |

## Module Activation Plan

- **CORE:** Active (`available`)
- **SHIELD (Phase 2 identity & audit foundation):** Active (`available`); full global release security audit activates in Phase 10
- **DATABASE:** Active (`connected` via real `SELECT 1` ping)
- **VOICE (browser Web Speech API + allowlisted command router):** Active (`experimental`); offline STT / wake-word remain planned for full Phase 6
- **INTELLIGENCE (pluggable providers + 30 personas):** Ready for connection (`disconnected` until user configures Ollama, Gemini, or OpenAI-compatible API; switches to `connected` once configured)
- **VOICE, MEMORY, NEXUS, CONTROL, SYNC, ORACLE, LIFE, ACADEMY, CONNECT, DEV, ASTRAL, COSMOS, FUTURE LAB:** `planned`
