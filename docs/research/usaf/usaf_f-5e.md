# Research Dossier: `usaf_f-5e` (F-5E)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usaf_f-5e` (`original/aircraft/usaf_f-5e.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1972` (`original/aircraft/usaf_f-5e_squadrons.ini`, 62 squadrons across US and 16 FMS operators: Brazil, Chile, Indonesia, Iran, Jordan, Malaysia, Mexico, Morocco, RoC, Saudi, South_Korea, Sudan, Switzerland, Thailand, Tunisia, and Vietnam)
- **Modeled Variant:** Northrop F-5E Tiger II light tactical fighter (first flight August 1972, initial deliveries 1973, USAF Aggressor and global FMS service 1973–2000s+). Fitted with `AN/APQ-153`/`159` radar, `AircraftRWR`, two nose-mounted `M39A2` 20 mm revolver cannons (`280` rounds per gun, `560` total), and `US_AIR_CHAFF_DISP` (`AN/ALE-40`, `25x all_air_chaff_standard`). Cleaned vanilla line 1 header typo (`DamageModel1[...]`) and removed orphaned `[WeaponSystem1CAS]` `SalvoFireAmount=usn_mk-82,2` (logged in `docs/GAME_BUGS.md`). Upstream vanilla bugs (liter-valued `MaxFuel=2563.0` and ahistorical base asset `usaf_tank_370_f-5.ini`) are logged in `docs/GAME_BUGS.md`, and the missing real `275 US gal` F-5E centerline drop tank is logged as `OMITTED` in `docs/ASSET_GAPS.md`.
- **Mod Override File:** `mod/aircraft/usaf_f-5e.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | Missing (hardcoded `usaf_aim-9p`) | `0,usaf_aim-9j\|1978,usaf_aim-9p` | `usaf_aim-9j`: 1972 / 1975; `usaf_aim-9p`: - / 1978 | Vanilla hardcoded `usaf_aim-9p` (`FOCDate=1978`) on a `ServiceDate=1972` aircraft. F-5E entered service in 1972–1973 with `AIM-9J` (`IOCDate=1972`) and transitioned to export-standard `AIM-9P` in `1978` ([T.O. 1F-5E-34-1-1](https://archive.org/details/T.O.1F5E34111980NNWeaponsDelivery); [SIPRI Yearbook 1979](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201979.pdf); [Swiss Air Force F-5E/F Fact Sheet](https://www.newsd.admin.ch/newsd/message/attachments/20173.pdf)). |
| `LoadoutDate_CAS` | `1972` | `1976` | `usn_agm-65b`: - / 1975 | Vanilla `1972` predated both `usn_agm-65b` (`FOCDate=1975`) and F-5E Maverick integration under the `1976` Peace Hawk IV program for Royal Saudi Air Force F-5Es ([Reagan Library Saudi Maverick Fact Sheet](https://www.reaganlibrary.gov/sites/default/files/2025-04/40-219-6927378-022-006-2025.pdf); [DTIC ADA047435](https://archive.org/details/DTIC_ADA047435)). |

## Hardpoint Mapping

Per [T.O. 1F-5E-1 (1978)](https://archive.org/details/F5EFFlightManual), [T.O. 1F-5E-1 (1984)](https://archive.org/details/T.O.1F5E11984OCR), and [T.O. 1F-5E-34-1-1 (1980)](https://archive.org/details/T.O.1F5E34111980NNWeaponsDelivery), the F-5E has an empty weight of `4,392 kg` (`9,683 lb`), internal usable fuel of `677 US gal` (`4,400–4,511 lb` / `1,996–2,046 kg` JP-4; `4,604–4,719 lb` / `2,088–2,140 kg` JP-5; vanilla `MaxFuel=2563.0` erroneously enters liters instead of kg), and a maximum takeoff gross weight of `24,722 lb` (`11,214 kg`). Authorized external tanks are strictly `150 US gal` (`442–463 kg` usable; vanilla `usaf_tank_150_f-5` = `465 kg`) on centerline and inboard wing pylons, and `275 US gal` (`805–842 kg` usable, absent in vanilla) on centerline only; the vanilla `usaf_tank_370_f-5` (`1,148 kg` / `370 US gal`) never existed on F-5E and is replaced by historically authorized `usaf_tank_150_f-5|CenterFT`. Outboard pylons are rated to `1,000 lb`, supporting `M117` (`824 lb`) and `AGM-65B` + modified 14-in-lug `LAU-117/A` (`592 lb` total per [US Patent 4745840](https://patents.google.com/patent/US4745840)).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usaf_f-5e.ini` |
|---|---|---|---|
| `Station1` | Station 1 (Wingtip) | Left Wingtip | `DateBased_Sidewinder` |
| `Station2` | Station 7 (Wingtip) | Right Wingtip | `DateBased_Sidewinder` |
| `Station3` | Station 2 (W.S. 114.5) | Left Outer Wing | `usaf_m117\|M117`, `usn_agm-65b\|LAU-117` |
| `Station4` | Station 6 (W.S. 114.5) | Right Outer Wing | `usaf_m117\|M117`, `usn_agm-65b\|LAU-117` |
| `Station5` | Station 3 (W.S. 85, wet) | Left Inner Wing | `usaf_tank_150_f-5\|WingFT`, `usaf_m117\|M117` |
| `Station6` | Station 5 (W.S. 85, wet) | Right Inner Wing | `usaf_tank_150_f-5\|WingFT`, `usaf_m117\|M117` |
| `Station7` | Station 4 (Centerline, wet) | Centerline | `usaf_tank_150_f-5\|CenterFT`, `usn_mk-82\|MER` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Unchanged (Clean) | `HISTORICAL_VERIFIED` | Clean airframe with internal `2x M39A2` (`560` rds), `AN/ALE-40` chaff, and all pylons/racks hidden ([T.O. 1F-5E-1 1984](https://archive.org/details/T.O.1F5E11984OCR)). |
| `Ferry` | - | 2x `usaf_tank_150_f-5\|WingFT` + 1x `usaf_tank_370_f-5\|CenterFT` | 2x `usaf_tank_150_f-5\|WingFT` + 1x `usaf_tank_150_f-5\|CenterFT` | `HISTORICAL_VERIFIED` | Replaced ahistorical `370 gal` tank with authorized `3x 150 US gal` ferry configuration (`450 US gal` external fuel) per [T.O. 1F-5E-1 (1978)](https://archive.org/details/F5EFFlightManual) and [T.O. 1F-5E-1 (1984)](https://archive.org/details/T.O.1F5E11984OCR). |
| `Default` | - | 2x `usaf_aim-9p` + 2x `usaf_tank_150_f-5\|WingFT` | 2x `DateBased_Sidewinder` + 2x `usaf_tank_150_f-5\|WingFT` | `HISTORICAL_VERIFIED` | Standard twin-wing-tank CAP loadout updated with `DateBased_Sidewinder` (`AIM-9J` -> `AIM-9P`) per [T.O. 1F-5E-34-1-1](https://archive.org/details/T.O.1F5E34111980NNWeaponsDelivery). |
| `AirToAir` | - | 2x `usaf_aim-9p` | 2x `DateBased_Sidewinder` | `HISTORICAL_VERIFIED` | Clean dogfight / point-defense interceptor configuration updated with `DateBased_Sidewinder` ([T.O. 1F-5E-34-1-1](https://archive.org/details/T.O.1F5E34111980NNWeaponsDelivery); [Swiss Air Force F-5E/F Fact Sheet](https://www.newsd.admin.ch/newsd/message/attachments/20173.pdf)). |
| `AirToAirLongRange` | - | 2x `usaf_aim-9p` + 2x `usaf_tank_150_f-5\|WingFT` + 1x `usaf_tank_370_f-5\|CenterFT` | 2x `DateBased_Sidewinder` + 2x `usaf_tank_150_f-5\|WingFT` + 1x `usaf_tank_150_f-5\|CenterFT` | `HISTORICAL_VERIFIED` | Standard 3× 150-gal long-range CAP/escort configuration with `DateBased_Sidewinder` ([T.O. 1F-5E-1 1984](https://archive.org/details/T.O.1F5E11984OCR)). |
| `Strike` | - | 2x `usaf_aim-9p` + 4x `usaf_m117\|M117` + 1x `usaf_tank_370_f-5\|CenterFT` | 2x `DateBased_Sidewinder` + 4x `usaf_m117\|M117` + 1x `usaf_tank_150_f-5\|CenterFT` | `HISTORICAL_VERIFIED` | [T.O. 1F-5E-34-1-1](https://archive.org/details/T.O.1F5E34111980NNWeaponsDelivery) p. 1-89 explicitly clears `M117` (`824 lb`) on all four wing pylons alongside wingtip `AIM-9` and a centerline `150 US gal` tank (`~8,640 kg` < `11,214 kg` MTOW). |
| `StrikeLongRange` | - | 2x `usaf_aim-9p` + 2x `usaf_tank_150_f-5\|WingFT` + 1x `usn_mk-82\|MER` | 2x `DateBased_Sidewinder` + 2x `usaf_tank_150_f-5\|WingFT` + 1x `usn_mk-82\|MER` | `HISTORICAL_VERIFIED` | Standard F-5E long-range strike configuration (`5x Mk-82` on centerline `BRU-27/A` MER + `2x 150 US gal` wing tanks + `2x` wingtip Sidewinders) per [T.O. 1F-5E-1 (1984)](https://archive.org/details/T.O.1F5E11984OCR) and [T.O. 1F-5E-34-1-1](https://archive.org/details/T.O.1F5E34111980NNWeaponsDelivery). |
| `CAS` | 1976 | 2x `usaf_aim-9p` + 2x `usn_agm-65b\|LAU-117` + 1x `usaf_tank_370_f-5\|CenterFT` (orphan `SalvoFireAmount=usn_mk-82,2`) | 2x `DateBased_Sidewinder` + 2x `usn_agm-65b\|LAU-117` + 1x `usaf_tank_150_f-5\|CenterFT` | `HISTORICAL_VERIFIED` | `2x AGM-65B Maverick` on modified 14-in-lug `LAU-117/A` rails (`592 lb` < `1,000 lb` outboard pylon limit) + centerline `150 US gal` tank + `2x` wingtip Sidewinders; date-gated to `1976` Peace Hawk IV integration and stripped orphan `SalvoFireAmount=usn_mk-82,2` ([Reagan Library Saudi Maverick Fact Sheet](https://www.reaganlibrary.gov/sites/default/files/2025-04/40-219-6927378-022-006-2025.pdf); [DTIC ADA047435](https://archive.org/details/DTIC_ADA047435); [US Patent 4745840](https://patents.google.com/patent/US4745840)). |

## Primary & Accredited Sources

1. U.S. Air Force, [T.O. 1F-5E-1: Flight Manual USAF Series F-5E/F Aircraft (1978)](https://archive.org/details/F5EFFlightManual) and [T.O. 1F-5E-1: Flight Manual USAF Series F-5E/F Aircraft (1984)](https://archive.org/details/T.O.1F5E11984OCR) (weights, `677 US gal` internal fuel, `150 US gal` and `275 US gal` external tank limits, `BRU-27/A` centerline MER, and `1,000 lb` outboard pylon rating)
2. U.S. Air Force, [T.O. 1F-5E-34-1-1: Aircrew Nonnuclear Weapons Delivery Manual F-5E/F (1980)](https://archive.org/details/T.O.1F5E34111980NNWeaponsDelivery) (authorized `AIM-9B/E/J/N/P`, `M117` compatibility on all pylons, `Mk-82` MER, and `LAU-3/A`)
3. Ronald Reagan Presidential Library, [Saudi F-5E Maverick Sale Fact Sheet (Peace Hawk IV, 1976)](https://www.reaganlibrary.gov/sites/default/files/2025-04/40-219-6927378-022-006-2025.pdf) (`1976` Peace Hawk IV `AGM-65` Maverick integration on Royal Saudi Air Force F-5Es)
4. Defense Technical Information Center, [DTIC ADA047435: AGM-65 Maverick Integration on F-5E](https://archive.org/details/DTIC_ADA047435) (1976–1977 F-5E Maverick integration and testing)
5. U.S. Patent Office / Varo Inc., [US Patent 4745840: Missile Launcher Suspension Adapter (LAU-117/A)](https://patents.google.com/patent/US4745840) (modified 14-inch lug-spacing `LAU-117/A` single-rail Maverick launcher for F-5E pylons)
6. Defense Technical Information Center, [DTIC ADA241096: AN/ALE-40 Countermeasures Dispenser System](https://archive.org/details/DTIC_ADA241096) (operational `AN/ALE-40` chaff/flare installation on F-5E/F)
7. Swiss Federal Department of Defence (VBS), [Leistungsspektrum Northrop F-5E/F Tiger II](https://www.newsd.admin.ch/newsd/message/attachments/20173.pdf) (F-5E `AIM-9P` standard export Sidewinder configuration)
8. Stockholm International Peace Research Institute, [SIPRI Yearbook 1979](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201979.pdf) and [SIPRI Yearbook 1980](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201980.pdf) (1970s FMS `AIM-9J`/`AIM-9P` deliveries for F-5E/F fleets)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 8 loadouts (`Empty`, `Ferry`, `Default`, `AirToAir`, `AirToAirLongRange`, `Strike`, `StrikeLongRange`, `CAS`) plus `DateBased_Sidewinder` (`AIM-9J / 1978: AIM-9P`) tooltip on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, `560` 20mm rounds, `25` Chaff, clean `Empty`, and flush centerline `usaf_tank_150_f-5|CenterFT` fit on `Station7` in `AirToAirLongRange`, `Strike`, `CAS`, and 3-tank `Ferry` with zero clipping or gaps, and confirmed zero mod or aircraft errors/warnings in `Player.log` (unrelated upstream vanilla Swiss thumbnail / IRIAF default skin mismatch logged as `BUG-043`).
