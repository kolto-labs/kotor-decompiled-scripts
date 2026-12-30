# Repository Layout and Game Versions

This page describes how K1 and TSL scripts are organized in `kolto-labs/kotor-decompiled-scripts` and how each tree maps to verified Steam retail archives. [[`README.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/README.md), [`tools/bytecode/references.tsv`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/bytecode/references.tsv)]

## Directory structure

```text
K1/
  Data/scripts.bif/     1,842 .nss  Global scripts & shared #include headers
  Modules/             10,876 .nss  Per-module .rim scripts
  Rims/                   460 .nss  global.rim / miniglobal.rim (draft-only PRs)
TSL/
  Vanilla/              5,148 .nss  Obsidian legacypc release (5,118 manifest rows)
  Aspyr/                    7 .nss  Steam public Aspyr patch overlay + README.md
  TSLRCM/               5,141 .nss  TSLRCM mod scripts (outside vanilla CI)
tools/
  verify_bytecode.py                SHA-256 verifier & reverse-dependency planner
  fetch_nwscript.py                 Pinned DeNCS declaration downloader
  historical_tables.py              Historical nwscript.nss profile support
  bytecode/references.tsv           18,225 archive-specific SHA-256 rows (13,107 K1, 5,118 TSL)
docs/
  bytecode-validation.md            CI design and local verification guide
wiki/                               Repository wiki Markdown pages (mirrored to GitHub Wiki)
```

### Why `K1/Rims/` is draft-only

KotOR I does not load `global.rim` or `miniglobal.rim` during normal gameplay, and @DarthParametric noted in Deadly Stream `#modding` (`2024-02-06T06:51 UTC`) that `scripts.bif` duplicates the same scripts. [[`scripts.bif` duplicates](https://discord.com/channels/259507540503691267/259507540503691267/1204316733419032616), [`K1/Rims` unused](https://discord.com/channels/259507540503691267/259507540503691267/1204318515633459260)] Per [`AGENTS.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/AGENTS.md), any PR modifying `K1/Rims/` stays in **draft** status on a reference branch (currently [PR #14](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/14), `codex/k1-rim-reference`).

## TSL Steam depot comparison (`legacypc` vs `public` Aspyr)

Comparing both clean Windows depots for Steam AppID `208580` (depot `208581`) established the exact script delta between Obsidian's original `legacypc` branch and Aspyr's default `public` patch. [[`TSL/Aspyr/README.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/TSL/Aspyr/README.md), [PR #260](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/260), [PR #262](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/262)]

| Steam branch | Depot / Manifest | Size (bytes) | `data/Scripts.bif` | `Modules/*.rim` | `override/` |
| --- | --- | ---: | ---: | ---: | --- |
| `legacypc` (`TSL/Vanilla/`) | `208581` / `2341675484287465272` | `3,750,159,063` | `612` `.ncs` | `4,506` `.ncs` | *(absent)* |
| `public` Aspyr (`TSL/Aspyr/`) | `208581` / `4377184069201602877` | `3,827,189,677` | `612` `.ncs` (identical) | `4,508` `.ncs` | controller `.tga` only (0 `.ncs`) |

### Scripts modified by the Aspyr patch (`4` + `k_inc_dojo.nss`)

| Container | Script | `legacypc` (`TSL/Vanilla/`) | `public` (`TSL/Aspyr/`) | Difference |
| --- | --- | --- | --- | --- |
| `262tel_s.rim` | `a_dojo_fight.nss` (+ `k_inc_dojo.nss`) | `107,578` B / `87862e428016...` | `108,635` B / `9d5b11810e97...` | Aspyr adds `RestoreDojoParty();` at the start of `main()` and retains three standalone `bValid;` / `bHealCurTarget;` lines in `k_inc_dojo.nss`. |
| `262tel_s.rim` | `k_262_enter.nss` | `4,614` B / `aba20e24af4d...` | `4,614` B / `583a45a80ee5...` | Aspyr moves the `000_atriscs3 == 2` branch ahead of `000_Jedi_Found == 4`. |
| `306nar_s.rim` | `a_twinsfight.nss` | `1,627` B / `c54705d0f78d...` | `1,519` B / `41c5310f8e76...` | In `case 2`, Aspyr calls `ChangeToStandardFaction` directly instead of wrapping it in `AssignCommand(..., ActionDoCommand(...))`. |
| `711kor_s.rim` | `a_evil_kreia.nss` | `3,313` B / `f56e7282e4e4...` | `3,414` B / `25854e69d95e...` | In `case 4`, Aspyr spawns all eight remaining party members unconditionally and includes `g0t0`, `hk47`, and `hanharr` in `case 6`–`8`. |

### Scripts added by the Aspyr patch (`2`)

Both scripts exist only in `public` (Aspyr) and are absent from `legacypc`:

- `602dan_s.rim` — [`TSL/Aspyr/Modules/602DAN_Dantooine_Khoonda_Plains/a_redemption.nss`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/TSL/Aspyr/Modules/602DAN_Dantooine_Khoonda_Plains/a_redemption.nss) (`385` B compiled, `a0bd640ae5901cde...`)
- `650dan_s.rim` — [`TSL/Aspyr/Modules/650DAN_Dantooine_Rebuilt_Enclave/massflourish.nss`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/TSL/Aspyr/Modules/650DAN_Dantooine_Rebuilt_Enclave/massflourish.nss) (`102` B compiled, `3dd78617bd64a618...`)

## Clean vanilla restoration of `401DXN` and `702KOR` ([PR #261](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/261))

Auditing the local Aspyr Linux install used to seed `references.tsv` against both clean Steam Windows depots exposed two modded RIMs (`401dxn_s.rim` and `702kor_s.rim`). PR `#261` (`6e46d7a7`) removed the mod-only files from `TSL/Vanilla/` and restored the clean retail sources (identical across both `legacypc` and `public` Aspyr):

- **Removed mod-only files:** `401DXN/c_con_mirapm.nss`, `401DXN/unatt.nss` (both remain in `TSL/TSLRCM/`), and the unused `702KOR/k_inc_tres_702.nss` helper.
- **Restored clean vanilla scripts:** `401dxn_s.rim/k_401enter.nss` (`1,546` B, `66b88c586191...`), `702kor_s.rim/a_open_vash_cage.nss` (`10,182` B, `ffe206142cec...`, using `#include "k_inc_treas_k2"` + `GetTreasureSpecific(13, 140)`), and `702kor_s.rim/a_sion_end.nss` (`2,306` B, `dd52e6091a2f...`).

## Related pages

- [Home](Home)
- [Upstream-History-and-Community-Discussions](Upstream-History-and-Community-Discussions)
- [Decompilation-Limitations-and-Reconstructed-Headers](Decompilation-Limitations-and-Reconstructed-Headers)
- [Bytecode-Verification-and-Contributing](Bytecode-Verification-and-Contributing)
