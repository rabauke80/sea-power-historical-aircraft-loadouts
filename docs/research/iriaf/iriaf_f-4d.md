# Research Dossier: `iriaf_f-4d` (F-4D IRIAF)

![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)

- **Sea Power Aircraft ID:** `iriaf_f-4d` (`original/aircraft/iriaf_f-4d.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1968` (`original/aircraft/iriaf_f-4d_squadrons.ini`, 2 squadrons: 63rd TFS, 103rd TFS)
- **Modeled Variant:** Imperial Iranian Air Force / Islamic Republic of Iran Air Force McDonnell Douglas F-4D Phantom II (`AN/APQ-109` radar, no internal cannon — relies on centerline `SUU-23/A` 20 mm Vulcan gun pod, `25x all_air_chaff_standard` chaff dispenser abstraction, boom aerial refueling). Thirty-two F-4Ds were delivered to Iran in 1968–1969 (U.S. Senate Foreign Relations Committee, July 1976) and remained in frontline IRIAF combat service throughout the 1980–1988 Iran–Iraq War.
- **Status Notes:** `AUTHENTIC_FLAGGED` — Iran's 1974–1975 FMS Paveway I laser-guided bomb integration on IIAF F-4Ds used the rear-cockpit `AN/AVQ-9` Pave Light / Zot designator rather than the external `AN/AVQ-23` Pave Spike pod (which was cleared on IIAF F-4Es, not F-4Ds). Because vanilla Sea Power v0.9.3 does not model an internal `AN/AVQ-9` designator, `StrikePrecision` retains `usaf_pave_spike` as an authentic date-gated (`1974`) substitute and logs `AN/AVQ-9` in `docs/ASSET_GAPS.md`.
- **Mod Override File:** `mod/aircraft/iriaf_f-4d.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | - (static `usaf_aim-9e`) | `0,usaf_aim-9e\|1974,usaf_aim-9j\|1978,usaf_aim-9p` | `usaf_aim-9e`: - / 1967; `usaf_aim-9j`: 1972 / 1975; `usaf_aim-9p`: - / 1978 | Added full Iranian USAF-family Sidewinder progression: initial 1968 F-4D deliveries used `AIM-9E`, transitioning to `AIM-9J` in 1974–1975 and `AIM-9P` in 1978 (U.S. Senate Foreign Relations Committee 1976; SIPRI Yearbook 1976/1979; Key.Aero). Iran never received `AIM-9L/M` due to the 1979 revolution and U.S. arms embargo. |
| `DateBased_Sparrow` | - (static `usn_aim-7e`) | `0,usn_aim-7e\|1972,usn_aim-7e2` | `usn_aim-7e`: - / 1963; `usn_aim-7e2`: - / 1969 | Added `AIM-7E-2` Dogfight Sparrow transition at `1972` matching early-1970s IIAF deliveries (SIPRI Yearbook 1976; Key.Aero). Iran's `AN/APQ-109` F-4Ds did not receive `AIM-7F/M`. |
| `LoadoutDate_CAS` | - | `1972` | `raf_bl755`: - / 1972 | Added `1972` date gate matching `raf_bl755` `FOCDate=1972` and UK BL755 export sales to Iran (Cluster Munition Monitor UK profile; Mofid 1990 SIPRI table). |
| `LoadoutDate_StrikePrecision` | - | `1974` | `usaf_gbu-2`: - / 1968; `usaf_pave_spike`: - / - (1974 USAF IOC) | Added `1974` date gate matching 1974–1975 IIAF Paveway I LGB acquisition and `AN/AVQ-23` Pave Spike service entry (U.S. Senate Foreign Relations Committee 1976; NMUSAF Pave Spike Fact Sheet). |
| `LoadoutDate_SEAD` | - | `1978` | `usn_agm-45`: - / 1965 | Added `1978` date gate matching documented pre-revolution IIAF `AGM-45 Shrike` deliveries (`~150` missiles delivered 1978 before the 1979 cancellation of the remaining 1,000-missile order; Forecast International AGM-45; SIPRI Yearbook 1979). |

## Hardpoint Mapping

Per T.O. 1F-4C-1 (1 Oct 1970) and T.O. 1F-4C-34-1-1 (Mar 1970 / Chg 9 Jan 1973), the F-4D has an operating weight of ~30,200 lb, internal fuel capacity of 1,986 US gal (12,909–13,539 lb / 6,141 kg in Sea Power), and **58,000 lb** (26,308 kg) maximum takeoff gross weight (MTOW). Sea Power sets `EmptyMass=13,096 kg` (28,872 lb) and `MaxFuel=6,141 kg` (13,539 lb), yielding a 42,410 lb clean wet baseline. All external drop tanks (`Ferry`, `AirToAir`, `Strike`, `StrikePrecision`, `SEAD`) were standardized from mismatched `usaf_tank_*` assets to native Iranian-painted `iriaf_tank_600_f-4e` (`1,850 kg`) and `iriaf_tank_370_f-4e` (`1,140 kg`). Cleaned malformed `,,` and dead `FuelTanks_370` tokens in `Default`/`AirToAir`/`AirToAirLongRange`, deduplicated `LAU-34_Left,LAU-34_Right` in `Strike`, and added `SalvoFireAmount=raf_bl755,1` in `CAS` to match `iriaf_f-4e`. Every modded loadout remains well below 58,000 lb MTOW. Zero vanilla mission contracts reference `iriaf_f-4d`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/iriaf_f-4d.ini` |
|---|---|---|---|
| `Station1` | Stn 1 (Left Outer Wing) | Left Wing Station Outer | Unused (outer wing wet tank assigned to `Station15`) |
| `Station2` | Stn 9 (Right Outer Wing) | Right Wing Station Outer | Unused (outer wing wet tank assigned to `Station16`) |
| `Station3` | Stn 2 (Left Inboard Wing) | Left Wing Station Inner | `usaf_m117\|TER117`, `usaf_gbu-2\|GBU10`, `raf_bl755\|TERBL755`, `usn_agm-45\|LAU-34` |
| `Station4` | Stn 8 (Right Inboard Wing) | Right Wing Station Inner | `usaf_m117\|TER117`, `usaf_gbu-2\|GBU10`, `raf_bl755\|TERBL755`, `usn_agm-45\|LAU-34` |
| `Station5` | Stn 5 (Centerline Fuselage) | Centerline Fuselage Station | `usaf_m117\|MER117` |
| `Station6` | Stn 3 (Left Forward Well) | Sparrow Station 1 Left Fw | `DateBased_Sparrow`, `usaf_alq-119\|PaveSpike`, `usaf_pave_spike\|PaveSpike` |
| `Station7` | Stn 7 (Right Forward Well) | Sparrow Station 2 Right Fw | `DateBased_Sparrow` |
| `Station8` | Stn 4 (Left Aft Well) | Sparrow Station 3 Left Back | `DateBased_Sparrow` |
| `Station9` | Stn 6 (Right Aft Well) | Sparrow Station 4 Right Back | `DateBased_Sparrow` |
| `Station10` | Stn 2 (Left Inboard Rail) | Sidewinder Station 1 | `DateBased_Sidewinder` |
| `Station11` | Stn 8 (Right Inboard Rail) | Sidewinder Station 2 | `DateBased_Sidewinder` |
| `Station12` | Stn 2 (Left Inboard Rail) | Sidewinder Station 3 | `DateBased_Sidewinder` |
| `Station13` | Stn 8 (Right Inboard Rail) | Sidewinder Station 4 | `DateBased_Sidewinder` |
| `Station14` | Stn 5 (Centerline Fuselage) | Centerline Drop Tank / Gun Pod | `iriaf_tank_600_f-4e`, `usaf_suu-23` |
| `Station15` | Stn 1 (Left Outer Wing) | Left Wing Drop Tank | `iriaf_tank_370_f-4e` |
| `Station16` | Stn 9 (Right Outer Wing) | Right Wing Drop Tank | `iriaf_tank_370_f-4e` |
| `Station17` | Stn 3 (Left Forward Well) | Pave Spike Pod | Unused (`Pave Spike` and `ALQ-119` mount on `Station6`) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Clean | `HISTORICAL_VERIFIED` | Clean airframe with zero external stores or tanks (28,872 lb empty); matches `loadout_names.ini` contract. |
| `Ferry` | - | 1x `usaf_tank_600_f-4e` + 2x `usaf_tank_370_f-4e` | 1x `iriaf_tank_600_f-4e` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Standard three-tank F-4D ferry configuration (52,515 lb est. T.O.G.W., 5,485 lb below 58,000 lb MTOW; T.O. 1F-4C-1). Standardized to Iranian-painted `iriaf_tank_*` assets. |
| `Default` | - | 4x `usn_aim-7e` + 4x `usaf_aim-9e` + 1x `usaf_suu-23` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usaf_suu-23` | `HISTORICAL_VERIFIED` | Standard F-4D air-defense fit with centerline `SUU-23/A` 20 mm Vulcan pod (46,854 lb est. T.O.G.W., 11,146 lb below MTOW; T.O. 1F-4C-34-1-1). Wired `DateBased_*` chains and cleaned `,,` / dead `FuelTanks_370` tokens. |
| `AirToAir` | - | 4x `usn_aim-7e` + 4x `usaf_aim-9e` + 1x `usaf_suu-23` + 2x `usaf_tank_370_f-4e` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usaf_suu-23` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Combat CAP F-4D fit pairing centerline `SUU-23/A` with 2x 370-gal wing tanks (52,339 lb est. T.O.G.W., 5,661 lb below MTOW; T.O. 1F-4C-1). Wired `DateBased_*`, switched tanks to `iriaf_tank_370_f-4e`, and cleaned `,,` / `FuelTanks_370`. |
| `AirToAirLongRange` | - | 4x `usn_aim-7e` + 4x `usaf_aim-9e` + 1x `iriaf_tank_600_f-4e` + 2x `iriaf_tank_370_f-4e` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `iriaf_tank_600_f-4e` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Three-tank long-range CAP/escort fit trading `SUU-23/A` for the 600-gal centerline tank (55,149 lb est. T.O.G.W., 2,851 lb below MTOW; T.O. 1F-4C-1). Wired `DateBased_*` and removed dead `FuelTanks_370` token. |
| `CAS` | 1972 | 2x `raf_bl755\|TERBL755` + 4x `usn_aim-7e` + 1x `usaf_suu-23` + 2x `iriaf_tank_370_f-4e` | 2x `raf_bl755\|TERBL755` + 4x `DateBased_Sparrow` + 1x `usaf_suu-23` + 2x `iriaf_tank_370_f-4e` (`SalvoFireAmount=raf_bl755,1`) | `HISTORICAL_VERIFIED` | 4x British `BL755` cluster bombs (2x per inboard TER) + `SUU-23/A` gun pod + 4x Sparrow + 2x 370-gal wing tanks (54,670 lb est. T.O.G.W., 3,330 lb below MTOW; Cluster Munition Monitor UK export records, Mofid 1990). Added `LoadoutDate_CAS=1972`, wired `DateBased_Sparrow`, and added `SalvoFireAmount=raf_bl755,1`. |
| `Strike` | - | 2x `usaf_m117\|TER117` + 1x `usaf_m117\|MER117` + 1x `usaf_alq-119\|PaveSpike` + 2x `usaf_tank_370_f-4e` | 2x `usaf_m117\|TER117` + 1x `usaf_m117\|MER117` + 1x `usaf_alq-119\|PaveSpike` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | 8x `M117` 750-lb GP bombs (2x per inboard TER + 4x centerline MER) + forward-left `AN/ALQ-119` + 2x 370-gal wing tanks (55,347 lb est. T.O.G.W., 2,653 lb below MTOW; T.O. 1F-4C-34-1-1; U.S. Senate 1976). Standardized wing tanks to `iriaf_tank_370_f-4e` and deduplicated `LAU-34_Left,LAU-34_Right` in `SubModelsToHide`. |
| `SEAD` | 1978 | 2x `usn_agm-45\|LAU-34` + 1x `usaf_alq-119\|PaveSpike` + 2x `usn_aim-7e` + 2x `usaf_tank_370_f-4e` | 2x `usn_agm-45\|LAU-34` + 1x `usaf_alq-119\|PaveSpike` + 2x `DateBased_Sparrow` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Added `LoadoutDate_SEAD=1978` matching Iranian `AGM-45` deliveries (Forecast International; SIPRI Yearbook 1979). 2x `AGM-45 Shrike` on `LAU-34/A` + `AN/ALQ-119` + 2x aft Sparrow + 2x 370-gal tanks (50,603 lb est. T.O.G.W., 7,397 lb below MTOW; T.O. 1F-4C-34-1-1). Wired `DateBased_Sparrow` and standardized wing tanks to `iriaf_tank_370_f-4e`. |
| `StrikePrecision` | 1974 | 2x `usaf_gbu-2\|GBU10` + 1x `usaf_pave_spike\|PaveSpike` + 2x `usn_aim-7e` + 2x `usaf_tank_370_f-4e` | 2x `usaf_gbu-2\|GBU10` + 1x `usaf_pave_spike\|PaveSpike` + 2x `DateBased_Sparrow` + 2x `iriaf_tank_370_f-4e` | `AUTHENTIC_FLAGGED` | Added `LoadoutDate_StrikePrecision=1974`, wired `DateBased_Sparrow`, and standardized wing tanks to `iriaf_tank_370_f-4e`. 2x Paveway I `GBU-10` (`usaf_gbu-2`) + 2x aft Sparrow + 2x 370-gal tanks (53,676 lb est. T.O.G.W., 4,324 lb below MTOW) reflects Iran's 1974–1975 F-4D LGB capability (U.S. Senate 1976); `usaf_pave_spike` is retained as an authentic substitute for the absent rear-cockpit `AN/AVQ-9` Pave Light designator (`docs/ASSET_GAPS.md`). |

## Primary & Accredited Sources

1. U.S. Air Force, [T.O. 1F-4C-1 Flight Manual: USAF Series F-4C, F-4D, and F-4E Aircraft (1 Oct 1970)](https://archive.org/details/t.o.1f4c1flightmanualf4cf4df4e01101970) (F-4D operating weight, 58,000 lb MTOW, internal and external drop tank capacities)
2. U.S. Air Force, [T.O. 1F-4C-34-1-1 Aircrew Weapons Delivery Manual (Non-Nuclear): F-4C, F-4D, and F-4E Aircraft (Mar 1970 / Chg 9 Jan 1973)](https://archive.org/details/f4cdennwdmanual) (F-4D centerline `SUU-23/A` gun pod, `M117` shoulder-loaded TER/MER clearance, `AGM-45` on `LAU-34/A`, `AN/ALQ-119` forward-left well)
3. U.S. Senate Committee on Foreign Relations, [U.S. Military Sales to Iran (July 1976, CPRT-94SPRT76929O)](https://www.govinfo.gov/app/details/CPRT-94SPRT76929O) (32 IIAF F-4D deliveries 1968–1969, FMS AIM-9/AIM-7, ECM, and Paveway laser-guided bomb programs)
4. SIPRI, [SIPRI Yearbook 1976](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201976.pdf) and [SIPRI Yearbook 1979](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201979.pdf) (Iranian `AIM-9E/J/P`, `AIM-7E-2`, and `AGM-45 Shrike` deliveries)
5. Forecast International, [AGM-45 Shrike Missile Report (ARC_ID=1064)](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=1064) (confirms ~150 `AGM-45` missiles delivered to Iran in 1978 prior to 1979 order cancellation)
6. Cluster Munition Monitor, [United Kingdom Country Profile: Cluster Munition Ban Policy](https://the-monitor.org/country-profile/united-kingdom/cluster-munition-ban-policy) (documents UK export of Hunting `BL755` cluster bombs to Iran)
7. Kamran Mofid, [The Economic Consequences of the Gulf War (1990) — SIPRI Arms Transfers to Iran 1974–1980](https://iraqieconomists.net/en/wp-content/uploads/sites/3/2020/04/Iraq-Iran-War-Kamran-Mofid-1990.pdf) (summarizes pre-revolution Iranian air-to-air and air-to-surface munition transfers)
8. National Museum of the U.S. Air Force, [AN/AVQ-23 Pave Spike Fact Sheet](https://www.nationalmuseum.af.mil/Visit/Museum-Exhibits/Fact-Sheets/Display/Article/195741/anavq-23-pave-spike/) (1974 operational introduction of Pave Spike laser designator pod)
9. Key.Aero, [New Claws for Persian Cats](https://www.key.aero/article/new-claws-persian-cats) (IRIAF F-4D/E employment of `AIM-9E/J/P` and `AIM-7E-2` missiles)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 9 loadouts plus `DateBased_*` tooltips on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, `usaf_suu-23` 1,200 rounds 20 mm, 25 chaff, `AIM-7E`/`1972: AIM-7E-2` and `AIM-9E`/`1974: AIM-9J`/`1978: AIM-9P` tooltips, `(1972)`/`(1974)`/`(1978)` loadout date tags on `CAS`, `StrikePrecision`, and `SEAD`, standardized `iriaf_tank_*` drop tanks across all tank-bearing loadouts, clean `Empty` and 3-tank `Ferry`, and zero clipping across all angles, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
