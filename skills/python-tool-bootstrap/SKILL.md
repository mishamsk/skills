---
name: python-tool-bootstrap
description: "Use when starting or bootstrapping a new Python CLI, tool, or package: uv-generated project on Python 3.14 with rich-click, strict ruff + ty, and end-to-end pytest."
---

# Python Tool Bootstrap

## Goal

A new installable Python CLI that is fully typed, lint-clean, and covered by end-to-end happy-path tests from the first commit. Build on the `uv` skill (project and dependency commands) and the `mise` skill (Python and uv versions); do not repeat them here.

## Constraints

- Let `uv init` generate the layout, `[build-system]`, and entry point. Never hand-write `pyproject.toml` or copy a `uv_build` version range.
- Target Python 3.14 (`requires-python = ">=3.14"`, `.python-version` = `3.14`). No upper bound.
- Never pin versions from this skill: resolve the latest at bootstrap time with `uv add`; `uv.lock` records exact versions. Commit `uv.lock`.
- Type every parameter and return value in source, tests, and scripts. No `Any` unless unavoidable, no untyped code, no `from __future__ import annotations`.
- Keep suppressions (`# noqa`, `# ty: ignore`) rare, rule-specific, and justified in a comment.
- For a single-file utility use the `uv` skill's inline-script workflow instead. For an existing project, inspect what exists and add only the missing conventions.

## Steps

1. Ensure a current uv and the latest 3.14 patch: via mise when the machine or repo uses it (see `mise` skill), otherwise `uv python install 3.14`.
2. Initialize (substitute the real name; use `.` to initialize the current directory):

   ```bash
   uv init --app --package --build-backend uv --python 3.14 \
       --no-workspace --author-from none example-tool
   cd example-tool
   uv add rich-click
   uv add --dev ruff ty pytest
   ```

   Drop `--no-workspace` only when the project should join an enclosing uv workspace.
3. Append the quality config below to `pyproject.toml` unchanged.
4. Wire the CLI: put a `rich_click` command in `src/<package>/cli.py` and point the generated `[project.scripts]` entry at `<package>.cli:main`. Keep `__init__.py` minimal. Keep parsing and output at the command boundary; move real logic into separate modules once it has substance.

   ```python
   import rich_click as click


   @click.command()
   @click.argument("name")
   def main(name: str) -> None:
       """Greet NAME."""
       click.echo(f"Hello, {name}!")
   ```

5. Add end-to-end happy-path tests in `tests/`: run the installed console command with `subprocess.run([...], capture_output=True, text=True, check=True)` and assert on stdout or the produced side effect. One test per user-facing command or major flow; add regression cases only for concrete bugs.
6. Verify, all must pass:

   ```bash
   uv sync --locked
   uv run ruff format --check .
   uv run ruff check .
   uv run ty check
   uv run pytest
   uv build
   ```

7. Smoke manually: `uv run example-tool --help`, then one realistic happy-path invocation; check the output reads right.
8. Document the usage command and the check commands in `README.md` (replace the generated placeholder description too).

## Quality config

```toml
[tool.ruff.lint]
select = ["E4", "E7", "E9", "F", "I", "UP", "B", "SIM", "RUF", "ANN", "TID251"]

[tool.ruff.lint.flake8-tidy-imports.banned-api]
"__future__.annotations".msg = "Python 3.14 defers annotations natively."

[tool.ty.rules]
all = "error"

[tool.pytest]
testpaths = ["tests"]
strict = true
```

Ruff infers the target version from `requires-python`. If a newly resolved ruff or ty version reports new diagnostics, fix the code rather than loosening the config.

## Upgrading later

Upgrade tools deliberately (`uv lock --upgrade-package ruff --upgrade-package ty`), then rerun step 6.
