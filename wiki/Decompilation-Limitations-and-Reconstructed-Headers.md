# Decompilation Limitations and Reconstructed Headers

Many retail K1 and TSL scripts were compiled against earlier revisions of `nwscript.nss` or `k_inc_*.nss` headers than the versions shipped inside `scripts.bif`, or contain bytecode patterns that DeNCS cannot round-trip cleanly. This page catalogs the recurring failure modes, the declaration profiles handled automatically by `tools/verify_bytecode.py`, and the reconstructed headers checked into `K1/Data/scripts.bif/`. [[`tools/verify_bytecode.py`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/verify_bytecode.py), [`tools/fetch_nwscript.py`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/fetch_nwscript.py), [`tools/historical_tables.py`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/historical_tables.py)]

## Common DeNCS failure modes

- **Mangled `switch` statements:** DeNCS frequently flattens `switch` blocks into nested `if`/`else` chains (for example, `k_pkas_randwalk2.nss`, noted `2023-10-17` in Deadly Stream `#modding`). [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1163694275725361203)]
- **Variable declarations inside `switch`/`case`:** Declaring a local variable inside an unbraced `case` label produces mismatched bytecode (for example, `153HAR/a_sion_cut.nss`, reported `2023-02-19` by ebmar and @DarthParametric in Deadly Stream `#modding`). [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1076804903210590268)]
- **Un-decompilable instruction sequences:** Certain K1 scripts require hex-editing or manual reconstruction from `ncsdis` / `kq cat --disasm` output (for example, @DarthParametric's `2022-12-31` `DECOMP_REPLACE` workaround). [[Discord](https://discord.com/channels/259507540503691267/259507540503691267/1058665182970249216)]
- **Inlined `#include` boilerplate:** Scripts compiled against pre-patch headers appear as ~3,300-line files full of `sub1..sub166` functions even when they already contain `#include "k_inc_generic"`.

## Historical `nwscript.nss` declaration profiles

`tools/fetch_nwscript.py` downloads pinned `k1_nwscript.nss` and `tsl_nwscript.nss` tables from [`KotORPublicDomain/DeNCS`](https://github.com/KotORPublicDomain/DeNCS/tree/1f87a47fdb93b19a560d07415b025d415a4905d2/src/main/resources) and verifies both download and prepared-table SHA-256 digests. [[`tools/fetch_nwscript.py`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/fetch_nwscript.py)]

### K1 profiles (`tools/verify_bytecode.py`)

BioWare added default parameters to `ActionStartConversation` during K1 development. `verify_bytecode.py` automatically tests these variants after the stock table and reports which profile matched:

- **`K1` (stock):** full shipped `ActionStartConversation` declaration.
- **`conversation-11`:** omits `, int bUseLeader = FALSE`.
- **`conversation-5`:** truncates from `, string sNameObjectToIgnore1 = ""`.
- Additional historical profiles are loaded from [`tools/historical_tables.py`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/historical_tables.py) (for example, `early-pazaak`).

### TSL declaration fixes (`tools/fetch_nwscript.py`)

Two TSL signatures in DeNCS's upstream table are adjusted by `fetch_nwscript.py` to match the retail `scripts.bif` bytecode:

- `void SetAvailableNPCId(int nNPC, object oidNPC);` → `void SetAvailableNPCId(INT nNPC, OBJECT_ID oidNPC);`
- `int GetBonusForcePoints( object oCreature );` → `void GetBonusForcePoints( object oCreature );`

## Reconstructed pre-patch headers (`K1/Data/scripts.bif/`)

These headers do **not** exist in retail `scripts.bif`; they were reconstructed from identical duplicated code across multiple retail scripts so callers compile byte-clean without duplicating ~3,300 lines per file. Existing stock headers (`k_inc_generic.nss`, `k_inc_tat.nss`, `k_inc_dan.nss`, `k_inc_man.nss`, etc.) are kept untouched.

| Header | Purpose / Origin |
| --- | --- |
| `k_inc_generic_v1.nss` | Pre-patch `k_inc_generic` separated across 42+47 K1 module scripts ([upstream PR #7](https://github.com/KOTORCommunityPatches/Vanilla_KOTOR_Script_Source/pull/7), [PR #257](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/257), [PR #258](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/258)). |
| `k_inc_tat_v1.nss` | Minimal Tatooine wrapper over `k_inc_generic_v1` ([PR #259](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/259)). |
| `k_inc_dan_v1.nss` | Minimal Dantooine wrapper over `k_inc_generic_v1` ([PR #259](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/259)). |
| `k_inc_man_v1.nss` | Minimal Manaan wrapper over `k_inc_generic_v1` ([PR #259](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/259)). |
| `k_inc_tat_mid.nss` | Mid-era Tatooine wrapper over `k_inc_generic` (used by `M20AA/k_ptat_grifenemy.nss`). |
| `k_inc_gen_ambient.nss` | Shared ambient/cutscene helper separated from 7 `STUNT_12`/`STUNT_14` scripts ([PR #250](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/250)). |
| `k_inc_man_swoop_early.nss` | Early Manaan swoop constants separated from 18 `M26AB` scripts ([PR #249](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/249)). |
| `k_inc_kor39.nss` | Korriban `M39AA` module include separated from 70 scripts ([PR #252](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/252), [PR #253](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/253)). |

## Intentionally retained edge-case residuals

- **`4` K1 scripts with active `GN_MyPrintShoutString`:** `k_pdan_bastdlg.nss`, `k_ptat_banthaspk.nss`, `k_ptat_banthadlg.nss`, and `k_pkas_grrtalk.nss` (in `k_inc_gensupport.nss`, `PrintString(sString);` is commented out, whereas retail compiled it active).
- **`1` K1 mid-era combat-debug script:** `M14AC/k_pdan_sher01.nss` (`k_inc_gen_mid` combat strings).
- **`2` Lehon pre-AI-style scripts:** `k_punk_mzatk.nss`, `k_punk_guard05.nss`.
- **`8` K1 `scripts.bif` unshipped-header scripts:** `test.nss`, `asd.nss`, `k_ptat_sithmad{2s,2y,_s,_y}.nss`, `k_pdan_merckill.nss`, `k_pdan_patrol_9.nss`.
- **`TSL/Vanilla/Modules/153HAR_Harbinger_Engine_Deck/a_sion_cut.nss`:** retains its explanatory bytecode mismatch comment.

## Related pages

- [Home](Home)
- [Upstream-History-and-Community-Discussions](Upstream-History-and-Community-Discussions)
- [Repository-Layout-and-Game-Versions](Repository-Layout-and-Game-Versions)
- [Bytecode-Verification-and-Contributing](Bytecode-Verification-and-Contributing)
