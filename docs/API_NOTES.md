# API notes

## Reference baseline

Verified 2026-12-11 on Windows Steam app 4348910, installed build 27316719. The executable reports Unity 2021.3.45f2. `PlayerStore.GAME_VERSION` is `1.0.1.5` and `VERSION_NUMBER` is `VERSION 101-Rev5`. The available environment includes PowerShell 7.7.0, Git 2.55, .NET SDK 10.0.400, and ILSpy CLI 11.1. The game uses Unity Mono and ships `Assembly-CSharp`, Unity UI and input modules, Harmony, DseCecil, and Newtonsoft.Json. The asset inspection covered the Unity resource and shared assets layout and Addressables under `StreamingAssets/aa`. No game assets were extracted.

The clean local official docs matched remote main at `1d0a0f8de64002b4e82985c6d708ae22564a03d5` (December 9, 2026, labeled 101-Rev3). Its “Upcoming” section predates the installed build. Confirm each claimed method in the installed assembly. [Official guide](https://github.com/dragonpan2/probably-stolen-modding/blob/1d0a0f8de64002b4e82985c6d708ae22564a03d5/ModdingGuide.md) · [API changelog](https://github.com/dragonpan2/probably-stolen-modding/blob/1d0a0f8de64002b4e82985c6d708ae22564a03d5/APIChanges.md).

## Native extension points

Signatures below were confirmed in the installed binary or in its compiled references. Runtime timing needs the tests in [TESTING.md](TESTING.md).

| Area | Installed surface and scope |
|---|---|
| Lifecycle | `IMod.Init(ModManifest)`, `OnEnable()`, and `OnDisable()`. The guide places startup at the main menu. `ModHook.OnModAssetsLoaded(LoadedMod)` supplies the manifest after asset loading. |
| Localization | `ModHelper.GetLocalized`, `Localization/en.csv`, and `Localization/ru.csv`. Native fallback order is current locale, EN, then key. Resolve lazily or after assets load. |
| Settings | `ModHelper.GetConfig`, `ModHook.OnModConfigApplied`, and `AddGameOptionKeyBind`. Native config is per mod across all saves. |
| Run state | `GetModData` and `SetModData` plus typed variants. `OnGameLoadedInit` and later load hooks, and `OnNewGameStarted`, provide lifecycle boundaries. The native store is part of the save cycle. |
| Native UI | `CustomUIManager.Window` and `CloseWindow`. Game Options can expose settings and key bindings. Tooltip hooks include `OnCreateTooltipEarly/Late`; developer tooltip variants contain information inappropriate for normal views. |
| Day and clients | `OnGoingSleepEarly/Late`, `OnHandlingNightlyServicesEarly/Late`, `OnWakingUpEarly/Late`, shutter hooks, and `OnGenerateCustomer*`. Confirm actual sleep timing before promising cancelable warnings. Customer generation is a different stage from settlement. |
| Appraisal registry | `ModHelper.AddAppraisalItem` and `RemoveAppraisalItems`; `AppraisalItemRegistry.Find(GameItem)`, `GetAll()`, `GetUnlocked(int)`. Registered definitions carry id, source, rank, and match/value callbacks. Match precedence and replaced IDs require compatibility tests. |
| Storage | `GameInventory.TryInventorySlot` family and game ownership are candidates for the inventory adapter. `HiddenStashHelper.IsInStash`, `GetParkedItems`, `ParkForSave`, and `RestoreAfterSave` confirm special location/save behavior. Read parked storage only when vanilla makes it accessible. Resolve move and lock call sites before mutating stock. |
| Production | `MachineryHelper.GetMachinePowerUsage`, `CanMachineOutput`, and recipe infrastructure in `CraftingRecipeManager` exist. Visible recipe enumeration and reliable readiness per machine still need investigation. |

## Appraisal Mastery candidates

This case requires a confirmed accepted result and manual input provenance. The native `ModHook` events expose neither as a dedicated callback on this build. No Harmony patches are registered in 0.1.0.

| Target | Observed behavior and candidate role |
|---|---|
| `InspectionUIManager.OnAppraisalServiceEstimated()` | Parses the current inspection input, calls `OnEstimate`, then closes inspection. Candidate UI scope for provenance. A button or parse alone cannot prove manual input. Vanilla populates the field from `APPRAISAL_DEFAULT_VALUE`. Verify explicit player edit plus a valid submit, and invalidate possible assisted or programmatic edits. |
| `AppraisalServiceHelper.OnEstimate(GameItem, int)` | Checks patience and grade acceptance and handles refusals and walkouts. On acceptance it pays through the vanilla fee path, advances rank, destroys the item, and handles customer completion and dialogue. Candidate execution path for eventual earned automation. A generic postfix would observe both successful and early-return attempts. |
| `AppraisalRankHelper.OnEstimateAccepted(int)` | Called in the accepted branch with the grade. Candidate observer scoped to the corresponding `OnEstimate` call. The method lacks item and provenance fields. Capture type before item destruction and confirm once after the submission succeeds. Scope cleanup must cover exceptions. |
| `StoreClient.OnDealAccepted(Dialogue)` | Later Merchant Tools candidate. The method invokes a client callback and can return before its dialogue logic. Verify actual purchase and sale commit points before using it as ledger evidence. |

`AppraisalSentEvent` is emitted before grade acceptance. `GetAcceptEstimateDialog` has the side effect of paying the fee and creating a slip. Direct calls to it or `GiveAppraisalFee` would skip transaction handling. The vanilla “Perfect” grade is grade 1 and compares the submitted estimate to rounded 95–105% bounds. The fee uses the submitted estimate, precision, and current rank. The project will preserve that formula and count accepted, clearly unassisted grade-1 submissions. See [D03](DECISIONS.md).

For registry-backed custom types, verify stable keys from the resolved registry definition and its source when resolving replacements. Unknown, throwing, or ambiguous types should fail closed for mastering and automation. Calling a modded value provider multiple times or exposing its answer in UI may change behavior; verify determinism before enabling the action for that type. Test whether known third-party value-reveal mods can coexist with credit tracking or require tracking to pause. Arbitrary external helpers cannot be reliably classified from a service call alone. For bulk automation, prove reentrancy, inspect ownership, dialogue completion, and client changes before submitting a second item.

## Security baseline

`ModScanner.REFUSE_UNSCANNABLE_CAPABILITIES` is true on 101-Rev5. The game rejects the retired `reflection-external`, `native`, `dynamic-code`, and unmanaged-by-loader `threads` capabilities. The current guide also prohibits targeting the trust or loader layer from mods, starting processes, hidden payloads, and bundling game/framework DLLs. Direct file, network, Steam, and OS-window operations can require extra capabilities. Keep the manifest empty and use native equivalents, including mod data and permitted UI. The official in-game command `mod-scan <id-or-folder>` is the authoritative manual check. [Official security rules](https://github.com/dragonpan2/probably-stolen-modding/blob/1d0a0f8de64002b4e82985c6d708ae22564a03d5/ModdingGuide.md#capabilities-and-the-scanner).
