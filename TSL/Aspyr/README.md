# TSL Aspyr Patch Script Differences

`TSL/Vanilla/` tracks the original Obsidian `legacypc` release (Steam AppID `208580`, depot `208581`, manifest `2341675484287465272`, `5,118` `.ncs` scripts). This directory holds the six module scripts added or modified in Steam's default `public` Aspyr patch (depot `208581`, manifest `4377184069201602877`, `5,120` `.ncs` scripts; `override/` contains only controller `.tga` textures, zero `.ncs`).

`data/Scripts.bif` (`612` scripts) is byte-for-byte identical between both depots.

## Scripts modified in `public` (Aspyr)

| Container | Script | `legacypc` (`TSL/Vanilla/`) | `public` (`TSL/Aspyr/`) | Difference |
|---|---|---|---|---|
| `262tel_s.rim` | `a_dojo_fight.nss` (+ `k_inc_dojo.nss`) | `107,578` B / `87862e428016...` | `108,635` B / `9d5b11810e97...` | Aspyr adds `RestoreDojoParty();` at the start of `main()` and keeps three standalone `bValid;`/`bHealCurTarget;` expressions in `k_inc_dojo.nss`. |
| `262tel_s.rim` | `k_262_enter.nss` | `4,614` B / `aba20e24af4d...` | `4,614` B / `583a45a80ee5...` | Aspyr moves the `000_atriscs3 == 2` branch ahead of `000_Jedi_Found == 4`. |
| `306nar_s.rim` | `a_twinsfight.nss` | `1,627` B / `c54705d0f78d...` | `1,519` B / `41c5310f8e76...` | In `case 2`, Aspyr calls `ChangeToStandardFaction` directly instead of wrapping it in `AssignCommand(..., ActionDoCommand(...))`. |
| `711kor_s.rim` | `a_evil_kreia.nss` | `3,313` B / `f56e7282e4e4...` | `3,414` B / `25854e69d95e...` | In `case 4`, Aspyr spawns all eight remaining party members unconditionally and includes `g0t0`, `hk47`, and `hanharr` in `case 6`–`8`. |

## Scripts added in `public` (Aspyr)

These two scripts exist in `public` (Aspyr) and do not exist in `legacypc`:

- `602dan_s.rim` — `TSL/Aspyr/Modules/602DAN_Dantooine_Khoonda_Plains/a_redemption.nss`
- `650dan_s.rim` — `TSL/Aspyr/Modules/650DAN_Dantooine_Rebuilt_Enclave/massflourish.nss`
