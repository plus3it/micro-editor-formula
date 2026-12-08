# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs and configures the Micro Editor on Windows. The `micro-editor` state includes `micro-editor.package` and `micro-editor.config`. `micro-editor.clean` includes `micro-editor.config.clean` and `micro-editor.package.clean`. On Windows, the package state downloads a `.zip` archive from `pkg:download_uri`, with optional `pkg:download_sig` verification, and extracts it into `config:install_root`. The config state adds `install_root` to the system path, sets `MICRO_TRUECOLOR`, creates shortcuts, writes `settings.json` and a custom colorscheme to `C:\Users\Default\.config\micro`, and registers file associations for `config:file_associations`. It registers the Explorer context menu when `config:enable_context_menu` is true. All keys sit under `micro-editor:lookup`. `test.yml` tests the `micro-editor` state on `windows-2022` and `windows-2025`.

### Formula-specific files

- `micro-editor/files/default/settings.json.jinja`: the only template the states use. `config/win_file.sls` deploys it as the Default user's `settings.json`.
- `docs/images/`: screenshots that `README.md` embeds.
- `tests/pillar/test-micro-editor/init.sls` and `top.sls`: both files are empty, so the test run uses only the parameter defaults.

### Deviations from the salt-formula profile

- The formula is Windows-only. `test.yml` calls only `test-salt-windows.yml`. On other kernels, `package/install.sls`, `package/clean.sls`, `config/file.sls`, and `config/clean.sls` show a `test.show_notification` state and include nothing.
- `micro-editor/parameters/` holds only `defaults.yaml` and `os_family/Windows.yaml`.
