# TSL LegacyPC Script Differences

`TSL/Vanilla/` tracks the Steam default (`public`) Aspyr patch. This directory holds the four module scripts whose compiled `.ncs` in Steam's `legacypc` branch differs from `public` (Aspyr).

## Steam depots compared (AppID 208580)

- **`legacypc` (Windows):** depot `208581`, manifest `2341675484287465272` (`5,118` `.ncs` across `data/Scripts.bif` and `Modules/*.rim`; no `override/` directory).
- **`public` / Aspyr (Windows):** depot `208581`, manifest `4377184069201602877` (`5,120` `.ncs` across `data/Scripts.bif` and `Modules/*.rim`; `override/` contains only controller `.tga` textures, zero `.ncs`).

`data/Scripts.bif` (`612` scripts) is byte-for-byte identical between both depots.

## Scripts differing between `legacypc` and `public` (Aspyr)

| Container | Script | `legacypc` size / SHA-256 | `public` (Aspyr) size / SHA-256 | Difference |
|---|---|---|---|---|
| `262tel_s.rim` | `a_dojo_fight.nss` | `107,578` B / `87862e428016...` | `108,635` B / `9d5b11810e97...` | `legacypc` omits `RestoreDojoParty();` at the start of `main()`. |
| `262tel_s.rim` | `k_262_enter.nss` | `4,614` B / `aba20e24af4d...` | `4,614` B / `583a45a80ee5...` | `legacypc` checks `000_atriscs3 == 2` at the end of the `if`/`else` chain instead of before `000_Jedi_Found == 4`. |
| `306nar_s.rim` | `a_twinsfight.nss` | `1,627` B / `c54705d0f78d...` | `1,519` B / `41c5310f8e76...` | In `case 2`, `legacypc` wraps `ChangeToStandardFaction` in `AssignCommand(..., ActionDoCommand(...))`. |
| `711kor_s.rim` | `a_evil_kreia.nss` | `3,313` B / `f56e7282e4e4...` | `3,414` B / `25854e69d95e...` | In `case 4`, `legacypc` stops after spawning the first valid NPC among Handmaiden/Disciple/Visas/Mira/Mandalore and omits `g0t0`, `hk47`, and `hanharr` from `case 4` and `case 6`–`8`. |

`k_262_enter.nss`, `a_twinsfight.nss`, and `a_evil_kreia.nss` reproduce the `legacypc` `.ncs` byte-for-byte under both `odynsscomp` and `nwnnsscomp.exe`. `a_dojo_fight.nss` matches the `legacypc` script logic and compiles identically under both compilers (`107,620` B vs `107,578` B in `legacypc`; the 42-byte delta is three `CPTOPSP`/`MOVSP` pairs emitted inside `TSL/Vanilla/Data/Scripts/k_inc_generic.nss` for `bHealCurTarget && ...` and one other `&&` check).

## Scripts present only in `public` (Aspyr)

These two scripts exist in `public` (Aspyr) and `TSL/Vanilla/`, and do not exist in `legacypc`:

- `602dan_s.rim` — `TSL/Vanilla/Modules/602DAN_Dantooine_Khoonda_Plains/a_redemption.nss`
- `650dan_s.rim` — `TSL/Vanilla/Modules/650DAN_Dantooine_Rebuilt_Jedi_Enclave/massflourish.nss`
