# Architecture

The foundation builds one native `netstandard2.1` assembly against the local game. `ModEntry` owns the native lifecycle. Its only current responsibility is reporting that assets loaded, using the active locale. No runtime library from another project is required.

| Location | Responsibility |
|---|---|
| `src/ProbablyBetter/` | Native entry point and future feature modules |
| `mod/` | Manifest and original mod assets, including EN and RU localization |
| `scripts/` | PowerShell build and source validation entry points |
| `tools/VerifyPackage/` | Developer-only offline scanner host, excluded from the mod package |
| `artifacts/` | Ignored build output and staged package |

## Module boundaries

Add a folder for a module when it gains behavior. A module owns its native subscriptions or patches, UI surface, and write paths. Keep game-facing adapters at the module boundary and write rules and calculations as testable C# where they have no game dependency. Introduce shared code when a second use establishes a genuine common contract.

Modules own their configuration entries and refresh behavior. Prefer independent toggles for substantial features and use the native configuration panel. Resolve labels and tooltips lazily from the locale. When disabled, a feature stops taking actions, collecting new records, and exposing controls. Existing records remain available for re-enable. Any registered patch that remains until restart must return before affecting gameplay. Remove handlers and close owned UI during teardown.

The dashboard will compose read models from enabled modules. Modules must remain usable from their native entry points. Use `CustomUIManager` widgets and game layers where suitable, namespace window IDs, and check keyboard focus and layout against vanilla windows.

## Run state contract

Keep stable mod and module IDs and use the native per-run mod data store for authoritative save-specific state. Each module with structured data owns a small payload and an explicit schema version. Configuration stays in native `ModConfig`, which is shared across runs. Keep no authoritative state in static caches.

Load empty profiles for missing data. Upgrade supported schemas in memory, validate the migrated object, and write it atomically under one module key at the next safe mutation or save boundary. On corrupt or unsupported newer versions, preserve the original payload, disable writes for the affected module in that run, and surface a diagnostic. Invalidate per-run caches on transitions and test save-slot switching, rollback, and mod removal. Bound ledger history and defer large-history storage design until measurements justify it.

## Integration and performance

Keep observation out of high-frequency paths where hooks are available. Refresh UI snapshots when inputs change, bound inventory walks and history retention, and avoid per-frame scans. Use owned event handlers and bounded game-thread work. Preserve vanilla validation and execution paths for gameplay actions. See [technical findings](API_NOTES.md) and [the verification matrix](TESTING.md).
