# Decisions

| Decision | Rationale |
|---|---|
| D01 · One native assembly against the installed game | Simplifies activation and distribution. The official build pattern uses `netstandard2.1` and keeps game references non-copying. |
| D02 · An explicit game baseline and empty capabilities | The new scanner rules are active on 101-Rev5. Ordinary QoL can use native logging, configuration, save data, hooks, and UI within the default permission set. |
| D03 · Vanilla grade 1 for manual Appraisal Mastery | The rank- and reward-aware submission flow labels grade 1 “Perfect”. Count accepted, verifiably manual submissions in that category. Eligible automation can submit the exact value through vanilla once mastery is earned. |
| D04 · Native per-run persistence and global settings | Mastery belongs to the individual run and should roll back with its save. Settings use the panel and lifecycle the player already knows. The payload contract is in [architecture](ARCHITECTURE.md#run-state-contract). |
| D05 · Incremental gameplay integration | Prove observation and provenance before writing mastery data. Validate the individual action before considering a bulk queue. Every gameplay feature must have a usable off switch and compatibility coverage. |
| D06 · Source-only CI and game-linked local validation | GitHub-hosted CI can validate source and assets. Compilation and the offline scanner need an installed copy of the game; the public workflow has no game binaries or game credentials. |

## Licensing and distribution

License selection awaits owner approval. [MIT](https://choosealicense.com/licenses/mit/) is permissive and short. [Apache-2.0](https://choosealicense.com/licenses/apache-2.0/) is permissive with an explicit patent grant and additional notice terms. [GPL-3.0](https://choosealicense.com/licenses/gpl-3.0/) is a copyleft option whose distribution obligations would need review for this mod and any combined components. Until approval, GitHub's public viewing and forking terms apply alongside ordinary copyright. [GitHub licensing guidance](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository).

Product name, description, and Workshop metadata identify an unofficial community mod. Distribution contains original mod code and assets. The game code, assets, and other creators' work remain subject to the [modding code of conduct](https://github.com/dragonpan2/probably-stolen-modding/blob/1d0a0f8de64002b4e82985c6d708ae22564a03d5/CodeOfConduct.md). Before a Workshop release, review the [Steam Workshop terms](https://steamcommunity.com/workshop/workshoplegalagreement), verify the publisher account, and prepare original preview art and localized release notes. The [official Workshop guide](https://github.com/dragonpan2/probably-stolen-modding/blob/1d0a0f8de64002b4e82985c6d708ae22564a03d5/ModdingGuide.md#steam-workshop) documents packaging and the eventual author-side upload.
