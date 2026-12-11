# Testing

## Automated and offline checks

```powershell
./scripts/Validate-Source.ps1
./scripts/Build.ps1 -GameDirectory '<Probably Stolen installation folder>'
```

The source command requires PowerShell 7 and no game files. GitHub Actions runs it on pushes and pull requests. The build command requires the SDK in `global.json`, uses the provided game directory as a reference, treats warnings as errors, and stages just the DLL, manifest, and two locale files. Verify a fresh and repeated build, and confirm the staged folder contains those four files. Debug output is available via `-Configuration Debug`.

The offline verifier calls the installed game's `ModScanner.Scan` against the staged package, using the installed Managed assemblies as the reference set. It runs outside Unity and does not initialize the loader, trust records, or remote list. Use the normal in-game activation check and console scan as separate gates.

Before any public push, review `git diff --cached --check`, the staged files, and both effective identities. Review the commit itself by running `git show --stat --format=fuller HEAD`. Check for secrets, external binaries, saved data, absolute paths, and assets that belong to other creators. Install the optional repo hook on new clones with `git config --local core.hooksPath .githooks` after reviewing it.

## In-game foundation smoke test

1. Use a disposable development installation/profile or backups of local saves. Copy only the staged mod folder as described in the [README](../README.md). Preserve any existing mod folder by moving it aside before copying.
2. Verify the Mods menu shows Probably Better, version 0.1.0, compatible game version, and no requested capabilities or prerequisites. Activate normally and restart.
3. Use the official developer console to run `mod-scan probably_better`. Verify zero undeclared or retired capabilities and hard flags. Capture only a redacted result outside public source.
4. Start once in English and once in Russian. Check for one startup message in each language after assets load. Open a disposable save and a second run. Confirm ordinary menus and save/load still work.
5. Disable the mod, restart, and confirm there is no startup message. Load the disposable save again. Record activation, console scan, and runtime outcome independently.

## Feature acceptance scenarios

| Area | Scenarios to reproduce |
|---|---|
| Mastery tracking | Submit 19 accepted manually entered grade-1 estimates for type A, a refused estimate, and an assisted grade-1. Confirm A remains at 19 and type B at 0. Submit A's 20th eligible estimate and verify A only. Test grade boundary rounding, reused UI, and customer walkouts. |
| Mastery automation | Use an unlocked type against a valid current customer. Compare fee, receipt, rank progress, dialogue, item consumption, and cash to a manual estimate with the same exact value. Verify no mastery credit. Repeat below threshold, at blocked rank, with a stale item, and with automation disabled. For bulk, change customer midway and verify accurate partial totals and no extra actions. |
| Modded type and assistance | Register a test type through the native API and verify its own progress, rank, removal, and reactivation. Check replacement or ambiguous matches and an estimate-fill mod. Uncertain provenance must earn no credit. |
| Config and persistence | Change options in both locales. Save and reload A, start B, return to A, and load an earlier A checkpoint. Test disable/re-enable, missing payload, supported older payload, invalid data, and an unknown future schema without overwriting it. |
| Ledger and storage | Reconcile purchases, split stacks, partial sales, barter, and refunds. Search nested, full, locked, inaccessible, and parked storage, including Hidden Stash. Verify failed moves preserve items and counts. |
| Production and UI | Compare pre-sleep checks against actual overnight outcomes. Verify missing resources, low energy, and full output. Check Escape, focus, hotkey rebinding, localized text fit, repeated opening, and another mod on the same UI surface. |
| Release | Verify clean install, upgrade, removal, version mismatch and tested mod order. Time representative large saves and report UI latency, bounded history size, and allocations if relevant. Repeat the scanner and disabled-module baseline after a game update. |
