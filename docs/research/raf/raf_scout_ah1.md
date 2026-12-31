# Research Dossier: `raf_scout_ah1` (Scout AH.1)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `raf_scout_ah1` (`original/aircraft/raf_scout_ah1.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/raf_scout_ah1_squadrons.ini` (`Default`: `ServiceDate=1963`; Army Air Corps & Royal Marines 3 CBAS utility / anti-tank helicopter, operational 1963–1994)
- **Modeled Variant:** Westland Scout AH.1 powered by a Rolls-Royce (Bristol Siddeley) Nimbus 101/102 turboshaft (derated to 685 shp), fitted with Avimo-Ferranti AF.120 roof-mounted stabilized optical sight for Nord SS.11 wire-guided anti-tank missiles (`4x`), no radar, no dipping sonar, no chaff/flare dispenser, and no external drop-tank plumbing.
- **Mod Override File:** `mod/aircraft/raf_scout_ah1.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `LoadoutDate_AntiArmor` | None (ungated) | `1971` | `fr_as11`: `- / 1956` | UK Parliament Hansard (3 Nov 1976) confirms the Nord SS.11 anti-tank guided missile entered operational BAOR service on the British Army Air Corps Scout AH.1 in 1971 (following 1969–1970 trials). |

## Hardpoint Mapping

Per the Historic Army Aircraft Flight (HAAF) Westland Scout AH.1 datasheet, the airframe had an empty weight of ~1,465 kg (3,230 lb; vanilla `EmptyMass=1465.0`), maximum all-up weight (MTOW) of 2,404 kg (5,300 lb), internal fuel capacity of 155 Imp gal (~565 kg; vanilla `MaxFuel=773.5`, `MaxRange=274` nm matching HAAF's 274 nm range), crew of 1 pilot plus up to 4 passengers, and removable tubular side outriggers cleared exclusively for 4x Nord SS.11 anti-tank missiles (4 x 30 kg = 120 kg) or twin fixed 7.62 mm L8A1 GPMG gun packs (absent in vanilla v0.9.3 and logged in `docs/ASSET_GAPS.md`). Vanilla `raf_scout_ah1.ini` inherited unused belly torpedo (`Station1`/`Station2`) and naval AS.12 (`Station7`/`Station8`) coordinates copy-pasted from `rn_wasp_has1.ini`; Scout AH.1 never carried naval AS.12 missiles or external drop tanks.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/raf_scout_ah1.ini` |
|---|---|---|---|
| `Station1` | Unused (Wasp belly heritage) | Left Belly | None |
| `Station2` | Unused (Wasp belly heritage) | Right Belly | None |
| `Station3` | Port Inner Outrigger | Left Inner Pylon | `fr_as11` |
| `Station4` | Starboard Inner Outrigger | Right Inner Pylon | `fr_as11` |
| `Station5` | Port Outer Outrigger | Left Outer Pylon | `fr_as11` |
| `Station6` | Starboard Outer Outrigger | Right Outer Pylon | `fr_as11` |
| `Station7` | Unused (Wasp AS.12 heritage) | Left Inner Pylon AS.12 | None (removed ahistorical `AntiShip`) |
| `Station8` | Unused (Wasp AS.12 heritage) | Right Inner Pylon AS.12 | None (removed ahistorical `AntiShip`) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=Pylons,Pylons_AS12`) | Clean (`SubModelsToHide=Pylons,Pylons_AS12`) | `HISTORICAL_VERIFIED` | Unarmed utility/reconnaissance configuration matching HAAF Scout AH.1 specifications and clean `Empty` contract; Scout AH.1 had no external drop tanks (`Ferry` remains absent). |
| `Default` | - | 4x `fr_as11` (`SubModelsToHide=Pylons_AS12`) | 4x `fr_as11` (`SubModelsToHide=Pylons_AS12`) | `HISTORICAL_VERIFIED` | Primary AAC and Royal Marines 3 CBAS armed configuration (4x Nord SS.11, 120 kg total stores, well within 2,404 kg MTOW; HAAF PDF; RAeS 2020-05 paper). |
| `AntiArmor` | 1971 | 4x `fr_as11` (`SubModelsToHide=Pylons_AS12`) | 4x `fr_as11` (`SubModelsToHide=Pylons_AS12`) | `HISTORICAL_VERIFIED` | Operational BAOR anti-tank missile fit on Scout AH.1 from 1971 (`LoadoutDate_AntiArmor=1971`; Hansard 3 Nov 1976; RAFHS Journal 54; employed in combat during the 1982 Falklands campaign). |
| `AntiShip` | - | 2x `fr_as12` (`SubModelsToHide=Pylons`) | Removed | `HISTORICAL_VERIFIED` | Ahistorical copy-paste from `rn_wasp_has1`; Scout AH.1 lacked the naval APX-Bezu gyro sight and never operationally carried Nord AS.12 (HAAF PDF; Helicopter Museum XP165). |

## Primary & Accredited Sources

1. Historic Army Aircraft Flight (HAAF), [Westland Scout AH.1 Datasheet PDF](https://haaf.uk/wp-content/uploads/2024/08/Westland-Scout.pdf) (1963 AAC entry, 685 shp Nimbus, 5,300 lb / 2,404 kg MTOW, 274 nm range, 4x Nord SS.11 anti-tank armament and twin fixed 7.62 mm GPMG option).
2. UK Parliament Hansard, [Written Answers — Missiles (3 November 1976)](https://api.parliament.uk/historic-hansard/written-answers/1976/nov/03/missiles) (confirms Nord SS.11 helicopter-borne anti-tank guided missile in operational BAOR service on Scout since 1971).
3. Royal Aeronautical Society, [Westland Attack Helicopters Paper (May 2020)](https://www.aerosociety.com/media/16819/paper-2020-05-smith-westland-attack-helicopters2.pdf) (Scout AH.1 / SS.11 anti-tank combination and replacement by Lynx/TOW).
4. Royal Air Force Historical Society, [Journal 54](https://www.rafmuseum.org.uk/documents/Research/RAF-Historical-Society-Journals/Journal-54.pdf) (1963 Scout service entry and 655 Squadron operational deployment with Nord SS.11).
5. The Helicopter Museum, [Westland Scout AH.1 XP165](https://helimuseum.com/heli.php?ident=scout) (airframe history and AAC operational profile).

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 3 loadouts (`Empty`, `Default`, `AntiArmor`) plus `LoadoutDate_AntiArmor` (`1971`) selector gate on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, `AntiShip` (AS.12) removed, clean 4x AS.11 outrigger fit, clean rack hiding on `Empty`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
