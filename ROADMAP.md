# Development roadmap

The milestone order follows integration dependencies. Classification applies per feature. Quality of Life and Earned Convenience default to enabled after validation. Gameplay Assistance defaults to off and requires its own clearly labeled opt-in. Features with separate acceptance criteria get independent controls.

## 0. Repository and native foundation

- [x] Pin the installed game and official docs. Build the bootstrap, manifest, and EN/RU assets. Pass source checks, local compilation, and the offline game scan.
- [x] Review publication privacy, publish the public source repository, and pass GitHub Actions source validation.
- [ ] Activate and restart in a disposable environment. Verify both locales and removal. Publish validation evidence in [STATUS.md](STATUS.md).

## 1. Configuration and run data

- [ ] Define the first feature's native settings, including a bounded configurable mastery threshold that defaults to 20. Verify defaults, Apply, restart, EN/RU rendering, and disabled behavior.
- [ ] Implement a versioned per-run mastery payload with the first counter. Prove save isolation, rollback, migration from supported older versions, preservation of unknown versions, and disable/re-enable.

## 2. Appraisal Mastery

| Slice | Class | Dependencies and acceptance |
|---|---|---|
| Observe manual appraisals | Earned Convenience | Prove submission provenance and accepted grade 1. Count each qualifying act once per registry type. Reject refused, programmatic, and assisted submissions. Ambiguous submissions earn no credit. |
| Show progress and unlocks | Earned Convenience | Depends on the counter and run data. Show per-type progress and lock reason without hidden values. At 19/20 the type is locked. At 20/20 only that type becomes eligible. Verify threshold changes and an item type supplied by another mod. |
| Individual perfect appraisal | Earned Convenience | Depends on provenance and verified eligibility. Prove vanilla customer, item, rank, fee, reward, item consumption, and promotion behavior. Recheck eligibility at activation and verify no mastery credit. |
| Bulk perfect appraisal | Earned Convenience | Depends on the individual action and verified dialog lifecycle. Process serially with revalidation, explicit feedback, cancellation, and partial completion. Defer if the vanilla lifecycle cannot be preserved. |

## 3. Merchant Tools

| Slice | Class | Dependencies and acceptance |
|---|---|---|
| Ledger, financial statistics, transaction summaries | Quality of Life | Identify committed trade events. Reconcile balances, quantities, barter, and refunds with vanilla across a reload. Cap retention. |
| Purchase history, acquisition costs, profit | Quality of Life | Depends on ledger and baseline item identity. Test lot splits, merges, and consumed stock. Mark unknown basis explicitly. |
| Historical prices, trade calculator | Quality of Life | Use past observed trades and player-visible quotes. Separate estimates from settled totals and handle absent history. |
| Customer overview and item watchlists | Quality of Life | Index encountered customers and known stock only. Verify search, filtering, and updates after a transaction. |
| Hidden market values or unrevealed customer traits, if proposed | Gameplay Assistance | Independent opt-in. Default views must expose none of these. |

## 4. Inventory and Logistics

| Slice | Class | Dependencies and acceptance |
|---|---|---|
| Global search, advanced filters, duplicate finder | Quality of Life | Start with readable player-owned storage. Verify visible and inaccessible containers, nested items, and Hidden Stash transitions without duplicate results. |
| Capacity and valuation overview | Quality of Life | Use native grid constraints and known amounts or values from Merchant Tools. Report unknown values and unavailable capacity. |
| Labels, item locking and protection | Quality of Life | Prove stable storage/item identity and persistence. Document each action the lock guards. Test splits, nested storage, and removal. |
| Quick stacking, bulk transfers, smart sorting, storage rules | Quality of Life | Depends on ownership, locking, native movement and capacity. Respect shape, stack, access, and slot rules. Preview bulk changes and report skips or partial failure accurately. |

## 5. Production and Machinery

| Slice | Class | Dependencies and acceptance |
|---|---|---|
| Night Shift, machine status and warnings | Quality of Life | Verify the pre-sleep timing and compare warnings with actual overnight outcomes for resource, energy, and output limits. Start with read-only checks. |
| Searchable recipes, plans, cost estimates | Quality of Life | Use learned/visible recipes and known acquisition costs. Check missing and changed inputs, yields, and uncertainty. |
| Module configuration comparison and production history | Quality of Life | Compare player-visible attributes and verify module compatibilities and completed-run counts. |
| Quick refilling and presets | Quality of Life | Depends on native transfer checks. Apply on explicit action and verify source stock, capacity, incompatible inputs, and unchanged power or cost rules. |

## 6. Planning and Reminders

- **Quality of Life.** Track known obligations, deliveries, upgrades, and contracts. Prove trigger timing, rescheduling, completion, expiry, and reload behavior.
- **Quality of Life.** Add per-run shopping lists, custom daily checklists, notes, and financial goals. Verify edit and delete flows and slot isolation.
- **Quality of Life.** End-of-day summaries depend on a verified day boundary and available ledger/production facts. Ensure a day generates at most one summary.

## 7. Interface, accessibility, and Merchant Dashboard

- **Quality of Life.** Add configurable keyboard shortcuts, quick access, persistent window layouts, contextual tooltips, notification history, search improvements, and optional destructive-action confirmations. Test rebinding, typing focus, key conflicts, screen sizes, pause, localization, and disabled paths independently.
- **Quality of Life.** Assemble the dashboard incrementally from enabled overview, finance, inventory, production, mastery, and planning read models. Verify native panels remain usable and missing modules need no setup. Any eventual display of hidden information requires a separately enabled Gameplay Assistance feature.

## 8. Additional Professional Mastery

- **Earned Convenience.** Investigate manufacturing, inspection, and salvaging independently. For each, identify a verifiable manual outcome, a type-specific threshold, preserved vanilla costs and losses, and a safe execution path. Compare baseline and mastered rewards, time cost, and throughput before approval. Defer a mechanic if it cannot keep the required depth.

## 9. Compatibility, performance, and release preparation

- [ ] Run the [compatibility matrix](docs/COMPATIBILITY.md) and [verification scenarios](docs/TESTING.md). Bound time, memory, and payload size on representative large saves. Validate all modules disabled.
- [ ] Re-pin the supported build and verify clean installation, upgrades, and removal. Refresh EN/RU copy. Obtain a licensing decision and package only original mod files.
- [ ] Prepare Workshop metadata, preview, and versioned changelog. Make an authorized release only once scanner, in-game, localization, and provenance checks pass.
