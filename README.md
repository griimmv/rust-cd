# rust-cd

GitHub template repository with a ready-to-go CI/CD pipeline for Rust projects.

## How to use

1. Click **"Use this template"** on GitHub to create a new repo
2. Replace the placeholder `your-app-name` in `.github/workflows/release.yml` (the `BINARY_NAME` env var) with your crate's binary name
3. Make sure the Dockerfile `BINARY_NAME` build arg matches (defaults to the same value)
4. Push a tag `v1.0.0` to trigger a release

Your new project ships with:

- **CI** — `cargo check`, `cargo test`, `cargo clippy -- -D warnings`, and `cargo fmt --check` on every push/PR
- **Release** — on a `v*` tag: version bump, changelog, cross-platform binaries, Docker image, GitHub Release

## CI

Runs on every push and pull request. Four parallel jobs:

| Job | Command | Purpose |
|---|---|---|
| `check` | `cargo check` | Fast compile check |
| `test` | `cargo test` | Run tests |
| `clippy` | `cargo clippy -- -D warnings` | Lint, deny warnings |
| `fmt` | `cargo fmt --check` | Enforce formatting |

## Release

Triggered by pushing a tag (`v1.0.0`). Four sequential jobs:

| Job | Depends On | Purpose |
|---|---|---|
| `version` | — | Extract version from tag, bump `Cargo.toml`, generate `CHANGELOG.md` |
| `binaries` | version | Cross-compile for linux/macos/windows, upload artifacts |
| `docker` | version | Build and push image to `ghcr.io/<repo>` |
| `github-release` | all | Create GitHub Release with binaries + changelog |

## Things to customize

| File | What to change |
|---|---|
| `.github/workflows/release.yml` | `BINARY_NAME` env var |
| `Dockerfile` | `BINARY_NAME` build arg, base image, exposed port |
| `cliff.toml` | Changelog categories and commit parsers |
| `.github/workflows/ci.yml` | Remove the `fmt` job if you don't use rustfmt |

## Security notes

- All checkout steps use `persist-credentials: false`
- Every job declares explicit read-only `permissions` unless it needs more
- Action versions are pinned to major versions compatible with Node.js 24
