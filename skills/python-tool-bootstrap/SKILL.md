---
name: python-tool-bootstrap
description: "Use when bootstrapping a new installable Python CLI or tool: uv-generated project on Python 3.14 with rich-click, strict ruff + ty, and end-to-end pytest."
---

# Python Tool Bootstrap

## Goal

A new installable Python CLI that is fully typed, lint-clean, and covered by end-to-end happy-path tests from the first commit. Build on the `uv` skill (project and dependency commands) and the `mise` skill (Python and uv versions); do not repeat them here.

## Constraints

- Let `uv init` generate the layout, `[build-system]`, and entry point. Never hand-write `pyproject.toml` or copy a `uv_build` version range.
- Target Python 3.14 (`requires-python = ">=3.14"`, `.python-version` = `3.14`). No upper bound.
- Never pin versions from this skill: resolve the latest at bootstrap time with `uv add`; `uv.lock` records exact versions. Commit `uv.lock`.
- Tool ownership: `mise.toml` manages the Python interpreter and non-Python external tools only. In `pyproject.toml`, runtime dependencies go in `[project].dependencies` and Python dev tools (ruff, ty, pytest, ...) in the uv `dev` dependency group — never in mise.
- Pre-commit: `prek` is the preferred runner, installed as a non-Python tool via `mise.toml`. Add it once CI exists, or once a missed step-8 check has already cost a fix-up commit. In an existing project (after step 2) run `mise use --path mise.toml prek` (registry: `aqua:j178/prek`), then `mise x -- prek init` (creates `prek.toml` and installs the git hook; fresh clones run `mise x -- prek install`). Hooks must be local `system` hooks that go through `mise x -- uv run --locked`; a bare `uv run` silently rebuilds the venv when `UV_PYTHON` is exported:

  ```toml
  [[repos]]
  repo = "local"
  hooks = [
      { id = "ruff-check", name = "ruff check", language = "system", pass_filenames = false, entry = "mise x -- uv run --locked ruff check ." },
      { id = "ruff-format", name = "ruff format", language = "system", pass_filenames = false, entry = "mise x -- uv run --locked ruff format --check ." },
      { id = "ty", name = "ty check", language = "system", pass_filenames = false, entry = "mise x -- uv run --locked ty check" },
  ]
  ```
- Type every parameter and return value in source, tests, and scripts. Use `Any` only when unavoidable, with a justified rule-specific suppression. No untyped code, no `from __future__ import annotations`.
- Keep suppressions rare, rule-specific, and justified, e.g. `# noqa: TID251 -- <why>` for an unavoidable `Any` import.
- Scope: single-file utilities use the `uv` skill's inline-script workflow; libraries use its `uv init --lib` workflow. For an existing project, inspect what exists and add only the missing conventions.

## Steps

1. Initialize (substitute the real name; to initialize the current directory use `.` and skip the `cd`):

   ```bash
   uv init --app --package --build-backend uv --python 3.14 \
       --no-workspace --author-from none example-tool
   cd example-tool
   ```

   A standalone project must live outside any enclosing uv workspace (or in its `exclude`); `--no-workspace` only affects init. For an intentional workspace member omit `--no-workspace` and follow the root's conventions.
2. Select the latest 3.14 patch. An exported `UV_PYTHON` silently overrides `.python-version`, so:
   - With mise (see `mise` skill): `mise use --path mise.toml python@3.14` (`--path` keeps it from rewriting a parent `mise.toml`; it resolves the newest 3.14 patch). Then pin uv's interpreter in `mise.toml` so an exported `UV_PYTHON` cannot override it: add `[env]` with `UV_PYTHON = { value = "{{ tools.python.path }}", tools = true }`. Commit `mise.toml` with the project. Agent shells keep the stale mise environment, so prefix EVERY later `uv` command in this skill, including verification and smoke steps, as `mise x -- uv ...`.
   - Without mise: `uv python install --upgrade 3.14`, then `export UV_PYTHON=3.14` for the bootstrap shell.
3. Add dependencies: `uv add rich-click`, then `uv add --dev ruff ty pytest`.
4. Append the quality config below to `pyproject.toml`. For an existing project, merge missing settings into existing tables and keep its interpreter config. `[tool.pytest]` needs pytest ≥ 9.
5. Wire the CLI: `uv init` writes `<name> = "<package>:main"` and a `main()` in `__init__.py`. Change the entry to `"<package>.cli:main"`, delete the generated `main` (leaving `__init__.py` empty or a one-line docstring), and put a `rich_click` command in `src/<package>/cli.py`. Keep parsing and output at the command boundary; move real logic into separate modules once it has substance.

   ```python
   import rich_click as click


   @click.command()
   @click.argument("name")
   def main(name: str) -> None:
       """Greet NAME."""
       click.echo(f"Hello, {name}!")
   ```

6. Add end-to-end happy-path tests in `tests/`: run the installed console command with `subprocess.run([...], capture_output=True, text=True, check=True)` and assert on stdout or the produced side effect. Run them only via `uv run pytest` (the console script is on PATH only inside the venv). One test per user-facing command or major flow; add regression cases only for concrete bugs.
7. Autofix, then format: `uv run ruff check --fix .` and `uv run ruff format .`.
8. Verify, all must pass:

   ```bash
   uv sync --locked
   uv run --locked python -V   # must print 3.14.x
   uv run ruff format --check .
   uv run ruff check .
   uv run ty check
   uv run pytest
   uv build
   ```

9. Smoke manually: `uv run example-tool --help`, then one realistic happy-path invocation; check the output reads right.
10. Document the usage and check commands in `README.md` (replace the generated placeholder description too).
11. Make the initial commit (`uv init` created the git repo unless already inside one).

## Quality config

```toml
[tool.ruff.lint]
select = ["E4", "E7", "E9", "F", "I", "UP", "B", "SIM", "RUF", "ANN", "TID251"]

[tool.ruff.lint.flake8-tidy-imports.banned-api]
"__future__.annotations".msg = "Python 3.14 defers annotations natively."
"typing.Any".msg = "Use a concrete type."
"typing_extensions.Any".msg = "Use a concrete type."

[tool.ty.rules]
all = "error"

[tool.pytest]
testpaths = ["tests"]
strict = true
```

`ANN` enforces annotations; ty checks their correctness — keep both. Ruff infers the target version from `requires-python`. If a newly resolved ruff or ty reports new diagnostics, fix the code rather than loosening the config.

## Upgrading later

Upgrade tools deliberately (`uv lock --upgrade-package ruff --upgrade-package ty`), then rerun step 8.
