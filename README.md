# Probably Better

**Work smarter. Trade better.**

Probably Better is a standalone, unofficial community mod for [Probably Stolen](https://store.steampowered.com/app/4348910/). It aims to reduce repetition while preserving gameplay depth, and to reward experience with conveniences the player has earned.

The project is at foundation stage. The current build is a native mod entry point with English and Russian startup messages. Appraisal Mastery is the first planned gameplay feature. Trade records, inventory tools, production checks, planning, and a merchant dashboard follow in the [roadmap](ROADMAP.md).

## Build and install

Use PowerShell 7, a stable .NET 10 SDK, and a local copy of Probably Stolen. The initial build targets Windows Steam version **101-Rev5** (`1.0.1.5`).

```powershell
./scripts/Build.ps1 -GameDirectory '<Probably Stolen installation folder>'
```

The command also accepts the `PROBABLY_STOLEN_DIR` environment variable. It compiles, stages, and validates the mod in `artifacts/Release/ProbablyBetter/`. For a manual development install, copy that folder into the game's `Mods/` directory, activate Probably Better from **Mods** on the title screen, and restart when prompted. Use a disposable save for development testing. The [testing guide](docs/TESTING.md) covers the startup checks.

## Development

- [Project status](STATUS.md) and [changelog](CHANGELOG.md)
- [Architecture](docs/ARCHITECTURE.md) and [API notes](docs/API_NOTES.md)
- [Compatibility](docs/COMPATIBILITY.md) and [development decisions](docs/DECISIONS.md)

No license has been selected. The project is currently distributed as source for development, pending a licensing decision and release validation.
