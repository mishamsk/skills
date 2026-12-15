---
name: python-tool-bootstrap
description: Set up the environment and project configuration for a new installable Python CLI or personal development tool with uv, Python 3.14, rich-click, Ruff, ty, pytest, and just.
---

# Python Tool Bootstrap

Use this once at project creation. Leave uv's generated package and entry point untouched. Stop after verifying the environment. Implementation, tests, and manual smoke checks come later.

For single-file scripts or libraries, use the `uv` skill's inline-script or `uv init --lib` workflow.

## Initialize the project

Use the `uv` skill. Substitute the project name, or use `.` and skip `cd` in the target directory.

```bash
uv init --python 3.14 --no-workspace --author-from none example-tool
cd example-tool
```

Keep standalone tools outside enclosing uv workspaces or in their exclusions. `--no-workspace` only affects initialization. For an intentional workspace member, omit the flag and follow the workspace conventions.

Use the `mise` skill to select the latest Python 3.14 patch. Run `mise use --path mise.toml python@3.14` to keep the setting local. Add the following to `mise.toml` so a stale shell export cannot override the interpreter.

```toml
[env]
UV_PYTHON = { value = "{{ tools.python.path }}", tools = true }
```

Use `mise x -- uv` for subsequent commands. Without mise, run `uv python install --upgrade 3.14`, export `UV_PYTHON=3.14` for the session, and use plain `uv` throughout, including in the Justfile.

## Configure the environment

1. Resolve current dependencies with `mise x -- uv add rich-click` and `mise x -- uv add --dev ruff ty pytest`. Keep Python dependencies in `pyproject.toml` and retain `uv.lock`.
2. Merge [assets/pyproject.toml](assets/pyproject.toml) into the generated file. Take the `[tool.*]` settings from the asset. Keep uv's project metadata, entry point, build system including its version bounds, dependency versions, and any additional generated settings. Confirm `requires-python = ">=3.14"` and `.python-version` contains `3.14`.
3. Copy [assets/Justfile](assets/Justfile) and [assets/AGENTS.md.template](assets/AGENTS.md.template) to the project root as `Justfile` and `AGENTS.md`. Merge into any existing files to preserve local instructions and recipes.
4. If the project warrants pre-commit checks, add `prek` through mise and configure a hook to run `just check`.

Run `just setup` and confirm Python 3.14.x, then run `just check`. Leave `just test` for when the project has tests.
