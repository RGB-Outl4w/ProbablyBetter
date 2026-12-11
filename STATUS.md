# Project status

Updated 2026-12-11. Current development version is **0.1.0**.

| Area | State | Evidence |
|---|---|---|
| Reference environment | Verified | Windows Steam build 27316719, game 101-Rev5 (1.0.1.5), Unity 2021.3.45f2. See [API notes](docs/API_NOTES.md). |
| Native bootstrap and EN/RU assets | Implemented | Minimal `IMod` entry, locale loading callback, manifest with empty capabilities and prerequisites. |
| Compilation | Passed | Debug and Release compiled with .NET SDK 10.0.400, zero warnings and errors. |
| Automated validation | Passed | Manifest, version, capabilities, locale parity, four-file staging layout, and one constructible native entry point. Source checks passed in [GitHub Actions](https://github.com/RGB-Outl4w/ProbablyBetter/actions/runs/48857511658). |
| Security validation | Passed offline | The installed game's scanner checked nine methods in each build, with zero detected capabilities or hard flags. Unity activation and the in-game console scan are pending. |
| Public source repository | Published | Main is on [GitHub](https://github.com/RGB-Outl4w/ProbablyBetter) with the reviewed nickname and noreply commit identity. |
| Actual in-game behavior | Pending | Activation, restart, locale output, and disable smoke test require a disposable game environment. |
| Gameplay, config and persistence | Planned | No gameplay patches, settings, or save writes in the foundation. |

## Active work and blockers

- The game installation is a read-only reference in this workspace. See the [smoke test](docs/TESTING.md) for running the package in a development installation with a disposable save.
- The diagnostic appraisal event occurs before acceptance, and the game hook list has no dedicated completion hook. Manual input provenance and third-party assist detection still need validation. Bulk automation stays gated on a safe vanilla dialog lifecycle.
- A source license decision is pending owner approval. See [licensing options](docs/DECISIONS.md#licensing-and-distribution).

## Next development task

Run the foundation smoke test, then trace one manual grade-1 appraisal from the submit control through the accepted branch on a disposable save. Establish where to distinguish manual input, direct calls, and assisted prefill before adding per-type save-backed counts.
