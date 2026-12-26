# Migration Guide: VELDORA → AETHERDORA

## Initial Build Audit Note

During the initial Phase 1 setup on `2026-12-26`, neither an existing `VELDORA` repository nor the referenced archives (`VELDORA_ULTRA_PRO_PHASE1.zip` and `VELDORA_phase1.zip`) were accessible in the workspace or upload directory. Accordingly, AETHERDORA `v0.1.0` was created as a clean greenfield Phase 1 foundation inside `AETHERDORA/`.

When you supply the legacy archives, follow the procedure below to audit, compare, and port any reusable code without losing working functionality.

## Naming & Identifier Mapping

| Concept | Legacy (`VELDORA`) | Current (`AETHERDORA`) |
|---------|-------------------|------------------------|
| Product Name | `VELDORA` | `AETHERDORA` |
| Repository | `veldora*` | `aetherdora-ai-os` |
| Root Directory | `VELDORA` | `AETHERDORA` |
| Python Package | `veldora` | `aetherdora` |
| Backend Service | `veldora-api` | `aetherdora-api` |
| Web Frontend | `veldora-web` | `aetherdora-web` |
| Desktop Launcher | `veldora-desktop` | `aetherdora-desktop` |
| Mobile Foundation | `veldora-mobile` | `aetherdora-mobile` |
| Database | `veldora_db` | `aetherdora_db` |
| Docker Project | `veldora` | `aetherdora` |
| API Prefix | `/api/v1` (or legacy root) | `/api/v1` |
| Env Prefix | `VELDORA_` | `AETHERDORA_` |
| Settings Class | `VeldoraSettings` (if present) | `AetherdoraSettings` |
| App Factory | `initialize_veldora()` (if present) | `initialize_aetherdora()` |

## Environment Variable Migration

| Legacy Variable | New Variable | Default |
|-----------------|-------------|---------|
| `VELDORA_APP_NAME` | `AETHERDORA_APP_NAME` | `AETHERDORA` |
| `VELDORA_VERSION` | `AETHERDORA_VERSION` | `0.1.0` |
| `VELDORA_HOST` | `AETHERDORA_HOST` | `127.0.0.1` |
| `VELDORA_PORT` | `AETHERDORA_PORT` | `8000` |
| `VELDORA_LOG_LEVEL` | `AETHERDORA_LOG_LEVEL` | `INFO` |
| `VELDORA_DATABASE_URL` | `AETHERDORA_DATABASE_URL` | `sqlite:///./aetherdora_db.sqlite3` |

## Legacy Archive Comparison & Porting Checklist

When both archives are placed in a workspace folder:
1. Extract each archive into a separate temporary inspection directory (`_audit/ultra_pro`, `_audit/phase1`).
2. Compare directory trees and file SHA-256 hashes to detect duplicates and conflicts.
3. Search case-insensitively for `veldora` across code, configs, UI text, assets, and docs.
4. Preserve working modules and tests; move reusable logic into `aetherdora-api/src/aetherdora/`, `aetherdora-web/src/`, or `aetherdora-desktop/`.
5. Check dependencies for conflicts or security advisories before adding to `requirements.txt` or `package.json`.
6. Run the full test suite after each incremental port.
7. Remove temporary `_audit/` directories after verifying nothing needed was left behind.
