# Research Dossier: `rn_wasp_has1` (Wasp HAS.1)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `rn_wasp_has1` (`original/aircraft/rn_wasp_has1.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/rn_wasp_has1_squadrons.ini` (`Default`: `ServiceDate=1964`; Royal Navy 829 NAS frigate flights and export navies, operational 1963/1964–1988)
- **Modeled Variant:** Westland Wasp HAS.1 shipborne MATCH (Medium-range Anti-submarine Torpedo-Carrying Helicopter) powered by a Rolls-Royce Nimbus 103/503 turboshaft (710 shp), quadricycle castoring deck undercarriage, APX-Bezu M260 roof-mounted gyro sight for AS.11/AS.12 missiles, no onboard search radar or dipping sonar, no chaff/flare dispenser, and no external drop tanks.
- **Mod Override File:** `mod/aircraft/rn_wasp_has1.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `LoadoutDate_ASWKiller` | None (not present) | `1974` | `usn_mk46_air`: `1967 / 1970` | UK Parliament Hansard (17 Feb 1972 & 10 Apr 1972) confirms Royal Navy procurement of US Mk 46 Mod 2 torpedoes in 1972 for fleet helicopter entry by 1974; Wasp carried a single centerline Mk 46 (230 kg) due to weight/endurance limits. |
| `LoadoutDate_AntiShip` | None (ungated) | `1968` | `fr_as12`: `- / 1960` | UK Parliament Hansard (8 Nov 1967) announced AS.12 introduction on Royal Navy frigate helicopters in 1968, confirmed operational in service by USNI Proceedings (March 1970); preserves `NATO\Don't Mess With Texas Blue 1981.ini` (`1981-10-16`). |

## Hardpoint Mapping

