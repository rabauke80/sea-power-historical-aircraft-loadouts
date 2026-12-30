# Research Dossier: `usaf_f-4d` (F-4D)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usaf_f-4d` (`original/aircraft/usaf_f-4d.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1966|1990` (`original/aircraft/usaf_f-4d_squadrons.ini`, 11 squadrons)
- **Modeled Variant:** USAF McDonnell Douglas F-4D Phantom II (`AN/APQ-109` continuous-wave fire-control radar, `AN/ASQ-91` weapon release computer, no internal cannon, centerline `SUU-23/A` 20 mm gun pod with 1,200 rounds, `25x all_air_chaff_standard` chaff dispenser abstraction, boom aerial refueling). Active USAF tactical service from March 1966 through Air National Guard and Air Force Reserve retirement in 1990.
- **Mod Override File:** `mod/aircraft/usaf_f-4d.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usn_aim-9b\|1968,usaf_aim-9e\|1972,usaf_aim-9j\|1978,usaf_aim-9p\|1982,usn_aim-9l\|1986,usn_aim-9m` | `0,usn_aim-9b\|1968,usaf_aim-9e\|1972,usaf_aim-9j\|1978,usaf_aim-9p\|1982,usn_aim-9l\|1986,usn_aim-9m` | `usn_aim-9b`: 1955 / 1958; `usaf_aim-9e`: - / 1967; `usaf_aim-9j`: 1972 / 1975; `usaf_aim-9p`: - / 1978; `usn_aim-9l`: 1978 / 1982; `usn_aim-9m`: 1981 / 1986 | Kept unchanged. Early F-4Ds briefly deployed with AIM-4D Falcon in 1967 (logged in `docs/ASSET_GAPS.md`) before Project Rivet Haste restored Sidewinder wiring in 1968 (`AIM-9B/E`; DTIC ADA057002). `AIM-9J` received CSAF combat authorization on 8 June 1972 (DTIC ADA486826); `AIM-9P` deliveries began in 1978 (USAF Fact Sheet); USAF F-4 `AIM-9L` Group A kit installs began 1981-1982 (DTIC ADA077388); `AIM-9M` (`FOCDate=1986`) reflects secondary ANG F-4D interceptor fielding after active F-15/F-16/F-4E units. |
| `DateBased_Sparrow` | `0,usn_aim-7e\|1970,usn_aim-7e2\|1976,usn_aim-7e4\|1982,usn_aim-7f` | `0,usn_aim-7e\|1969,usn_aim-7e2\|1980,usn_aim-7f` | `usn_aim-7e`: - / 1963; `usn_aim-7e2`: - / 1969; `usn_aim-7f`: 1976 / 1980 | Removed ahistorical `usn_aim-7e4` (adapted exclusively for USN F-14A `AN/AWG-9` pulse-Doppler radar, never fielded on USAF F-4D). Aligned `usn_aim-7e2` to its 1969 `FOCDate` and USAF combat entry. Retained CW-compatible `usn_aim-7f` (DTIC ADA154911) at `1980` (`FOCDate=1980`) for late-service USAF/ANG F-4D interceptors; capped before `AIM-7M` because no primary source verifies `AIM-7M` fielding on ANG F-4Ds. |
| `DateBased_GBU` | - | `0,usaf_gbu-2\|1977,usn_gbu-10` | `usaf_gbu-2`: - / 1968; `usn_gbu-10`: - / 1977 | Added native `DateBased_GBU` progression for `StrikePrecision`: USAF F-4Ds operating `AN/AVQ-23 Pave Spike` (1974-1989, NMUSAF) employed 2,000-lb Paveway I (`usaf_gbu-2`) from 1974-1976 and transitioned to Paveway II (`usn_gbu-10`, `FOCDate=1977`) from 1977 onward (Joint Pub 3-09.1, DTIC ADA357420). |
| `LoadoutDate_StrikePrecision` | - | `1974` | `usaf_pave_spike`: - / - (1974 USAF IOC); `usaf_gbu-2`: - / 1968 | Added `1974` date gate matching `AN/AVQ-23 Pave Spike` USAF service entry (1974-1989 on USAF F-4D and F-4E per NMUSAF Fact Sheet), preventing premature self-lasing LGB carriage in 1966-1973 scenarios. |

