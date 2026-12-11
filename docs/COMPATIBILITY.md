# Compatibility

| Environment | Current status |
|---|---|
| Windows Steam 101-Rev5 (`1.0.1.5`, build 27316719) | Build and offline scan verified. Activation and gameplay verification pending. |
| Other revisions, builds, and operating systems | Untested. The manifest declares the inspected revision. |
| Below the Counter | Independent projects. Probably Better declares no prerequisites. Coexistence is untested. |

## Workshop overlap

Desk review on 2026-12-11. The listings describe intended behavior. Compatibility on 101-Rev5 and the exact implementation of the other mods are unverified.

| Workshop listing | Overlap and scenario to validate |
|---|---|
| [Appraisal Assistant](https://steamcommunity.com/sharedfiles/filedetails/?id=3828921912) | Inspection value display and estimate-fill overlap. Verify that prefilled or otherwise assisted submissions cannot earn mastery. Prefer a single provider for estimate assistance. |
| [Community's Common Sense Tweaks and Features](https://steamcommunity.com/sharedfiles/filedetails/?id=3837887901) | Author-described inspection guide and appraisal receipt changes are adjacent. Test inspection control focus, accepted-grade handling, and receipt placement independently. [Author's preview](https://www.reddit.com/r/ProbablyStolen/comments/1y98efo/playtesters_wanted_for_the_next_feature_update_of/). |
| [Smart Inventory Arrange](https://steamcommunity.com/sharedfiles/filedetails/?id=3829206666) and [Smart Sort](https://steamcommunity.com/sharedfiles/filedetails/?id=3837294570) | Sorting, layout, and routing overlap. Keep read-only search usable with writes disabled. Verify locked items, full containers, and mod order before making compatibility claims. |
| [EnhancedTradeDisplay](https://steamcommunity.com/sharedfiles/filedetails/?id=3828924760) | Trade economics display overlaps. Compare accounting inputs and verify that UI and post-deal notifications coexist without duplicating entries. Prioritize a persistent ledger with a known acquisition basis. |
| [Better Machine Preview](https://steamcommunity.com/sharedfiles/filedetails/?id=3836955500) | Machine power, blockers, and output previews overlap. Test tooltip composition and avoid redundant UI. Prioritize aggregate pre-sleep readiness and keep it read-only initially. |
| [Item Details](https://steamcommunity.com/sharedfiles/filedetails/?id=3828868413) | Enhanced item tooltips may expose values or hidden attributes relevant to mastery. Test combined output and validate provenance before permitting progression. |

Record each actual coexistence result with the game build, mod versions, enabled features, load order, and observed behavior. Keep overlapping mutations independently switchable.
