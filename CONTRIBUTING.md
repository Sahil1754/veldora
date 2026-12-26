# Contributing to AETHERDORA

## Engineering Workflow

1. **Inspect** the existing modules, schemas, and tests before changing code.
2. **Plan** objectives, files affected, risks, and acceptance criteria.
3. **Implement** cleanly with type hints, Pydantic validation, explicit error handling, and zero hardcoded secrets.
4. **Test** backend (`unittest`/`pytest`), desktop launcher tests, and frontend (`vitest`) where runtimes are available.
5. **Report** honestly: never claim an untested runtime, build, or future phase is verified.

## Conventions

- Python: 3.11+ (tested on 3.12), PEP 8, type annotations, `aetherdora` package under `aetherdora-api/src/aetherdora/`.
- Frontend: TypeScript strict mode, modular React components under `aetherdora-web/src/components/`.
- Env prefix: `AETHERDORA_`.
- API prefix: `/api/v1`.