Per The Helicopter Museum and Navy Wings specifications, Wasp HAS.1 had an empty weight of 1,566 kg (3,452 lb; vanilla `EmptyMass=1566.0`), maximum takeoff weight (MTOW) of 2,495 kg (5,500 lb), and internal fuel of 155 Imp gal (~565 kg; vanilla `MaxFuel=773.5`, `MaxRange=263` nm). Under-fuselage belly crutches carried either 2x Mk 44 torpedoes (392 kg total; `Station1`/`Station2`), 2x Mk 11 conventional depth charges (272–290 kg; `Station1`/`Station2`), or a single centerline belly Mk 46 torpedo (230 kg; `Station9=0,-0.01315,0.01044`) or WE.177 nuclear depth bomb (absent in vanilla, logged in `docs/ASSET_GAPS.md`). Removable tubular side outriggers carried 4x Nord SS.11 (`Station3–6`) or 2x Nord AS.12 (`Station7–8`). Wasp HAS.1 never carried external drop tanks; vanilla `[WeaponSystem1Ferry]` mounted ahistorical Soviet `2x wp_fueltank400_w` (648 kg Mi-8/Mi-14 drop tanks, exceeding Wasp's MTOW by >365 kg — logged as `BUG-030` in `docs/GAME_BUGS.md`) and has been removed.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/rn_wasp_has1.ini` |
|---|---|---|---|
| `Station1` | Port Belly Crutch | Left Belly | `usn_mk44_air`, `rn_dc_mk11` |
| `Station2` | Starboard Belly Crutch | Right Belly | `usn_mk44_air`, `rn_dc_mk11` |
| `Station3` | Port Inner Outrigger | Left Inner Pylon | `fr_as11` |
| `Station4` | Starboard Inner Outrigger | Right Inner Pylon | `fr_as11` |
| `Station5` | Port Outer Outrigger | Left Outer Pylon | `fr_as11` |
| `Station6` | Starboard Outer Outrigger | Right Outer Pylon | `fr_as11` |
| `Station7` | Port AS.12 Outrigger | Left Inner Pylon AS.12 | `fr_as12` |
| `Station8` | Starboard AS.12 Outrigger | Right Inner Pylon AS.12 | `fr_as12` |
| `Station9` | Centerline Belly Cradle | Centerline Belly | `usn_mk46_air` (`ASWKiller`, 1974+) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=Pylons,Pylons_AS12`) | Clean (`SubModelsToHide=Pylons,Pylons_AS12`) | `HISTORICAL_VERIFIED` | Clean utility/deck-handling configuration with all side missile pylons removed. |
| `Ferry` | - | 2x `wp_fueltank400_w` | Removed | `HISTORICAL_VERIFIED` | Removed ahistorical Soviet Mi-8/Mi-14 external drop tanks (`648 kg`, `BUG-030`); Wasp HAS.1 had no external drop tanks (optional internal cabin ferry tank logged in `docs/ASSET_GAPS.md`; 0 mission contracts use `Ferry`). |
| `Default` | - | 2x `usn_mk44_air` | 2x `usn_mk44_air` | `HISTORICAL_VERIFIED` | Standard Royal Navy MATCH twin Mk 44 torpedo fit (392 kg total; Helicopter Museum; Naval Encyclopedia; Dyndal 2009). |
| `ASW` | - | 2x `usn_mk44_air` | 2x `usn_mk44_air` | `HISTORICAL_VERIFIED` | Standard twin Mk 44 torpedo MATCH loadout across 1964–1988 service (Helicopter Museum; Dyndal 2009). |
| `ASWKiller` | 1974 | Not present | 1x `usn_mk46_air` (`Station9` centerline) | `HISTORICAL_VERIFIED` | Historical single centerline belly Mk 46 Mod 2 torpedo carriage (`230 kg`, `LoadoutDate_ASWKiller=1974`) avoiding twin-Mk 46 weight/endurance overload (Naval Encyclopedia; Hansard 17 Feb 1972 & 10 Apr 1972). |
| `ASWBomb` | - | Not present | 2x `rn_dc_mk11` | `HISTORICAL_VERIFIED` | Standard Royal Navy Wasp HAS.1 conventional depth charge fit (`2x Mk 11 DC`, ~272–290 kg; Helicopter Museum; Dyndal 2009). |
| `AntiArmor` | - | 4x `fr_as11` (`SubModelsToHide=Pylons_AS12`) | 4x `fr_as11` (`SubModelsToHide=Pylons_AS12`) | `HISTORICAL_VERIFIED` | Early Royal Navy Wasp surface-attack missile fit prior to AS.12 service entry (Dyndal 2009; Naval Encyclopedia). |
| `AntiShip` | 1968 | 2x `fr_as12` (`SubModelsToHide=Pylons`) | 2x `fr_as12` (`SubModelsToHide=Pylons`) | `HISTORICAL_VERIFIED` | Primary Royal Navy frigate helicopter anti-ship fit from 1968 (`LoadoutDate_AntiShip=1968`; Hansard 8 Nov 1967; USNI Proceedings Mar 1970); fired in combat against ARA Santa Fe on 25 Apr 1982 (Naval Historical Foundation); preserves `NATO\Don't Mess With Texas Blue 1981.ini`. |

## Primary & Accredited Sources

1. UK Parliament Hansard, [Royal Navy (Surface-To-Surface Capability) (8 November 1967)](https://api.parliament.uk/historic-hansard/commons/1967/nov/08/royal-navy-surface-to-surface-capability) (Minister of Defence Roy Mason confirms AS.12 introduction on Royal Navy frigate helicopters in 1968).
2. UK Parliament Hansard, [Written Answers — Torpedoes (17 February 1972)](https://api.parliament.uk/historic-hansard/written-answers/1972/feb/17/torpedoes) & [Commons — Royal Navy (10 April 1972)](https://api.parliament.uk/historic-hansard/commons/1972/apr/10/royal-navy) (Royal Navy procurement of US Mk 46 Mod 2 lightweight ASW torpedo following Mk 31 cancellation).
3. U.S. Naval Institute Proceedings, [Notebook (March 1970)](https://www.usni.org/magazines/proceedings/1970/march/notebook) (citing *The Naval Engineering Review*, Winter 1969: confirms Wasp HAS.1 equipped with AS.12 wire-guided missiles operational on Leander, Tribal, and Rothesay frigates).
4. University of Glasgow PhD Thesis (G.L. Dyndal, 2009), [Maritime Air Power in the Cold War](https://theses.gla.ac.uk/1058/1/2009dyndalphd.pdf) (confirms Wasp HAS.1 carriage of Mk 44 torpedoes, Mk 11 depth charges, initial Nord SS.11, and subsequent AS.12).
5. The Helicopter Museum, [Westland Wasp HAS.1 XT443](https://www.helimuseum.com/restoration/restorwasp.html) (1963 service entry, 5,500 lb MTOW, Mk 44/Mk 46 torpedoes, Mk 11 depth charges, and 2x AS.12).
6. Naval Encyclopedia, [Rothesay-Class Frigate — MATCH Wasp HAS.1 Air Group](https://naval-encyclopedia.com/cold-war/uk/rothesay-class-frigate.php) (confirms Wasp HAS.1 ASW carriage of 2x Mk 44 or single 1x Mk 46 acoustic torpedo, 2x Mk 11 depth charges, or WE.177 600-lb nuclear depth bomb).
7. Naval Historical Foundation, [Go Find Him and Bring Me Back His Hat (August 2021)](https://navyhistory.org/2021/08/go-find-him-and-bring-me-back-his-hat/) (HMS Endurance and HMS Plymouth Wasps firing AS.12 missiles against ARA Santa Fe on 25 April 1982).

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 7 loadouts (`Empty`, `Default`, `ASW`, `ASWKiller`, `ASWBomb`, `AntiArmor`, `AntiShip`) plus `LoadoutDate_ASWKiller` (`1974`) and `LoadoutDate_AntiShip` (`1968`) selector gates on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, dead-center belly fit for the single `Mk-46 Mod 2` on `Station9` (`ASWKiller`) with clean side-pylon hiding, clean 2x `Mark XI` belly fit on `ASWBomb`, zero Soviet ferry drop tanks, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
