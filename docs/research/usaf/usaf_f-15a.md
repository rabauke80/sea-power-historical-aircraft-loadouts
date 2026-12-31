# Research Dossier: `usaf_f-15a` (F-15A)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usaf_f-15a` (`original/aircraft/usaf_f-15a.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1972|1997` (`original/aircraft/usaf_f-15a_squadrons.ini`, 9 squadrons, US)
- **Modeled Variant:** McDonnell Douglas F-15A Eagle single-seat air superiority fighter (first flight July 1972, USAF IOC September 1975, first combat wing 1st TFW Langley AFB January 1976). Fitted with `AN/APG-63` pulse-Doppler radar, `AircraftRWR` (`AN/ALR-56`), internal `M61A1` 20 mm Vulcan cannon (`940` rounds), boom aerial refueling (`ReceiverSystems=Boom`), and no baseline `AN/ALE-45` chaff dispenser or `AN/ALQ-135` DECM (omitted on pre-MSIP baseline F-15As; `AN/ALE-45` was standard starting with F-15C/D `78-0468+` and retrofitted onto F-15As only in late-1980s MSIP).
- **Mod Override File:** `mod/aircraft/usaf_f-15a.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usaf_aim-9j\|1978,usaf_aim-9p\|1979,usn_aim-9l\|1985,usn_aim-9m` | `0,usaf_aim-9j\|1978,usn_aim-9l\|1983,usn_aim-9m` | `usaf_aim-9j`: 1972 / 1975; `usn_aim-9l`: 1978 / 1982; `usn_aim-9m`: 1981 / 1986 | USAF F-15As entered operational service in 1975–1976 armed with `AIM-9J`, conducted initial `AIM-9L` live firings in late 1977 and fielded `AIM-9L` at its `1978` USAF IOC (superseding the redundant 1-year `1978,usaf_aim-9p` export-oriented step), and transitioned to IRCCM `AIM-9M` in `1983` alongside `usaf_f-15c` ([USAF AIM-9 Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104557/aim-9-sidewinder/); [DTIC ADA476975](https://archive.org/details/DTIC_ADA476975); [DTIC ADA441696](https://archive.org/details/DTIC_ADA441696); [GAO LCD-78-430A](https://www.gao.gov/assets/lcd-78-430a.pdf)). |
| `DateBased_Sparrow` | `0,usn_aim-7e4\|1977,usn_aim-7f\|1984,usn_aim-7m` | `0,usn_aim-7f\|1983,usn_aim-7m` | `usn_aim-7f`: 1976 / 1980; `usn_aim-7m`: 1982 / 1985 | Removed ahistorical `usn_aim-7e4` (USN F-14 `AN/AWG-9`-only variant). Solid-state pulse-Doppler `AIM-7F` (`IOCDate=1976`) was the F-15A's primary medium-range AAM from combat entry in January 1976, followed by monopulse `AIM-7M` (`IOCDate=1982`) entering USAF operational service in `1982–1983` ([USAF AIM-7 Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104575/aim-7-sparrow/); [Air Force Almanac May 1978](https://www.airandspaceforces.com/app/uploads/2024/09/AFmag_1978_05.pdf); [DTIC ADA476975](https://archive.org/details/DTIC_ADA476975); [CBO Air Intercept Missiles (1982)](https://www.cbo.gov/sites/default/files/cbofiles/ftpdocs/51xx/doc5103/doc20-entire.pdf)). |

## Hardpoint Mapping

Per [T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) and [DTIC ADA126832](https://archive.org/details/DTIC_ADA126832), the F-15A has an operating empty weight of `27,500 lb` (`12,474 kg`; vanilla `EmptyMass=12701.0` kg), maximum takeoff gross weight of `56,000 lb` (`25,401 kg`), and internal usable fuel of `1,770 US gal` (`11,500 ± 450 lb` = `5,216 kg` JP-4; vanilla `MaxFuel=5250.0` kg). Up to three nominal `600 US gal` (`610 US gal` / `2,309 L` usable = `3,950 ± 250 lb` / `1,792 kg` JP-4; vanilla `usaf_tank_610_f-15` = `1,800 kg`) external tanks are carried on centerline `SUU-60/A` (Station 5) and wing `SUU-59/A` pylons (Stations 2 and 8), alongside four `LAU-114` Sidewinder rails on the wing pylon shoulders and four semi-recessed fuselage `LAU-106/A` Sparrow ejectors. Vanilla `Station3` and `Station4` are unused duplicate coordinate stubs matching `Station2`; all mounted wing rails (`Station1`/`Station2` outer, `Station5`/`Station6` inner) are symmetric.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usaf_f-15a.ini` |
|---|---|---|---|
| `Station1` | Station 2A (`LAU-114`) | Left Wing pylon outer | `DateBased_Sidewinder` |
| `Station2` | Station 8B (`LAU-114`) | Right Wing pylon outer | `DateBased_Sidewinder` |
| `Station3` | Unused vanilla stub | Right Wing pylon bottom (unused) | None (unused duplicate coordinate stub of `Station2`) |
| `Station4` | Unused vanilla stub | Right Wing pylon bottom (unused) | None (unused duplicate coordinate stub of `Station2`) |
| `Station5` | Station 2B (`LAU-114`) | Left Wing pylon inner | `DateBased_Sidewinder` |
| `Station6` | Station 8A (`LAU-114`) | Right Wing pylon inner | `DateBased_Sidewinder` |
| `Station7` | Station 4 (`LAU-106/A`) | Left Fuselage forwards | `DateBased_Sparrow` |
| `Station8` | Station 6 (`LAU-106/A`) | Right Fuselage forwards | `DateBased_Sparrow` |
| `Station9` | Station 3 (`LAU-106/A`) | Left Fuselage aft | `DateBased_Sparrow` |
| `Station10` | Station 7 (`LAU-106/A`) | Right Fuselage aft | `DateBased_Sparrow` |
| `Station11` | Station 5 (`SUU-60/A`) | Centreline | `usaf_tank_610_f-15` |
| `Station12` | Station 2 (`SUU-59/A`) | Left Wing Station | `usaf_tank_610_f-15` |
| `Station13` | Station 8 (`SUU-59/A`) | Right Wing Station | `usaf_tank_610_f-15` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Unchanged (Clean) | `HISTORICAL_VERIFIED` | Clean airframe with internal `M61A1` (`940` rds) and zero external fuel or stores, matching `loadout_names.ini` ([T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual)). |
| `Ferry` | - | None (missing in vanilla) | 3x `usaf_tank_610_f-15` (`Station11`, `Station12`, `Station13`) | `HISTORICAL_VERIFIED` | Added implicit `[WeaponSystem1Ferry]` matching `usaf_f-15c` and [T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) / [DTIC ADA126832](https://archive.org/details/DTIC_ADA126832) 3× `610 US gal` ferry fuel configuration (`3,600 gal` total fuel, ~`23,900 kg` < `25,401 kg` MTOW; logged in `docs/GAME_BUGS.md`). |
| `Default` | - | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` (reconciled chains) | `HISTORICAL_VERIFIED` | Standard clean air-superiority intercept configuration (`4x AIM-9J/L/M` + `4x AIM-7F/M` + `940` rds 20 mm) per [Air Force Almanac May 1979](https://www.airandspaceforces.com/app/uploads/2024/09/AFmag_1979_05.pdf) and [USAF F-15 Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104501/f-15-eagle/). |
| `AirToAir` | - | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` + 1x `usaf_tank_610_f-15` | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` + 1x `usaf_tank_610_f-15` (reconciled chains) | `HISTORICAL_VERIFIED` | Standard USAF Tactical Air Command single-centerline-tank CAP loadout (`~21,200 kg` < `25,401 kg` MTOW) per [T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) and [DTIC ADA476975](https://archive.org/details/DTIC_ADA476975). |
| `AirToAirLongRange` | - | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` + 3x `usaf_tank_610_f-15` | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` + 3x `usaf_tank_610_f-15` (reconciled chains) | `HISTORICAL_VERIFIED` | Standard 3-tank long-range CAP/escort configuration with 4x Sidewinder + 4x Sparrow (`~25,000 kg` < `25,401 kg` MTOW) per [T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) and [DTIC ADA126832](https://archive.org/details/DTIC_ADA126832). |

## Primary & Accredited Sources

1. U.S. Air Force, [T.O. 1F-15A-1: Flight Manual USAF Series F-15A/B/C/D Aircraft](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) (F-15A/C weights, internal and 610-gal external fuel capacities, stations, and `AN/ALE-45` applicability)
2. U.S. Air Force, [F-15 Eagle Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104501/f-15-eagle/) (first flight July 1972, IOC September 1975, first combat wing January 1976, 940-round M61A1, 4x AIM-9 + 4x AIM-7 armament)
3. U.S. Air Force, [AIM-7 Sparrow Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104575/aim-7-sparrow/) (AIM-7F 1976 USAF entry for F-15 and AIM-7M monopulse transition)
4. U.S. Air Force, [AIM-9 Sidewinder Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104557/aim-9-sidewinder/) (AIM-9J, AIM-9L, and AIM-9M USAF deployment history)
5. Air Force Wright Aeronautical Laboratories, [DTIC ADA126832: F-15 Fuel Quantity Data Analysis](https://archive.org/details/DTIC_ADA126832) (verbatim `T.O. 1F-15A-1` internal `11,500 ± 450 lb` and `610 gal` `3,950 ± 250 lb` JP-4 fuel tables)
6. Air Force History and Museums Program, [DTIC ADA476975: Sierra Hotel — Flying Air Force Fighters in the Decade After Vietnam](https://archive.org/details/DTIC_ADA476975) (F-15A operational combat entry with `AIM-7F` and `AIM-9J` followed by `AIM-9L`)
7. Defense Technical Information Center, [DTIC ADA140837: F-15 MSIP / TEWS & Countermeasures Program](https://archive.org/details/DTIC_ADA140837) (late-1980s MSIP retrofit timeline for `AN/ALE-45` on F-15A)
8. Defense Technical Information Center, [DTIC ADA441696: AIM-9L Operational Employment & F-15A Live-Fire Trials](https://archive.org/details/DTIC_ADA441696) (late-1977 initial F-15A `AIM-9L` firing and 1978 operational fielding)
9. U.S. Government Accountability Office, [GAO LCD-78-430A: Evaluation of Air-to-Air Missile Programs](https://www.gao.gov/assets/lcd-78-430a.pdf) (F-15A `AIM-7F` and `AIM-9J`/`AIM-9L` procurement and fielding)
10. Congressional Budget Office, [Past Trends in Procurement of Air Intercept Missiles (1982)](https://www.cbo.gov/sites/default/files/cbofiles/ftpdocs/51xx/doc5103/doc20-entire.pdf) (`AIM-7F` 1976, `AIM-7M` 1982, `AIM-9L` 1978, `AIM-9M` 1982–1983 operational dates)
11. Air Force Magazine, [Air Force Almanac (May 1978)](https://www.airandspaceforces.com/app/uploads/2024/09/AFmag_1978_05.pdf) and [Air Force Almanac (May 1979)](https://www.airandspaceforces.com/app/uploads/2024/09/AFmag_1979_05.pdf) (F-15A/B and `AIM-7F` / `AIM-9L` standard armament specifications)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 5 loadouts (`Empty`, `Ferry`, `Default`, `AirToAir`, `AirToAirLongRange`) plus `DateBased_Sparrow` (`AIM-7F / 1983: AIM-7M`) and `DateBased_Sidewinder` (`AIM-9J / 1978: AIM-9L / 1983: AIM-9M`) tooltips on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, `940` 20mm rounds, clean `Empty`, and flush 3x `610 US gal` drop tanks on new `Ferry` and `AirToAirLongRange` with zero clipping, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
