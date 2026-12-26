# Changelog

## [0.7.0] — 2026-12-26 (Phase 7: NEXUS Device Control + Automation)

### Added
- `aetherdora/automation/engine.py` with strict action & Windows app allowlists, sandboxed file ops (path-traversal blocked), dry-run previews, confirmation gates, audit trail, and emergency kill switch.
- Migration `0006_phase7_automation_tables.py` (`automation_workflows`, `automation_executions`, `automation_confirmations`).
- `routes/control.py` mounted at `/api/v1/control` and `/api/control`.
- `test_phase7_automation.py` and `docs/NEXUS_CONTROL_PHASE7.md`.

## [0.6.0] — 2026-12-26 (Phase 6: AETHER VOICE Intelligence)

### Added
- `aetherdora/voice/` (`state_machine.py`, `languages.py`, `vad.py`, `providers.py`, `wakeword.py`).
- Migration `0005_aether_voice_tables.py` adding all 9 voice database entities.
- `routes/voice_v2.py` mounted at `/api/v1/voice` and `/api/voice` (status, health, offline matrix, languages, voices, providers, VAD, transcribe, real `edge-tts` synthesize, session start/stop/interrupt, settings, separated mic/cloud permissions).
- Upgraded Voice UI in `static/index.html` with Pause/Resume/Replay/Stop-Interrupt, speed & volume sliders.
- `test_phase6_voice.py` and `docs/AETHER_VOICE_PHASE6.md`.

## [0.5.0] — 2026-12-26 (Phase 5: AETHER CORE Super AI Brain + Intelligence)

### Added
- `aetherdora/aether_core/` (`vault.py`, `agents.py`, `tools.py`, `router.py`, `context.py`, `coordinator.py`).
- Migration `0004_aether_core_tables.py` adding all 12 AI Core database entities.
- 8 specialized agents (`research`, `coding`, `planning`, `knowledge`, `productivity`, `science`, `device`, `security`) with strict tool allowlists.
- 8 registered tools including safe AST math evaluator and approval-gated `security.get_recent_audit_logs`.
- Privacy-first model routing blocking silent cloud forwarding of `private_document` / `privacy_local_only` requests.
- `routes/aether_core.py` mounted at `/api/v1/ai-core` and `/api/ai` (including SSE `/chat/stream`).
- Control Center UI (`static/index.html` + `AetherCoreControlCenter.tsx`), `docs/AETHER_CORE_PHASE5.md`, and `test_phase5_aether_core.py`.

## [0.4.0] — 2026-12-26 (Phase 4: NEXUS SYNC)

### Added
- `aetherdora/nexus/` (`schemas.py`, `manager.py`, `engine.py`) and `routes/sync.py` (`/api/v1/sync/*` + authenticated WS `/api/v1/sync/ws`).
- Migration `0003_nexus_sync_tables.py` adding `sync_subscriptions`, `sync_records`, `sync_operations`, `sync_cursors`, `sync_conflicts`, and `sync_history`.
- Live revocation disconnect hook inside `DELETE /api/v1/devices/{id}`.
- Windows Desktop persistent offline queue (`aetherdora-desktop/sync_client.py`) and Mobile offline queue (`aetherdora-mobile/src/sync/offlineQueue.ts`).
- NEXUS SYNC live dashboard inside built-in Command Center UI and `aetherdora-web/src/components/NexusSyncPanel.tsx`.
- Automated test suites (`test_phase4_nexus_sync.py`, `test_sync_client.py`) and all 8 `docs/NEXUS_*.md` documents.

## [0.3.0] — 2026-12-26 (Phase 3: Mobile Application Foundation)

### Added
- `aetherdora-mobile`: Complete React Native + Expo SDK 52 + TypeScript + Expo Router app aligned with the obsidian cyber-shield/core mockup (`welcome`, `login`, `register`, `forgot-password`, `home`, `ai-core`, `modules`, `notifications`, `devices`, `profile`, `security`, `settings`, `about`).
- Hardware-backed `expo-secure-store` token storage, privacy-safe random app UUID (`expo-crypto`), Remember Me persistence toggle, single-flight `/auth/refresh` mutex, `AbortController` timeouts, NetInfo offline banner, Expo Notifications permission flow, and EN/HI/MR i18n.
- Pillow-generated dark futuristic artwork: `assets/welcome-hero.png` and `assets/auth-shield.png`.
- Backend Phase 3 additions (`0002_mobile_device_fields`): `app_version`, `push_token`, `push_provider` on `registered_devices`, fingerprint-based device deduplication on register/login, `POST /api/v1/devices/{id}/heartbeat`, `POST /api/v1/devices/{id}/push-token`, and cascading session revocation on `DELETE /api/v1/devices/{id}`.
- Jest + RNTL specs (`aetherdora-mobile/__tests__/`) and backend tests (`aetherdora-api/tests/test_phase3_mobile_backend.py`).
- All 6 mobile docs (`README.md`, `MOBILE_ARCHITECTURE.md`, `MOBILE_API_CONTRACT.md`, `MOBILE_SECURITY.md`, `MOBILE_TESTING.md`, `MOBILE_BUILD_GUIDE.md`).

