# Welcome to the `kotor-decompiled-scripts` Wiki

`kotor-decompiled-scripts` is the `kolto-labs` fork of [`KOTORCommunityPatches/Vanilla_KOTOR_Script_Source`](https://github.com/KOTORCommunityPatches/Vanilla_KOTOR_Script_Source), storing decompiled and manually reconstructed NWScript (`.nss`) source for *Star Wars: Knights of the Old Republic* (K1) and *Star Wars: Knights of the Old Republic II: The Sith Lords* (TSL). [[Repository `README.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/README.md), [Upstream repository](https://github.com/KOTORCommunityPatches/Vanilla_KOTOR_Script_Source), [`AGENTS.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/AGENTS.md)]

This fork enforces **byte-for-byte retail parity** without committing compiled `.ncs` binaries or engine `nwscript.nss` tables. Every change to a vanilla `.nss` source or `#include` header is compiled with a pinned `odynsscomp` revision and checked against SHA-256 digests recorded in `tools/bytecode/references.tsv`. [[`docs/bytecode-validation.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/docs/bytecode-validation.md), [`tools/verify_bytecode.py`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/verify_bytecode.py), [`tools/bytecode/references.tsv`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/bytecode/references.tsv)]

## At a glance

| Tree | `.nss` files | Manifest rows (`references.tsv`) | Scope |
| --- | ---: | ---: | --- |
| `K1/Data/scripts.bif/` | 1,842 | *(part of K1 13,107)* | Global K1 scripts and shared `#include` headers (including reconstructed pre-patch headers) |
| `K1/Modules/` | 10,876 | *(part of K1 13,107)* | K1 module `.rim` scripts |
| `K1/Rims/` | 460 | *(part of K1 13,107)* | K1 `global.rim` / `miniglobal.rim` reference copies (draft-only per [`AGENTS.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/AGENTS.md)) |
| `TSL/Vanilla/` | 5,148 | 5,118 | Clean Obsidian `legacypc` release (Steam depot `208581`, manifest `2341675484287465272`) |
| `TSL/Aspyr/` | 7 | *(overlay; outside vanilla manifest)* | Scripts added or modified by Steam's default `public` Aspyr patch (manifest `4377184069201602877`) |
| `TSL/TSLRCM/` | 5,141 | *(outside vanilla manifest)* | TSLRCM community mod scripts (preserved separately from vanilla) |

## Core goals

- **Exact retail parity:** Replace noisy DeNCS output and inlined `#include` boilerplate with readable NWScript that compiles back to the exact shipped `.ncs` SHA-256 digest. [[`AGENTS.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/AGENTS.md), [`docs/bytecode-validation.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/docs/bytecode-validation.md)]
- **Zero game binaries in Git:** Store only `.nss` source, SHA-256 digests (`tools/bytecode/references.tsv`), and fetcher/verifier scripts. Engine declaration tables (`nwscript.nss`) are downloaded on demand from pinned upstream commits and verified by SHA-256. [[`tools/fetch_nwscript.py`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/fetch_nwscript.py), [`.github/workflows/vanilla-bytecode.yml`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/.github/workflows/vanilla-bytecode.yml)]
- **Clean edition separation:** Keep K1 global/module/RIM trees distinct, track TSL `legacypc` as `TSL/Vanilla/`, isolate the Steam Aspyr patch delta in `TSL/Aspyr/`, and keep `TSL/TSLRCM/` outside the vanilla bytecode gate. [[`TSL/Aspyr/README.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/TSL/Aspyr/README.md), [PR #262](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/262)]

## Source-backed adjacent projects

- **Vanilla_KOTOR_Script_Source** is the upstream repository maintained under `KOTORCommunityPatches`, created `2022-12-29` to collect decompiled and manually cleaned K1, TSL, and TSLRCM script sources. [[`KOTORCommunityPatches/Vanilla_KOTOR_Script_Source`](https://github.com/KOTORCommunityPatches/Vanilla_KOTOR_Script_Source)]
- **odynsscomp** is the zero-dependency Rust NWScript compiler pinned in CI to compile and verify changed scripts against `tools/bytecode/references.tsv`. [[`kolto-labs/odynsscomp`](https://github.com/kolto-labs/odynsscomp), [`.github/workflows/vanilla-bytecode.yml`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/.github/workflows/vanilla-bytecode.yml)]
- **kq** is the KotOR archive query tool used locally to extract and disassemble retail `.ncs` binaries directly from `.bif` and `.rim` containers (`kq cat --from <container> --raw|--disasm`). [[`kolto-labs/kq`](https://github.com/kolto-labs/kq), [`docs/bytecode-validation.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/docs/bytecode-validation.md)]
- **PyKotor / Holocron Toolset** consumes vanilla script sources for editor lookup (discussed starting `2023-01-19`, tracked in `NickHugi/PyKotor#75` / PR `#78`) and provides the NWScript/NCS documentation format mirrored by this wiki. [[`OpenKotOR/PyKotor` wiki](https://github.com/OpenKotOR/PyKotor/wiki), [PyKotor `NSS-File-Format`](https://github.com/OpenKotOR/PyKotor/wiki/NSS-File-Format), [PyKotor `NCS-File-Format`](https://github.com/OpenKotOR/PyKotor/wiki/NCS-File-Format)]
- **DeNCS** (`KotORPublicDomain/DeNCS`) supplies the pinned `k1_nwscript.nss` and `tsl_nwscript.nss` declaration tables fetched by `tools/fetch_nwscript.py`. [[`DeNCS` resources](https://github.com/KotORPublicDomain/DeNCS/tree/1f87a47fdb93b19a560d07415b025d415a4905d2/src/main/resources), [`tools/fetch_nwscript.py`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/tools/fetch_nwscript.py)]
- **nwnnsscomp.exe** (v0.03b) is the independent legacy compiler run under Wine in CI and local checks to distinguish compiler agreement from retail bytecode parity. [[`vanilla-bytecode.yml`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/.github/workflows/vanilla-bytecode.yml)]
- **reone** and **xoreos** use these scripts as behavioral references when debugging engine action queues, cutscenes, and NWScript VM edge cases. [[`seedhartha/reone`](https://github.com/seedhartha/reone), [`xoreos/xoreos`](https://github.com/xoreos/xoreos)]

## Page families

- **History and community context:** [Upstream-History-and-Community-Discussions](Upstream-History-and-Community-Discussions) — timeline of `Vanilla_KOTOR_Script_Source`, verified Discord discussions (2022–2026), upstream PRs `#3`–`#7`, and this fork's PRs `#249`–`#263`.
- **Layout and editions:** [Repository-Layout-and-Game-Versions](Repository-Layout-and-Game-Versions) — directory structure, `K1/Rims/` status, Steam AppID `208580` depot `208581` comparison (`legacypc` vs `public` Aspyr), and `401DXN`/`702KOR` cleanup.
- **Decompilation and includes:** [Decompilation-Limitations-and-Reconstructed-Headers](Decompilation-Limitations-and-Reconstructed-Headers) — DeNCS failure modes, historical `nwscript.nss` profiles, reconstructed pre-patch headers, and intentionally retained residuals.
- **Verification and contributing:** [Bytecode-Verification-and-Contributing](Bytecode-Verification-and-Contributing) — how `verify_bytecode.py`, `references.tsv`, dual-compiler checks, `.editorconfig`, and GitHub Actions workflows enforce parity on `main`.
