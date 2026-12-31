# Research Dossier: `usaf_f-15c` (F-15C)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usaf_f-15c` (`original/aircraft/usaf_f-15c.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1979|2025` (`original/aircraft/usaf_f-15c_squadrons.ini`, 14 squadrons, US)
- **Modeled Variant:** McDonnell Douglas F-15C Eagle single-seat air superiority fighter (first flight February 1979, USAF service entry 1979). Fitted with `AN/APG-63` radar, `AircraftRWR` (`AN/ALR-56`), `AircraftDECM_Late` (`AN/ALQ-135` ICS), internal `M61A1` 20 mm Vulcan cannon (`940` rounds), `US_AIR_CHAFF_DISP` (`AN/ALE-45`, `25x all_air_chaff_standard`), boom aerial refueling (`ReceiverSystems=Boom`), and increased internal fuel capacity (`+2,000 lb` over F-15A). Missing historical Conformal Fuel Tanks (FAST Packs) and 1991+ `AIM-120 AMRAAM` are logged as `OMITTED` in `docs/ASSET_GAPS.md`; vanilla line 79 `CruiseAltitude= ????` is logged as `UPSTREAM_OPEN` in `docs/GAME_BUGS.md`.
- **Mod Override File:** None (vanilla loadouts verified accurate)

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usn_aim-9l\|1983,usn_aim-9m` | Unchanged (`0,usn_aim-9l\|1983,usn_aim-9m`) | `usn_aim-9l`: 1978 / 1982; `usn_aim-9m`: 1981 / 1986 | F-15C entered USAF operational service in 1979 already armed with all-aspect `AIM-9L` (`IOCDate=1978`) and transitioned to IRCCM `AIM-9M` starting with 1983 deliveries ([T.O. 1F-15C-34-1-1](https://archive.org/details/F15CAndDAirToAirWeaponDeliveryManual); [USAF AIM-9 Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104557/aim-9-sidewinder/)). |
| `DateBased_Sparrow` | `0,usn_aim-7f\|1983,usn_aim-7m` | Unchanged (`0,usn_aim-7f\|1983,usn_aim-7m`) | `usn_aim-7f`: 1976 / 1980; `usn_aim-7m`: 1982 / 1985 | F-15C entered USAF service in 1979 armed with `AIM-7F` (`IOCDate=1976`) and transitioned to monopulse `AIM-7M` (`IOCDate=1982`) upon 1982–1983 USAF operational fielding ([T.O. 1F-15C-34-1-1](https://archive.org/details/F15CAndDAirToAirWeaponDeliveryManual); [USAF AIM-7 Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104575/aim-7-sparrow/); [CBO Air Intercept Missiles (1982)](https://www.cbo.gov/sites/default/files/cbofiles/ftpdocs/51xx/doc5103/doc20-entire.pdf)). |

## Hardpoint Mapping

Per [T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) and [T.O. 1F-15C-34-1-1](https://archive.org/details/F15CAndDAirToAirWeaponDeliveryManual), the F-15C has a maximum takeoff gross weight of `68,000 lb` (`30,844 kg`), internal usable fuel of `13,450 ± 480 lb` (`6,101 kg` JP-4; vanilla `MaxFuel=6103.0` kg), and carries up to three nominal `600 US gal` (`610 US gal` usable = `3,950 ± 250 lb` / `1,792 kg` JP-4; vanilla `usaf_tank_610_f-15` = `1,800 kg`) external tanks on centerline `SUU-60/A` and wing `SUU-59/A` pylons, four `LAU-114` Sidewinder wing rails, and four fuselage `LAU-106/A` Sparrow ejectors. Vanilla `Station3` and `Station4` are unused duplicate coordinate stubs matching `Station2`; all mounted wing stations are symmetric.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `original/aircraft/usaf_f-15c.ini` |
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
| `Empty` | - | Clean | Unchanged (Clean) | `HISTORICAL_VERIFIED` | Clean airframe with internal `M61A1` (`940` rds), `AN/ALE-45` chaff, and zero external stores, matching `loadout_names.ini` ([T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual)). |
| `Ferry` | - | 3x `usaf_tank_610_f-15` | Unchanged (3x `usaf_tank_610_f-15`) | `HISTORICAL_VERIFIED` | Standard 3-tank USAF ferry configuration (`Station11`, `Station12`, `Station13`, ~`24,800 kg` < `30,844 kg` MTOW) per [T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) and [Eglin AFB F-15C Fact Sheet](https://www.eglin.af.mil/Portals/56/documents/history/AFD-141104-028.pdf). |
| `Default` | - | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` + 1x `usaf_tank_610_f-15` | Unchanged | `HISTORICAL_VERIFIED` | Standard operational USAF F-15C air-superiority patrol load (`4x AIM-9L/M` + `4x AIM-7F/M` + centerline 610-gal tank) per [T.O. 1F-15C-34-1-1](https://archive.org/details/F15CAndDAirToAirWeaponDeliveryManual) and [AFNWC F-15 Fact Sheet](https://www.afnwc.af.mil/About-Us/Fact-Sheets/Article/2074655/f-15-eagle/). |
| `AirToAir` | - | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` + 1x `usaf_tank_610_f-15` | Unchanged | `HISTORICAL_VERIFIED` | Standard single-centerline-tank CAP loadout (~`22,000 kg` < `30,844 kg` MTOW) per [T.O. 1F-15C-34-1-1](https://archive.org/details/F15CAndDAirToAirWeaponDeliveryManual). |
| `AirToAirLongRange` | - | 4x `DateBased_Sidewinder` + 4x `DateBased_Sparrow` + 3x `usaf_tank_610_f-15` | Unchanged | `HISTORICAL_VERIFIED` | Standard 3-tank long-range CAP/escort configuration (~`25,900 kg` < `30,844 kg` MTOW) per [T.O. 1F-15A-1](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) and [T.O. 1F-15C-34-1-1](https://archive.org/details/F15CAndDAirToAirWeaponDeliveryManual). |

## Primary & Accredited Sources

1. U.S. Air Force, [T.O. 1F-15A-1: Flight Manual USAF Series F-15A/B/C/D Aircraft](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) (F-15C internal `13,450 ± 480 lb` fuel, 610-gal drop tanks, `68,000 lb` MTOW, and `AN/ALE-45` applicability)
2. U.S. Air Force, [T.O. 1F-15C-34-1-1: Aircrew Air-to-Air Weapon Delivery Manual F-15C/D](https://archive.org/details/F15CAndDAirToAirWeaponDeliveryManual) (`LAU-106/A` `AIM-7F`, `LAU-114` `AIM-9J/P/L`, and `M61A1` 940-round operational weapon delivery configurations)
3. Air Force Nuclear Weapons Center, [F-15 Eagle Fact Sheet](https://www.afnwc.af.mil/About-Us/Fact-Sheets/Article/2074655/f-15-eagle/) (F-15C 1979 service entry, `M61A1` 940 rounds, `AIM-7F/M`, `AIM-9L/M`, and 1991+ `AIM-120` capability)
4. Eglin AFB History Office, [F-15C Eagle Fact Sheet](https://www.eglin.af.mil/Portals/56/documents/history/AFD-141104-028.pdf) (1979 entry, CFT / FAST Pack provision, and 68,000 lb MTOW)
5. U.S. Air Force, [AIM-7 Sparrow Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104575/aim-7-sparrow/) and [AIM-9 Sidewinder Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104557/aim-9-sidewinder/) (`AIM-7F/M` and `AIM-9L/M` service dates)
6. Defense Technical Information Center, [DTIC ADA186474: AN/ALQ-135 Internal Countermeasures Set](https://archive.org/details/DTIC_ADA186474) (standard F-15C TEWS `AN/ALQ-135` suite)
7. Congressional Budget Office, [Past Trends in Procurement of Air Intercept Missiles (1982)](https://www.cbo.gov/sites/default/files/cbofiles/ftpdocs/51xx/doc5103/doc20-entire.pdf) (`AIM-7F` 1976, `AIM-7M` 1982, `AIM-9L` 1978, `AIM-9M` 1982–1983 operational dates)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors; vanilla-verified with no override file) on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 5 vanilla-verified loadouts (`Empty`, `Ferry`, `Default`, `AirToAir`, `AirToAirLongRange`) plus `DateBased_Sparrow` (`AIM-7F / 1983: AIM-7M`) and `DateBased_Sidewinder` (`AIM-9L / 1983: AIM-9M`) tooltips on 2026-12-31: confirmed `940` 20mm rounds, `25` Chaff, clean `Empty`, and flush 3x `610 US gal` drop tanks on `Ferry` and `AirToAirLongRange` with zero clipping, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
