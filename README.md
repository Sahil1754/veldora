# AETHERDORA — THE GOD OF AI

> **THE INTELLIGENCE BEYOND LIMITS.**
> *ONE MIND • ALL DEVICES • INFINITE POSSIBILITIES.*
>
> **Core Promise:** *"Your intelligence. Your devices. Your control."*

**Current Status:** **Phase 2 — Identity + Database (`v0.2.0`)**

AETHERDORA is a modular, privacy-first personal AI operating ecosystem. Phase 1 establishes the real, verified core platform: a FastAPI backend reporting genuine host metrics, a central Capability Registry with truthful module statuses, a React + TypeScript + Vite dashboard, a self-contained fallback Command Center UI served directly by the backend, a Windows desktop launcher with system tray support, Docker configuration, and automated tests.

> **Honesty Notice:** *"THE GOD OF AI"* is a brand identity, not a claim of omniscience, consciousness, or unlimited capability. AI providers, database authentication, voice, mobile, sync, automation, memory, research, astrology, space explorer, and future-lab modules are **not yet active** in Phase 1 and are truthfully marked as `planned` or `disconnected`.

---

## Quick Start (One Command)

### Windows (PowerShell)
```powershell
.\start-dev.ps1
```
Starts the AETHERDORA backend on `http://127.0.0.1:8000` (serves the built-in Command Center UI automatically when `aetherdora-web/dist` is absent, or the built React SPA when present).

### Desktop Launcher (Windows)
```powershell
python aetherdora-desktop\launcher.py
```
Features single-instance lock, backend startup, real `/api/v1/health` readiness polling, browser launch, optional `pystray` system tray integration, and graceful shutdown.

### Docker Compose
```bash
docker compose up --build
```

### React + TypeScript + Vite Frontend (requires Node.js 20+)
```bash
cd aetherdora-web
npm install
npm run dev
```

---

## API Endpoints (`/api/v1`)

| Method | Path | Description |
|--------|------|-------------|
| `GET` | `/api/v1/health` | Real runtime health, app name, version, environment, uptime |
| `GET` | `/api/v1/system/info` | Real host OS, CPU, RAM, disk, Python version, process stats via `psutil` |
| `GET` | `/api/v1/capabilities` | Central Capability Registry for all 16 ecosystem modules + system statuses |
| `GET` | `/api/v1/capabilities/{module_id}` | Single module status and metadata |
| `GET` | `/api/v1/state` | Current genuine runtime AI state + history |
| `POST` | `/api/v1/state` | Transition runtime state (`idle`, `listening`, `thinking`, `speaking`, `executing`, `offline`, `error`) |
| `POST` | `/api/v1/chat` | Truthfully returns HTTP `503` (`AI provider not connected`) until Phase 5 |
| `WS` | `/api/v1/ws/telemetry` | Live JSON stream of real system metrics and runtime state |

Interactive OpenAPI docs are available at `http://127.0.0.1:8000/docs`.

---

## Project Structure

```
AETHERDORA/
├── aetherdora-api/       # FastAPI backend (`aetherdora` Python package) + tests
├── aetherdora-web/       # React + TypeScript + Vite frontend + Vitest tests
├── aetherdora-desktop/   # Windows desktop launcher, icon generator, tray + tests
├── aetherdora-mobile/    # Phase 3 mobile foundation blueprint (not yet implemented)
├── Dockerfile            # Multi-stage container build (supports optional web dist)
├── docker-compose.yml    # Local container orchestration
├── start-dev.ps1         # One-command Windows startup
├── start-dev.sh          # One-command POSIX startup
├── .env.example          # Environment template (`AETHERDORA_` prefix)
└── docs (*.md)           # Architecture, Roadmap, Migration, Security, Contributing, Changelog
```

---

## Running Tests

```powershell
# Backend tests (unittest / pytest compatible)
python -m unittest discover -s aetherdora-api/tests -v

# Desktop launcher tests
python -m unittest discover -s aetherdora-desktop/tests -v

# Frontend tests (requires Node.js 20+)
cd aetherdora-web && npm test
```

---

## Documentation

- [DEPLOY.md](DEPLOY.md) — Windows `.bat` launchers, free shareable HTTPS URL, free permanent domain, and Google Search Console setup
- [ARCHITECTURE.md](ARCHITECTURE.md) — System design, package layout, and technology rationale
- [ROADMAP.md](ROADMAP.md) — Exact 10-phase development roadmap and current completion matrix
- [MIGRATION.md](MIGRATION.md) — VELDORA → AETHERDORA rebrand and migration guide
- [SECURITY.md](SECURITY.md) — Privacy-first rules, secret handling, and reporting
- [CONTRIBUTING.md](CONTRIBUTING.md) — Engineering workflow and code quality standards
- [CHANGELOG.md](CHANGELOG.md) — Version history
