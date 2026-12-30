# Upstream History and Community Discussions

This page documents the origin and evolution of [`KOTORCommunityPatches/Vanilla_KOTOR_Script_Source`](https://github.com/KOTORCommunityPatches/Vanilla_KOTOR_Script_Source) (created `2022-12-29`) and this fork, [`kolto-labs/kotor-decompiled-scripts`](https://github.com/kolto-labs/kotor-decompiled-scripts). It draws on GitHub commit/PR records and archived Discord discussions from 2022–2026. Discord entries are peer commentary and design history; behavioral or bytecode claims are cross-checked against the repository and retail archives where noted.

> **Provenance note on Discord citations:** Public server messages are linked directly to their Discord message URLs (`https://discord.com/channels/<guild_id>/<channel_id>/<message_id>`) using the resolved server and channel names (`Deadly Stream #modding`, `Holocron Toolset #development`, `Holocron Toolset #modding`, `OpenKotOR #1️⃣reone`). Private direct messages (`Direct Messages - Cortisol`) are intentionally not linked.

## Timeline summary

| Date (UTC) | Source | Event |
| --- | --- | --- |
| `2022-12-29` | GitHub API | `KOTORCommunityPatches/Vanilla_KOTOR_Script_Source` created (default branch `master`, issues disabled). |
| `2022-12-31` | Deadly Stream `#modding` | @DarthParametric explains manual cleanup (`#include "k_inc_tat"`) and hex-editing un-decompilable scripts so DeNCS can parse them. [[#include](https://discord.com/channels/259507540503691267/259507540503691267/1058664269052379186), [`DECOMP_REPLACE`](https://discord.com/channels/259507540503691267/259507540503691267/1058665182970249216)] |
| `2023-01-17` | Deadly Stream `#modding` | @DarthParametric, Leilukin, and zbyl2 discuss separating `TSL/TSLRCM/` from `TSL/Vanilla/` and replacing DeNCS output with manually cleaned K1 sources. [[TSLRCM](https://discord.com/channels/259507540503691267/259507540503691267/1064836787870105600), [Cleanup](https://discord.com/channels/259507540503691267/259507540503691267/1064837336829005874)] |
| `2023-01-19` | Holocron Toolset `#development` | Cortisol considers looking up source files from `Vanilla_KOTOR_Script_Source` instead of decompiling directly. [[Discord](https://discord.com/channels/958974283638513714/958979233714143232/1065650073914048532)] |
| `2023-01-28` | Deadly Stream `#modding` | @DarthParametric and Cortisol compare DeNCS, `reone`'s bytecode parser, and `xoreos`'s `ncsdecomp`. [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1068884996980490311)] |
| `2023-02-19` | Deadly Stream `#modding` | ebmar and @DarthParametric diagnose the `153HAR/a_sion_cut.nss` bytecode mismatch (variable declarations inside `switch`/`case`). [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1076804903210590268)] |
| `2023-10-17` | Deadly Stream `#modding` | @DarthParametric and PuritanWizard document DeNCS mangling `switch` statements into nested `if`/`else` chains (`k_pkas_randwalk2.nss`). [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1163694275725361203)] |
| `2024-01-27` | Deadly Stream `#modding` | @DarthParametric confirms community reuse intent to Thor110 ("That's what they're there for"). [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1200849798358634577)] |
| `2024-02-04` | Upstream commit `ac97a816` | BBBrassil commits decompiled scripts for KotOR 2 with TSLRCM (2022 release). |
| `2024-02-06`–`08` | Deadly Stream `#modding` & PRs `#3`–`#5` | PuritanWizard proposes automated compile/bytecode workflows; @DarthParametric notes `scripts.bif` vs `K1/Rims` duplicates, JC's modified batch DeNCS, and earlier `k_inc_generic` revisions (`k_pend_bridge02.nss`). [[Duplicates](https://discord.com/channels/259507540503691267/259507540503691267/1204316733419032616), [`k_inc_generic`](https://discord.com/channels/259507540503691267/259507540503691267/1205042631437062164)] |
| `2024-05-31` | Holocron Toolset `#modding` | PuritanWizard requests a machine-readable module-to-path index for `NickHugi/PyKotor#75` (precursor to `tools/bytecode/references.tsv`). [[Discord](https://discord.com/channels/958974283638513714/1182234959138803783/1246291814466715671)] |
| `2025-09-06` | OpenKotOR `#1️⃣reone` | @DarthParametric introduces the repo to `modawan` (`reone`), describing the 100% binary-match goal and `ActionStartConversation` parameter drift. [[Discord](https://discord.com/channels/739590575359262792/796553357480951818/1413881470312906792)] |
| `2025-12-12` | Deadly Stream `#modding` | PuritanWizard and @DarthParametric debate verifying bytecode parity without checked-in `.ncs` binaries and note `.editorconfig` tab/indent rules. [[`ncsdis`](https://discord.com/channels/259507540503691267/259507540503691267/1448918683178238036), [`.editorconfig`](https://discord.com/channels/259507540503691267/259507540503691267/1448944324199977052)] |
| `2026-03-14` | Upstream PR `#6` | `modawan` fixes missing paren in `k_psta_maltalk2.nss`; @DarthParametric merges after dropping formatting changes (`e947ca72`). |
| `2026-05-21` | OpenKotOR `#1️⃣reone` | `modawan` and @DarthParametric use `k_pend_cut2_3.nss` to debug Endar Spire action-queue timing in `reone`. [[Discord](https://discord.com/channels/739590575359262792/796553357480951818/1507240689635688489)] |
| `2026-08-04` | Upstream commit `651f63b3` | @DarthParametric manually cleans up the K1 Tusken Enclave trigger `OnEnter` (latest upstream push observed). |
| `2026-12-17` | Upstream PR `#7` | `bodencrouch` opens PR separating `k_inc_generic_v1` out of 42 giant K1 module scripts. |
| `2026-12-29`–`30` | `kolto-labs` PRs `#249`–`#263` | Completed K1 recovery sprints (11 PRs, `-278,676` lines), TSL `legacypc` vs `Aspyr` separation (`#260`–`#262`), and `master` → `main` migration (`#263`). |

## Key upstream discussions

### 1. Purpose, manual cleanup, and hex-editing DeNCS blockers (`2022-12-31` & `2023-01-17`)

In Deadly Stream `#modding` (`2022-12-31T08:33–08:35 UTC`), @DarthParametric explained that cleaned scripts in `K1/` replace inlined include boilerplate with proper `#include` directives (for example, `#include "k_inc_tat"` in `k_ptat17_enter.nss`). [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1058664269052379186)] When JC asked whether certain scripts had failed to decompile for him too, @DarthParametric noted he hex-edited a byte sequence before running DeNCS: replacing `03 00 00 7E 21 05 00 00 EF 01` with `05 00 0E 44 45 43 4F 4D 50 5F 52 45 50 4C 41 43 45` (ASCII `DECOMP_REPLACE`). [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1058665182970249216)]

On `2023-01-17` (Deadly Stream `#modding`, `08:58–09:31 UTC`), @DarthParametric, Leilukin, and zbyl2 discussed the TSL layout:

- **Why `TSL/TSLRCM/` exists:** "the entire point originally was it was only going to be vanilla, but I figure everyone considers TSLRCM as mandatory at this point, so it should probably also be included." @DarthParametric confirmed `TSL/TSLRCM/Modules/` started as a straight dump of the TSLRCM Workshop folder's module list. [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1064836787870105600)]
- **Cleanup philosophy:** "The idea is to replace DeNCS's junk with manually cleaned up scripts, although that's mostly going to be for K1 since that's what I focus on." [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1064837336829005874)]
- **Earlier TSL sources:** zbyl2 offered an archive of vanilla TSL decompilations to compare against JC's batch export.

### 2. Toolset integration and machine-readable indexing (`2023-01-19` & `2024-05-31`)

- On `2023-01-19T09:12 UTC` (Holocron Toolset `#development`), Cortisol wrote that he was "considering having the toolset lookup source files from `KOTORCommunityPatches/Vanilla_KOTOR_Script_Source` when trying to open compiled scripts as an alternative to decompiling them directly." [[Discord](https://discord.com/channels/958974283638513714/958979233714143232/1065650073914048532)]
- On `2024-05-31T21:38 UTC` (Holocron Toolset `#modding`), PuritanWizard asked @DarthParametric about storing a machine-readable module-to-folder index in the repo root (for `NickHugi/PyKotor#75`) because directory names like `M13_Dantooine_Jedi_Enclave_danm13` could not be derived programmatically from `danm13.rim`. [[Discord](https://discord.com/channels/958974283638513714/1182234959138803783/1246291814466715671)] That problem is now solved in this fork by `tools/bytecode/references.tsv`, which maps every executable `.nss` path directly to its container filename and retail SHA-256 digest. [[`tools/bytecode/references.tsv`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/bytecode/references.tsv)]

### 3. DeNCS limitations and `reone`/`xoreos` comparisons (`2023-01-28`, `2023-02-19`, `2023-10-17`)

- On `2023-01-28T13:26–13:30 UTC` (Deadly Stream `#modding`), Cortisol asked how `reone`'s decompiler compared; @DarthParametric described it as "not really a decompiler so much as a bytecode parser" (citing upstream commit `b2e805cd`) and noted `xoreos`'s `ncsdecomp` was incomplete at the time. [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1068884996980490311)]
- On `2023-02-19T07:54–08:18 UTC` (Deadly Stream `#modding`), ebmar reported that DeNCS output for `153HAR/a_sion_cut.nss` broke mid-cutscene unless `vector struct6` was wrapped in braces inside `case 5`. @DarthParametric confirmed it was a bytecode mismatch in `153har` and noted declaring variables once outside the `switch` avoids the issue. [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1076804903210590268)]
- On `2023-10-17T04:25–06:10 UTC` (Deadly Stream `#modding`), @DarthParametric flagged `k_pkas_randwalk2.nss` as another example of "DeNCS mangling switch statements" into nested `if`/`else` blocks compared to `K1/Data/scripts.bif/k_pkas_randwalk.nss`. [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1163694275725361203)]

### 4. Community reuse policy (`2024-01-27`)

On `2024-01-27T17:07–17:10 UTC` (Deadly Stream `#modding`), Thor110 asked @DarthParametric for permission to use cleaned scripts from `Vanilla_KOTOR_Script_Source` in his project. @DarthParametric replied: "That's what they're there for" and "Well as a basis to modify. Not much point otherwise." [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1200849798358634577)]

### 5. Early CI workflows, `K1/Rims` duplicates, and `k_inc_generic_v1` origins (`2024-02-06`–`08`)

Between `2024-02-06` and `2024-02-08` (Deadly Stream `#modding`), PuritanWizard and @DarthParametric collaborated on automated compilation and bytecode testing (upstream PRs `#3`, `#4`, `#5`, recalled later in `2026-04-07` `Direct Messages - Cortisol`):

- **Duplicate scripts across `scripts.bif` and `K1/Rims/`:** When PuritanWizard reported `13,115` K1 and `5,852` TSL scripts causing symlink collisions, @DarthParametric noted that "All the `scripts.bif` ones are also in the rim files" and "I don't know if the rims ones are even used in the first place." [[`scripts.bif` duplicates](https://discord.com/channels/259507540503691267/259507540503691267/1204316733419032616), [`K1/Rims` unused](https://discord.com/channels/259507540503691267/259507540503691267/1204318515633459260)]
- **How JC produced the initial dump:** @DarthParametric explained on `2024-02-08T07:02 UTC` that JC used a "Hacked version of DeNCS." [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1205046048620417024)]
- **Upstream PR `#3` friction:** In `2026-04-07T01:22 UTC` (`Direct Messages - Cortisol`), Wizard recalled that upstream PR `#3` was closed over folder structure before JC committed the scripts separately. (Upstream PRs `#1`–`#5` return HTTP 404 via the public GitHub API today; this detail reflects the archived Discord recollection.)
- **Pre-patch `k_inc_generic` discovery:** On `2024-02-08T06:49–06:58 UTC`, @DarthParametric flagged `k_pend_bridge02.nss` as matching in `main()` while differing in the inlined include ("an earlier version of `k_inc_generic`"). PuritanWizard suggested deduplicating shared code across scripts to reconstruct that earlier header—the exact approach later implemented as `k_inc_generic_v1.nss` and upstream PR `#7`. [[`k_pend_bridge02.nss`](https://discord.com/channels/259507540503691267/259507540503691267/1205042631437062164), [dedupe proposal](https://discord.com/channels/259507540503691267/259507540503691267/1205043500043993138), [Upstream PR #7](https://github.com/KOTORCommunityPatches/Vanilla_KOTOR_Script_Source/pull/7)]

### 6. `reone` adoption and upstream PR `#6` (`2025-09-06` & `2026-03-14`)

- On `2025-09-06T07:46–08:40 UTC` (OpenKotOR `#1️⃣reone`), @DarthParametric shared the repo with `modawan` (`reone`), noting the goal is "always 100% binary match between vanilla source NCS and recompiled NCS," though `ActionStartConversation` signature changes halfway through K1 development and outdated includes prevent naive recompiles of some scripts. [[Discord](https://discord.com/channels/739590575359262792/796553357480951818/1413881470312906792)]
- On `2026-03-14`, `modawan` submitted [upstream PR #6](https://github.com/KOTORCommunityPatches/Vanilla_KOTOR_Script_Source/pull/6) fixing a missing closing parenthesis in `k_psta_maltalk2.nss`. @DarthParametric commented: "I'm not interested in formatting changes. I don't want to have to deal with `git cherry-pick` shenanigans, so drop the formatting commit and I'll merge." Once `modawan` dropped the formatting commit, it merged as `e947ca72`.
- On `2026-05-21T23:36 UTC` (OpenKotOR `#1️⃣reone`), `modawan` cited `k_pend_cut2_3.nss` directly when bisecting a random Endar Spire faction/min-1-HP bug in `reone`. [[Discord](https://discord.com/channels/739590575359262792/796553357480951818/1507240689635688489)]

### 7. Verifying parity without committing `.ncs` binaries (`2025-12-12`)

On `2025-12-12T06:01–07:47 UTC` (Deadly Stream `#modding`), PuritanWizard and @DarthParametric discussed the difficulty of proving bytecode parity as a repo visitor when retail `.ncs` binaries are not checked in:

- @DarthParametric explained manual checks used `ncsdis` and hex comparisons against retail, flagging mismatches with `// Byte code does not match` at the top of the file (and noting specifics such as `ASC 11` where known). [[`ncsdis`](https://discord.com/channels/259507540503691267/259507540503691267/1448918683178238036), [mismatch comments](https://discord.com/channels/259507540503691267/259507540503691267/1448919221613363306)]
- He also pointed to `.editorconfig` (`indent_style = tab`, `indent_size = 4`, `trim_trailing_whitespace = true`) when PuritanWizard's decompiler emitted spaces instead of tabs. [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1448944324199977052), [`.editorconfig`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/.editorconfig)]

## This fork's recovery campaign (`kolto-labs`, Dec 2026)

| PR | Merge SHA | Summary |
| --- | --- | --- |
| [`#249`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/249)–[`#255`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/255) | `0802eb61`..`fe94f0ce` | Sprints 1–7: separated pre-included hybrids, early Manaan swoop (`k_inc_man_swoop_early.nss`), `STUNT_12`/`14` (`k_inc_gen_ambient.nss`), `M39AA` (`k_inc_kor39`), and mid-global tail scripts. |
| [`#256`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/256) | `1ab21b4f` | Sprint 9: removed 261 bare stale `// Byte code does not match` banners that already compiled exact. |
| [`#257`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/257), [`#258`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/258) | `4a9d4916`, `cad59dfd` | Sprints 8A–8B: replaced inlined `k_inc_generic_v1` boilerplate across 47 K1 module scripts (4 reverted byte-clean due to active `GN_MyPrintShoutString`). |
| [`#259`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/259) | `1f5a89a0` | Sprint 10: added `k_inc_tat_v1.nss`, `k_inc_dan_v1.nss`, `k_inc_man_v1.nss` and cleaned 21/22 giant K1 planet-wrapper scripts. |
| [`#260`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/260) | `dacc65f1` | Compared clean Steam TSL `legacypc` vs `public` Aspyr depots and captured the four differing scripts. |
| [`#261`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/261) | `6e46d7a7` | Removed two mod-only TSLRCM scripts (`c_con_mirapm.nss`, `unatt.nss`) and unused `k_inc_tres_702.nss`, and restored clean vanilla `k_401enter.nss`, `a_open_vash_cage.nss`, `a_sion_end.nss`. |
| [`#262`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/262) | `0be6bd03` | Flipped `TSL/Vanilla/` to track Obsidian `legacypc` and isolated the six Aspyr-only/modified scripts in `TSL/Aspyr/`. |
| [`#263`](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/263) | `b71dc5be` | Migrated the default branch from `master` to `main` and updated workflow/doc references. |

## Related pages

- [Home](Home)
- [Repository-Layout-and-Game-Versions](Repository-Layout-and-Game-Versions)
- [Decompilation-Limitations-and-Reconstructed-Headers](Decompilation-Limitations-and-Reconstructed-Headers)
- [Bytecode-Verification-and-Contributing](Bytecode-Verification-and-Contributing)