## Hardpoint Mapping

Per T.O. 1F-4C-1 (1 Oct 1970), F-4D Block 33 operating weight is 29,800 lb (42,100 lb clean with full internal JP-4 fuel; 46,300 lb with 600-gal centerline tank; 47,500 lb with 2x 370-gal wing tanks; 51,800 lb with all three external tanks). Standard MTOW is 58,000 lb (26,308 kg) per USACE TSC 13-2 and the Holloman AFB USAF F-4 Fact Sheet (maximum external ordnance 16,000 lb across 9 hardpoints: 4 recessed fuselage Sparrow wells, wet centerline Stn 5, inboard wing pylons Stns 2 & 8 with MAU-12/A racks and twin Sidewinder rails, and wet outboard wing pylons Stns 1 & 9). Sea Power sets `EmptyMass=13,096 kg` (28,872 lb) and `MaxFuel=6,141 kg` (13,539 lb), giving a 42,410 lb clean wet baseline. Every modded loadout sits safely below the 58,000 lb MTOW even after adding real-world rack and dry-tank weights.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usaf_f-4d.ini` |
|---|---|---|---|
| `Station1` | Stn 1 (Left Outer Wing) | Left Wing Station Outer | Unused (outer wing wet pylon stores assigned to `Station15`) |
| `Station2` | Stn 9 (Right Outer Wing) | Right Wing Station Outer | Unused (outer wing wet pylon stores assigned to `Station16`) |
| `Station3` | Stn 2 (Left Inboard Wing) | Left Wing Station Inner | `usaf_m117\|TER117`, `DateBased_GBU\|GBU10`, `usaf_cbu-24\|TER`, `usn_agm-45\|LAU-34` |
| `Station4` | Stn 8 (Right Inboard Wing) | Right Wing Station Inner | `usaf_m117\|TER117`, `DateBased_GBU\|GBU10`, `usaf_cbu-24\|TER`, `usn_agm-45\|LAU-34` |
| `Station5` | Stn 5 (Centerline Fuselage) | Centerline Fuselage Station | `usaf_m117\|MER117` |
| `Station6` | Stn 3 (Left Forward Well) | Sparrow Station 1 Left Fw | `DateBased_Sparrow`, `usaf_alq-119\|PaveSpike`, `usaf_pave_spike\|PaveSpike` |
| `Station7` | Stn 7 (Right Forward Well) | Sparrow Station 2 Right Fw | `DateBased_Sparrow` |
| `Station8` | Stn 4 (Left Aft Well) | Sparrow Station 3 Left Back | `DateBased_Sparrow` |
| `Station9` | Stn 6 (Right Aft Well) | Sparrow Station 4 Right Back | `DateBased_Sparrow` |
| `Station10` | Stn 2 (Left Inboard Rail) | Sidewinder Station 1 | `DateBased_Sidewinder` |
| `Station11` | Stn 8 (Right Inboard Rail) | Sidewinder Station 2 | `DateBased_Sidewinder` |
| `Station12` | Stn 2 (Left Inboard Rail) | Sidewinder Station 3 | `DateBased_Sidewinder` |
| `Station13` | Stn 8 (Right Inboard Rail) | Sidewinder Station 4 | `DateBased_Sidewinder` |
| `Station14` | Stn 5 (Centerline Fuselage) | Centerline Drop Tank | `usaf_tank_600_f-4e`, `usaf_suu-23` |
| `Station15` | Stn 1 (Left Outer Wing) | Left Wing Drop Tank | `usaf_tank_370_f-4e` |
| `Station16` | Stn 9 (Right Outer Wing) | Right Wing Drop Tank | `usaf_tank_370_f-4e` |
| `Station17` | Stn 3 (Left Forward Well) | Pave Spike Pod | Unused (Pave Spike and ALQ-119 use `Station6`) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Clean | `HISTORICAL_VERIFIED` | Clean airframe with zero external stores or tanks (28,872 lb empty); matches `loadout_names.ini` contract. |
| `Ferry` | - | 1x `usaf_tank_600_f-4e` + 2x `usaf_tank_370_f-4e` | 1x `usaf_tank_600_f-4e` + 2x `usaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Standard three-tank USAF F-4D ferry fit (T.O. 1F-4C-1 quotes 51,800 lb; Sea Power plus dry tanks = 52,287 lb, 5,713 lb below 58,000 lb MTOW). |
| `Default` | - | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usaf_suu-23` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usaf_suu-23` | `HISTORICAL_VERIFIED` | Standard short-range USAF/ANG F-4D air-defense fit with centerline SUU-23/A 1,200-round 20 mm gun pod (T.O. 1F-4C-34-1-1; 46,928 lb max T.O.G.W.). Cleaned double comma and dead `FuelTanks_370` token in `SubModelsToHide`; inherits corrected `DateBased_Sparrow`. |
| `AirToAir` | - | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usaf_suu-23` + 2x `usaf_tank_370_f-4e` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usaf_suu-23` + 2x `usaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Classic Vietnam and Cold War USAF/ANG F-4D MiGCAP/CAP configuration (52,413 lb est. T.O.G.W., 5,587 lb below MTOW; T.O. 1F-4C-34-1-1, DTIC ADA486826). Cleaned double comma and dead `FuelTanks_370` token; inherits corrected `DateBased_Sparrow`. |
| `AirToAirLongRange` | - | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usaf_tank_600_f-4e` + 2x `usaf_tank_370_f-4e` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usaf_tank_600_f-4e` + 2x `usaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Standard three-tank long-range escort/interceptor fit replacing centerline SUU-23/A with 600-gal tank (55,065 lb est. T.O.G.W., 2,935 lb below MTOW; T.O. 1F-4C-1). Cleaned dead `FuelTanks_370` token; inherits corrected `DateBased_Sparrow`. |
| `CAS` | - | 2x `usaf_cbu-24\|TER` + 4x `DateBased_Sparrow` + 1x `usaf_suu-23` + 2x `usaf_tank_370_f-4e` | 2x `usaf_cbu-24\|TER` + 4x `DateBased_Sparrow` + 1x `usaf_suu-23` + 2x `usaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | 6x CBU-24 cluster bombs on inboard TERs (`SalvoFireAmount=usaf_cbu-24,2`) + centerline SUU-23/A + 4x Sparrow + 2x 370-gal tanks (54,820 lb est. T.O.G.W., 3,180 lb below MTOW). Verified in Project CHECO (DTIC ADA586117) and DTIC ADA612696 for USAF F-4D CAS and flak suppression. |
| `Strike` | - | 2x `usaf_m117\|TER117` + 1x `usaf_m117\|MER117` + 1x `usaf_alq-119\|PaveSpike` + 2x `usaf_tank_370_f-4e` | 2x `usaf_m117\|TER117` + 1x `usaf_m117\|MER117` + 1x `usaf_alq-119\|PaveSpike` + 2x `usaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | 8x M117 750-lb bombs shoulder-loaded (2x per inboard TER + 4x on centerline MER for fin/pylon clearance per T.O. 1F-4C-34-1-1 and NMUSAF M117 Fact Sheet) + forward-left `AN/ALQ-119` ECM pod + 2x 370-gal tanks (54,897 lb est. T.O.G.W., 3,103 lb below MTOW). Deduplicated `LAU-34_Left,LAU-34_Right` in `SubModelsToHide`; earlier 1966-1971 `ALQ-71/87/101` pods logged in `docs/ASSET_GAPS.md`. |
| `SEAD` | - | 2x `usn_agm-78\|AGM78` + 1x `usaf_alq-119\|PaveSpike` + 2x `DateBased_Sparrow` + 2x `usaf_tank_370_f-4e` | 2x `usn_agm-45\|LAU-34` + 1x `usaf_alq-119\|PaveSpike` + 2x `DateBased_Sparrow` + 2x `usaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Replaced ahistorical `AGM-78 Standard ARM` (standard USAF F-4D never fielded AGM-78 operationally; only 2 cancelled non-Standard-ARM prototype EF-4Ds were built per Hewitt SAAS Thesis) with `2x AGM-45 Shrike` on `LAU-34/A` launchers explicitly certified for standard F-4D in T.O. 1F-4C-34-1-1 (50,603 lb est. T.O.G.W., 7,397 lb below MTOW) and properly matching the already-unhidden `LAU-34_Left/Right` submodels. |
| `StrikePrecision` | 1974 | 2x `usaf_gbu-2\|GBU10` + 1x `usaf_pave_spike\|PaveSpike` + 2x `DateBased_Sparrow` + 2x `usaf_tank_370_f-4e` | 2x `DateBased_GBU\|GBU10` + 1x `usaf_pave_spike\|PaveSpike` + 2x `DateBased_Sparrow` + 2x `usaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Added `LoadoutDate_StrikePrecision=1974` matching `AN/AVQ-23 Pave Spike` USAF service entry (1974-1989 on USAF F-4D/E per NMUSAF) and upgraded bombs to `DateBased_GBU` (`usaf_gbu-2` Paveway I 1974-1976 -> `usn_gbu-10` Paveway II 1977+ per Joint Pub 3-09.1; 53,676 lb est. T.O.G.W., 4,324 lb below MTOW). |

