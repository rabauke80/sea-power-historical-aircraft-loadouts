# Research Dossier: `usmc_av-8a` (AV-8C)

![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)

- **Sea Power Aircraft ID:** `usmc_av-8a` (`original/aircraft/usmc_av-8a.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1971|1987` (`original/aircraft/usmc_av-8a_squadrons.ini`, 7 squadrons: VMA-231, VMA-513, VMA-542, plus generic camouflages)
- **Modeled Variant:** USMC Hawker Siddeley AV-8A / upgraded AV-8C Harrier V/STOL light attack aircraft (102 single-seat AV-8As delivered 1971–1976; 47 converted to AV-8C standard between 1979 and 1984 with `AN/ALR-45F` RWR under OSIP 109-79, `AN/ALE-39` chaff/flare dispensers, and life-extension lift-improvement devices; retired 1987 as AV-8B entered fleet service). Armament baseline: twin ventral 30 mm ADEN Mk.4 cannon pods with 130 rounds each (`260` total `rn_cal_30mm`, matching NAVAIR 01-AV8A-75 para. 2-55) and `US_AIR_CHAFF_DISP` (`15x all_air_chaff_heavy`, modeling `AN/ALE-39`).
- **Status Notes:** Flagged `AUTHENTIC_FLAGGED` solely for `SEADAdvanced` (`2x usn_agm-122a` Sidearm + `3x usn_rockeye`, `1986`). VX-5 China Lake physically flight-tested AGM-122 Sidearm on AV-8C BuNo `158706` (September 1981) and `SEADAdvanced` is a required mission contract in `NATO\Red Madagascar 1985.ini`, but the FY 1986/87 Department of the Navy Weapons Procurement Justification (`ADA154936`) confirms initial FY 1986 production Sidearms were primarily allocated to USMC AH-1T/W attack helicopters with planned fixed-wing integration on AV-8B, F/A-18, and OV-10D rather than confirmed fleet AV-8C squadrons before 1987 retirement. All six other explicit loadouts and all three implicit loadouts are `HISTORICAL_VERIFIED`.
- **Mod Override File:** `mod/aircraft/usmc_av-8a.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usn_aim-9d\|1972,usn_aim-9g\|1974,usn_aim-9h\|1978,usn_aim-9l\|1986,usn_aim-9m` | Unchanged | `usn_aim-9d`: 1965 / 1969; `usn_aim-9g`: 1969 / 1972; `usn_aim-9h`: 1972 / 1974; `usn_aim-9l`: 1978 / 1982; `usn_aim-9m`: 1981 / 1986 | NAVAIR 01-AV8A-75 authorizes `AIM-9D/G/H` on outboard LAU-7/A rails from 1971–1974; FY 1984 DoN Justification (`OSIP 62-84`) verifies `AIM-9L` SEAM wiring provisions on AV-8C; `AIM-9M` (`FOCDate=1986`) entered USN/USMC deliveries from 1983 and remained plug-compatible on LAU-7/A through AV-8C retirement in 1987. |
| `LoadoutDate_SEADAdvanced` | `1986` | `1986` | `usn_agm-122a`: 1986 / -; `usn_rockeye`: - / 1968 | Matches `usn_agm-122a` vanilla `IOCDate=1986` and FY 1986 initial Sidearm production (168 missiles in FY86, 205 in FY87 per DoN FY86/87 Justification `ADA154936`). Retained to preserve the `NATO\Red Madagascar 1985.ini` contract. |

## Hardpoint Mapping

Per NAVAIR 01-AV8A-75 (15 June 1972, Change 1, 1 January 1973), the AV-8A/C has five external weapon stations (outboard wing Stations 1 and 5 wired for AIM-9 on ADU-299A/A + LAU-7/A rails; inboard wing Stations 2 and 4 plumbed for 120 US gal / 100 Imp gal combat drop tanks or 300 US gal ferry tanks; centerline Station 3 rated for bombs and dispensers). Vanilla `EmptyMass=6140.0 kg` (~13,536 lb operating empty weight with twin ADEN gun pods) and `MaxFuel=2295.0 kg` (~5,060 lb internal JP-5) align with NAVAIR 01-AV8A-75. Each `usaf_tank_230_av-8a` drop tank models the 120 US gal / 454 L combat tank (`Fuel=368 kg`, ~811 lb JP-5), not a 230-gal tank. Maximum external payload reached 5,000 lb (VTO) to 8,000 lb (STO).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usmc_av-8a.ini` |
|---|---|---|---|
| `Station1` | Station 1 (Port Outboard) | Left Wing Station Outer | `usn_mk-82`, `DateBased_Sidewinder\|AIM-9`, `usn_lau-10a\|LAU-10`, `usn_rockeye\|Rockeye`, `usn_agm-122a\|AIM-9` |
| `Station2` | Station 2 (Port Inboard, wet) | Left Wing Station Inner | `usaf_tank_230_av-8a\|Fueltank`, `usn_mk-83\|MK83`, `usn_mk-82`, `usn_rockeye\|Rockeye` |
| `Station3` | Station 3 (Centerline) | Centerline Station | `usn_mk-82`, `usn_rockeye\|Rockeye` |
| `Station4` | Station 4 (Starboard Inboard, wet) | Right Wing Station Inner | `usaf_tank_230_av-8a\|Fueltank`, `usn_mk-83\|MK83`, `usn_mk-82`, `usn_rockeye\|Rockeye` |
| `Station5` | Station 5 (Starboard Outboard) | Right Wing Station Outer | `usn_mk-82`, `DateBased_Sidewinder\|AIM-9`, `usn_lau-10a\|LAU-10`, `usn_rockeye\|Rockeye`, `usn_agm-122a\|AIM-9` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Clean airframe with twin 30 mm ADEN gun pods (130 rpg each) and chaff dispenser; meets Sea Power clean `Empty` contract. |
| `Ferry` | - | 2x `usaf_tank_230_av-8a\|Fueltank` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Inboard Stations 2 and 4 carrying 120 US gal (100 Imp gal) operational drop tanks (`Fuel=368 kg` each) per NAVAIR 01-AV8A-75. Dedicated 300 US gal ferry tanks are absent in vanilla v0.9.3 and logged in `docs/ASSET_GAPS.md`. |
| `Default` | - | 3x `usn_mk-82` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Standard 3x 500-lb Mk-82 LDGP carriage on Stations 1, 3, and 5 (~1,590 lb total) per NAVAIR 01-AV8A-75. |
| `AirToAir` | - | 2x `DateBased_Sidewinder\|AIM-9` + 2x `usaf_tank_230_av-8a\|Fueltank` | Unchanged | `HISTORICAL_VERIFIED` | Standard USMC amphibious deck-launched intercept / CAP configuration (outboard LAU-7/A rails + inboard 120-gal tanks) per NAVAIR 01-AV8A-75 and DoN FY84 OSIP 62-84. Preserves `NATO\Red Madagascar 1985.ini` `LoadoutVariant` contract. |
| `AntiShip` | - | 2x `usn_lau-10a\|LAU-10` + 2x `usn_mk-83\|MK83` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | NAVAIR 01-AV8A-75 clears Mk-83 1,000-lb LDGP on inboard Stations 2 and 4 and LAU-10A/A 5-inch Zuni pods (~618 lb loaded) on outboard Stations 1 and 5 (~3,236 lb total); authentic amphibious sea-control surface strike fit. |
| `Strike` | - | 3x `usn_mk-82` + 2x `usaf_tank_230_av-8a\|Fueltank` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Standard range-extended USMC bombing fit (3x 500-lb Mk-82 on Stations 1, 3, 5 + 2x 120-gal tanks on Stations 2, 4; ~3,210 lb total) per NAVAIR 01-AV8A-75. |
| `StrikeHeavy` | - | 5x `usn_mk-82` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Full 5-station Mk-82 LDGP carriage (~2,650 lb total) authorized across Stations 1–5 in NAVAIR 01-AV8A-75. |
| `SEAD` | - | 2x `usn_rockeye\|Rockeye` + 2x `usaf_tank_230_av-8a\|Fueltank` *(missing `SubModelsToHide=IRM_Rails`)* | 3x `usn_rockeye\|Rockeye` (Stn 1, 3, 5) + 2x `usaf_tank_230_av-8a\|Fueltank` (Stn 2, 4); added `SubModelsToHide=IRM_Rails` | `HISTORICAL_VERIFIED` | Fixed vanilla `BUG-017` where `IRM_Rails` remained visible while mounting Mk-20 Rockeye II on Stations 1 and 5, and populated centerline Station 3 (`3x Rockeye + 2x tank`, ~3,090 lb total) consistent with NAVAIR 01-AV8A-75 Figure 3-9 five-station Rockeye clearance and pre-ARM USMC flak-suppression doctrine. |
| `SEADAdvanced` | 1986 | 2x `usn_agm-122a\|AIM-9` + 3x `usn_rockeye\|Rockeye` | Unchanged | `AUTHENTIC_FLAGGED` | VX-5 China Lake flight-tested AGM-122 Sidearm on AV-8C BuNo `158706` (Sept 1981), and `SEADAdvanced` is a required `FlightDeck_ReadyUpTask` contract in `NATO\Red Madagascar 1985.ini`. Flagged because DoN FY86/87 Justification (`ADA154936`) allocated initial FY86 Sidearm production primarily to USMC AH-1T/W with planned future fixed-wing integration on AV-8B/F/A-18/OV-10D rather than confirmed fleet AV-8C squadrons before 1987 retirement. |
| `CAS` | - | 2x `usn_lau-10a\|LAU-10` + 2x `usaf_tank_230_av-8a\|Fueltank` + 1x `usn_rockeye\|Rockeye` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Classic USMC close air support fit (2x 5-inch Zuni pods outboard, 1x Mk-20 Rockeye centerline, 2x 120-gal drop tanks inboard) verified in NAVAIR 01-AV8A-75. Preserves `NATO\Red Madagascar 1985.ini` `FlightDeck_ReadyUpTask` contract. |

## Primary & Accredited Sources

1. Naval Air Systems Command, [NAVAIR 01-AV8A-75: Airborne Weapons/Stores Loading Manual — Navy Model AV-8A Aircraft (15 June 1972 / Change 1, 1 January 1973)](https://archive.org/details/NAVAIR01AV8A75) (130 rounds per 30 mm ADEN gun pod, 5 external stations, 120 US gal combat drop tanks, AIM-9D/G/H, LAU-10A/A Zuni, Mk-82, Mk-83, and Mk-20 Rockeye II carriage clearances)
2. Department of the Navy, [FY 1983 Aircraft Procurement, Navy Justification Book (DTIC ADA114941)](https://archive.org/details/DTIC_ADA114941) (AV-8A/C ECM and AN/ALE-39 chaff/flare dispenser provisions)
3. Department of the Navy, [FY 1984 Aircraft Procurement, Navy Justification Book (DTIC ADA126474)](https://archive.org/details/DTIC_ADA126474) (AV-8C OSIP 109-79 AN/ALR-45F RWR and OSIP 62-84 AIM-9L Sidewinder SEAM wiring)
4. Department of the Navy, [FY 1986/1987 Weapons Procurement, Navy Justification Book — AGM-122A Sidearm (DTIC ADA154936)](https://archive.org/details/DTIC_ADA154936) (FY86 initial Sidearm production Qty 168 / FY87 Qty 205; primary USMC AH-1 allocation and planned AV-8B/F/A-18/OV-10D integration)
5. Department of the Navy, [FY 1992/1993 RDT&E, Navy Budget Estimates Descriptive Summaries — AV-8B Harrier II (DTIC ADA235380)](https://archive.org/details/DTIC_ADA235380) (AGM-122A Sidearm software integration continuing on AV-8B through FY91)
6. Naval History and Heritage Command, [United States Naval Aviation 1910–1995, Part 10 (1970–1980)](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/pdf/PART10.PDF) and [Part 11 (1981–1990)](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/pdf/part11.pdf) (USMC AV-8A/C operational milestones, USS *Saipan* AV-8C trials Oct 1979, and AV-8B Jan 1985 IOC)
7. National Naval Aviation Museum, [AV-8C Harrier Collection Profile](https://www.history.navy.mil/content/history/museums/nnam/explore/collections/aircraft/a/av-8c-harrier0.html) (47 AV-8A to AV-8C conversions, AN/ALR-45F RWR, AN/ALE-39 dispensers, and 1987 USMC retirement)
8. U.S. Naval Institute, [Proceedings (May 1986): U.S. Naval Aircraft and Missile Development — 1985](https://www.usni.org/magazines/proceedings/1986/may/u-s-naval-aircraft-and-missile-development-1985) (AGM-122A Sidearm FY86 program status)
9. U.S. Department of Defense, [DoD 4120.15-L: Model Designation of Military Aerospace Vehicles](https://www.esd.whs.mil/Portals/54/Documents/DD/issuances/dodm/412015l.pdf) (official AV-8A/C and AGM-122A designations)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 10 loadouts (`Empty`, `Ferry`, `Default`, `AirToAir`, `AntiShip`, `Strike`, `StrikeHeavy`, `SEAD`, `SEADAdvanced`, `CAS`) plus `DateBased_Sidewinder` and `LoadoutDate_SEADAdvanced=1986` tooltips on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, `260` 30 mm rounds, `15` Chaff, flush 3D store fit across all five pylons including `SEAD` `IRM_Rails` hide and centerline `CBU-100` (`BUG-017` fixed), verified `BUG-019` (`871 l. Droptank` localization label on `usaf_tank_230_av-8a`), and confirmed zero mod or aircraft errors/warnings in `Player.log`.
