# AETHERDORA Architecture

## Design Principles

1. **Modular Monorepo, Independent Clients** — Shared `/api/v1` REST + WebSocket contract serves web, desktop, and future mobile clients.
2. **Truthful Runtime State** — Every metric, health check, AI state, and module status reflects actual runtime data. No simulated metrics or fake AI replies.
3. **Privacy & Control First** — Local-first defaults (`127.0.0.1`), explicit CORS origins, no hardcoded secrets, least-privilege design.
4. **Progressive Activation** — All 16 modules are registered in the central Capability Registry from Phase 1 with honest statuses; implementation activates phase-by-phase.

## Layer Breakdown

### 1. Backend (`aetherdora-api` / package `aetherdora`)
- **Framework:** FastAPI + Uvicorn (async-ready, native Pydantic v2 validation, OpenAPI generation, WebSocket support).
- **Configuration:** `AetherdoraSettings` using `pydantic-settings` with `AETHERDORA_` prefix, `.env` loading, and strict startup validation.
- **Initialization:** `initialize_aetherdora(settings)` configures structured JSON logging, validates configuration, initializes the `AIStateManager`, initializes the `CapabilityRegistry`, attaches middleware (correlation IDs + CORS), registers centralized exception handlers, mounts `/api/v1` routers, and serves frontend static assets.
- **Telemetry:** Uses `psutil` for real host CPU usage, core counts, RAM total/used/percent, disk total/used/percent, host boot time, process uptime, and memory RSS.
- **Fallback Web UI:** Serves `aetherdora-web/dist` automatically when built; otherwise serves `aetherdora/static/index.html` — a self-contained futuristic Command Center with zero Node.js build requirement for immediate Windows verification.

### 2. Frontend (`aetherdora-web`)
- **Stack:** React 18 + TypeScript + Vite + Vitest + React Testing Library.
- **Design System:** Obsidian (`#080B14`), Quantum Blue (`#176BFF`), Cosmic Violet (`#8855FF`), Neural Cyan (`#00D9E8`), Card (`#111827`), Border (`#273449`), Imperial Gold (`#D4AF37`), Space Grotesk / Inter / JetBrains Mono.
- **Core Components:** `AetherCore` (animated SVG energy core + 3 orbital rings representing desktop/web/mobile + geometric A + 7 runtime states), `Sidebar` (16 modules with honest status dots), `TelemetryPanel`, `CapabilityGrid`, `ChatPanel` (explicitly showing "AI provider not connected").

### 3. Desktop (`aetherdora-desktop`)
- **Launcher:** Python desktop manager (`AetherdoraDesktopLauncher`) handling single-instance locking, backend subprocess lifecycle, `/api/v1/health` polling, dashboard browser launch, graceful SIGTERM/terminate shutdown, and optional `pystray` system tray menu.
- **Branding Assets:** `icon_generator.py` uses Pillow to generate both color and monochrome Aether Core `.png`/`.ico` icons.

### 4. Mobile (`aetherdora-mobile`)
- Planned for Phase 3 (Android + iOS-compatible foundation). Not implemented in Phase 1.

## AI Runtime States (Genuine)

`idle` | `listening` | `thinking` | `speaking` | `executing` | `offline` | `error`

States are managed server-side by `AIStateManager` with timestamps and transition reasons. Phase 1 initializes to `idle` and switches to `offline` on client disconnect or `error` on runtime faults.

## Capability Registry Statuses

`available` | `connected` | `disconnected` | `disabled` | `experimental` | `planned` | `unavailable` | `error`

Distinguishes application status, internet status (never faked as connected without probing), local AI, cloud AI, database, device sync, and all 16 ecosystem modules.