## Primary & Accredited Sources

1. U.S. Air Force, [T.O. 1F-4C-1 Flight Manual: USAF Series F-4C, F-4D, and F-4E Aircraft (1 Oct 1970)](https://archive.org/details/t.o.1f4c1flightmanualf4cf4df4e01101970) (F-4D Block 33 operating weight 29,800 lb, clean wet 42,100 lb, 3-tank ferry 51,800 lb, external fuel tank configurations)
2. U.S. Air Force, [T.O. 1F-4C-34-1-1 Aircrew Weapons Delivery Manual (Non-Nuclear): F-4C, F-4D, and F-4E Aircraft (Mar 1970 / Chg 9 Jan 1973)](https://archive.org/details/f4cdennwdmanual) (F-4D hardpoints, SUU-23/A 1,200-round 20 mm pod, M117 shoulder loading, AGM-45 Shrike on LAU-34/A certification on standard F-4D)
3. U.S. Army Corps of Engineers Transportation Systems Center, [Military Aircraft Characteristics TSC 13-2 (Dec 2013 Rev. 2)](https://transportation.erdc.dren.mil/tsmcx/downloads/Military%20Aircraft%20Characteristics%20TSC%2013-2%20Dec%2013%20Rev%202.pdf) (F-4D 58,000 lb MTOW)
4. U.S. Air Force (Holloman AFB), [F-4 Phantom II Fact Sheet](https://www.holloman.af.mil/About/Fact-Sheets/Display/Article/317295/) (58,000 lb MTOW and 16,000 lb external ordnance baseline)
5. National Museum of the U.S. Air Force, [AN/AVQ-23 Pave Spike Fact Sheet](https://www.nationalmuseum.af.mil/Visit/Museum-Exhibits/Fact-Sheets/Display/Article/195741/anavq-23-pave-spike/) (1974-1989 USAF F-4D and F-4E operational service window)
6. National Museum of the U.S. Air Force, [Precision Guided Weapons in the Southeast Asia War](https://www.nationalmuseum.af.mil/Visit/Museum-Exhibits/Fact-Sheets/Display/Article/195858/getting-closer-precision-guided-weapons-in-the-southeast-asia-war/) (May 1968 F-4D Paveway I GBU-10 combat debut)
7. National Museum of the U.S. Air Force, [M117 General Purpose Bomb Fact Sheet](https://www.nationalmuseum.af.mil/Visit/Museum-Exhibits/Fact-Sheets/Display/Article/196039/m117-general-purpose-bomb/) (750-lb M117 GP bomb specifications and USAF Phantom employment)
8. U.S. Air Force, [AIM-9 Sidewinder Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104557/aim-9-sidewinder/) (AIM-9P 1978 deliveries, AIM-9L/M variants)
9. School of Advanced Airpower Studies (Maj. William A. Hewitt), [Planting the Seeds of SEAD: The Wild Weasel in Vietnam (Air University Press / GovInfo GOVPUB-D301-PURL-LPS39043)](https://www.govinfo.gov/content/pkg/GOVPUB-D301-PURL-LPS39043/pdf/GOVPUB-D301-PURL-LPS39043.pdf) (confirms only 2 cancelled prototype EF-4D aircraft were built and lacked operational AGM-78 Standard ARM capability)
10. Defense Technical Information Center (DTIC), [ADA154911: Joint Program Study — AIM-7M Sparrow](https://archive.org/details/DTIC_ADA154911) (AIM-7F dual-mode CW and pulse-Doppler guidance compatibility across F-4 radars)
11. Defense Technical Information Center (DTIC), [ADA486826: Air-to-Air Encounters in Southeast Asia](https://archive.org/details/DTIC_ADA486826) (8 June 1972 CSAF authorization of AIM-9J deployment and F-4D AIM-9E/J combat employment)
12. Defense Technical Information Center (DTIC), [ADA077388: Avionics Interface Data Summary for F-4E (Oct 1979)](https://archive.org/details/DTIC_ADA077388) (USAF F-4 AIM-9L Group A retrofit kit installation schedule 1981-1982)
13. Defense Technical Information Center (DTIC), [ADA057002: F-4C/D/E Historical Study](https://archive.org/details/DTIC_ADA057002) (Project Rivet Haste 1968-1969 F-4D Sidewinder retrofit and AIM-7E-2 fielding)
14. Defense Technical Information Center (DTIC), [ADA586117: Project CHECO — Tactical Air Employment of CBU-24](https://archive.org/details/DTIC_ADA586117) and [ADA612696: From Rolling Thunder to Linebacker](https://archive.org/details/DTIC_ADA612696) (USAF F-4D 6x CBU-24 CAS and flak-suppression loadouts)
15. Defense Technical Information Center (DTIC), [ADA357420: Joint Pub 3-09.1 Joint Laser Designation Procedures](https://archive.org/details/DTIC_ADA357420) (USAF F-4D/E Pave Spike and Paveway II GBU-10 employment)
16. Forecast International, [AN/ALQ-119(V) Electronic Countermeasures Pod Report (ARC_ID=633)](https://www.forecastinternational.com/archive/disp_pdf.cfm?ARC_ID=633) (1972 USAF F-4 combat introduction of AN/ALQ-119)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 9 loadouts (`Empty`, `Ferry`, `Default`, `AirToAir`, `AirToAirLongRange`, `CAS`, `Strike`, `SEAD`, `StrikePrecision(1974)`) plus `DateBased_Sparrow`, `DateBased_Sidewinder`, and `DateBased_GBU` tooltips on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, `SUU-23/A` 1,200-rd gun pod, 25 chaff, clean `2x AGM-45B` mounting on `LAU-34` rails in `SEAD`, flush `Pave_Spike_Adapter` mounting for `AN/ALQ-119` (`Strike`/`SEAD`) and `Pave Spike` (`StrikePrecision`), clean shoulder-loaded `8x M117` and `6x CBU-24` TER/MER clearance, and zero mod or aircraft errors/warnings in `Player.log`.