## [0.2.0] — 2026-12-26 (Phase 2: Identity + Database)

### Added
- `security.py`: Argon2id password hashing (`argon2-cffi`), zero-dependency RFC 7519 HS256 JWT service, SHA-256-hashed opaque refresh tokens, sliding-window login rate limiter (`429` with `Retry-After`), password strength validation.
- `db.py` & `db_models.py`: SQLAlchemy 2.x database layer (SQLite WAL default + PostgreSQL pool support), real `SELECT 1` health checks, `backup_sqlite()` hot backup helper, and all 8 entities (`users`, `user_profiles`, `user_settings`, `registered_devices`, `sessions`, `authentication_records`, `module_configurations`, `audit_logs`) plus `schema_migrations`.
- Alembic migration setup: `alembic.ini`, `alembic/env.py`, `alembic/versions/0001_phase2_identity_foundation.py`.
- Phase 2 API routes: `/api/v1/auth/*` (register, login, refresh rotation + replay detection, logout, logout-all, change-password, non-enumerating recovery request), `/api/v1/users/me/*`, `/api/v1/devices/*`, `/api/v1/security/*` (sessions, audit logs, admin RBAC endpoint).
- Futuristic Sign In / Register / Profile / Devices / Sessions / Audit Log UI in both `aetherdora-web` (`IdentityPanel.tsx`) and the built-in Command Center UI.
- Comprehensive Phase 2 test suite (`aetherdora-api/tests/test_auth_db.py`) verifying Argon2, expired tokens, replay detection, rate limiting, logout invalidation, password change revocation, multi-user isolation, RBAC, and SQLite backup.

### Fixed
- Propagated `AetherdoraError.headers` (including `Retry-After` on HTTP `429`) through centralized exception handlers.
- Closed SQLite backup handles explicitly with `contextlib.closing` to avoid Windows file locks.

## [0.1.0] — 2026-12-26 (Phase 1: Foundation + Futuristic Dashboard)

### Added
- `aetherdora-api`: FastAPI backend with `AetherdoraSettings`, `initialize_aetherdora()`, structured JSON logging, correlation ID middleware, CORS, centralized error handlers.
- Real host telemetry via `psutil` (`GET /api/v1/health`, `GET /api/v1/system/info`, `WS /api/v1/ws/telemetry`).
- Central `CapabilityRegistry` registering all 16 ecosystem modules with truthful availability statuses (`GET /api/v1/capabilities`).
- Genuine 7-state `AIStateManager` (`idle`, `listening`, `thinking`, `speaking`, `executing`, `offline`, `error`) with transition history (`GET/POST /api/v1/state`).
- Truthful chat stub (`POST /api/v1/chat`) returning HTTP `503` indicating no AI provider is connected.
- Self-contained fallback Command Center UI served at `/` when `aetherdora-web/dist` is not built.
- `aetherdora-web`: React + TypeScript + Vite futuristic dashboard with `AetherCore`, design system tokens, 16-module navigation, telemetry panel, capability grid, honest chat panel, and Vitest tests.
- `aetherdora-desktop`: Windows launcher with single-instance lock, backend subprocess startup, `/api/v1/health` polling, browser launch, optional `pystray` tray integration, graceful shutdown, and Pillow icon generator.
- `aetherdora-mobile`: Phase 3 blueprint documentation.
- Docker (`Dockerfile`, `docker-compose.yml`), `.env.example`, `start-dev.ps1`, `start-dev.sh`, and full documentation suite (`README.md`, `ARCHITECTURE.md`, `ROADMAP.md`, `MIGRATION.md`, `SECURITY.md`, `CONTRIBUTING.md`).
- Automated test suites for backend (`aetherdora-api/tests/test_api.py`) and desktop launcher (`aetherdora-desktop/tests/test_launcher.py`).

### Notes
- Greenfield build created because `VELDORA_ULTRA_PRO_PHASE1.zip` and `VELDORA_phase1.zip` were not accessible during initial setup. See `MIGRATION.md`.
- Node.js and Docker were not installed in the build environment; frontend build/Vitest and Docker image build are ready to run once those tools are available.
