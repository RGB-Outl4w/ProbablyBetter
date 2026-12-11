# Probably Better development instructions

## Session workflow

1. Read [STATUS.md](STATUS.md), [ROADMAP.md](ROADMAP.md), and the relevant technical docs at the start of each session. Run `git status --short --branch` before editing. Preserve existing work.
2. Verify the installed game version when changing an integration. Use the installed assemblies and pinned official documentation in [API notes](docs/API_NOTES.md) as read-only references. Keep development output inside this checkout.
3. Keep changes scoped to the current milestone. Prefer documented native APIs. For any proposed Harmony patch, record the exact target, purpose, why the API is insufficient, ownership, failure path, and compatibility tests before shipping it. Follow the game scanner's rules.
4. Validate the affected behavior using [TESTING.md](docs/TESTING.md). Record implementation, compilation, automated checks, game scanner results, and in-game results independently.
5. At the end of meaningful work, update [STATUS.md](STATUS.md) with evidence, blockers, and the next actionable task. Update [ROADMAP.md](ROADMAP.md), the affected technical notes, and [CHANGELOG.md](CHANGELOG.md) where applicable.

## Conventions

- Keep features independently configurable and reversible. Classify them as Quality of Life, Earned Convenience, or Gameplay Assistance. Default gameplay assistance to off and disclose what it reveals or bypasses.
- Keep run state namespaced and versioned. Test missing, legacy, malformed, and future data. Use EN and RU locale files for player-facing strings.
- Keep game references machine-local. Review staged paths, contents, author, and committer before public pushes. Use repo-local Git identity with a GitHub-provided noreply address. Never commit game binaries or extracted assets, saves, private logs, credentials, or workstation paths.
- Keep main buildable. Use short feature branches after initialization and keep each change small enough to validate in isolation. Leave releases and Workshop publishing to an explicitly authorized release task.
