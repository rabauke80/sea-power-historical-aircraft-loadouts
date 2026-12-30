# Research Dossier: `iriaf_f-4e` (F-4E IRIAF)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `iriaf_f-4e` (`original/aircraft/iriaf_f-4e.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1971` (`original/aircraft/iriaf_f-4e_squadrons.ini`, 11 squadrons: 11th, 12th, 13th, 31st, 32nd, 33rd, 34th, 61st, 62nd, 91st, 102nd TFS)
- **Modeled Variant:** Imperial Iranian Air Force / Islamic Republic of Iran Air Force McDonnell Douglas F-4E Phantom II (`AN/APQ-120` fire-control radar, internal nose-mounted M61A1 20 mm Vulcan cannon with **639 rounds** confirmed verbatim on p. A10-1 of T.O. 1F-4E-1, `20x all_air_chaff_standard` chaff dispenser abstraction, boom aerial refueling). Iran ordered 177 F-4Es beginning in 1971 under Peace Zebra (U.S. Senate Foreign Relations Committee, July 1976), deploying them heavily across maritime, strike, CAS, anti-armor, and SEAD sorties throughout the 1980–1988 Iran–Iraq War and Persian Gulf operations.
- **Mod Override File:** `mod/aircraft/iriaf_f-4e.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | - (static `usaf_aim-9j`) | `0,usaf_aim-9e\|1974,usaf_aim-9j\|1978,usaf_aim-9p` | `usaf_aim-9e`: - / 1967; `usaf_aim-9j`: 1972 / 1975; `usaf_aim-9p`: - / 1978 | Replaced static `usaf_aim-9j` (which was premature for 1971–1973 IIAF F-4E deliveries) with verified Iranian USAF-family Sidewinder progression: `AIM-9E` (`1971–1973`), `AIM-9J` (`1974–1977`), and `AIM-9P` (`1978+`; U.S. Senate 1976; SIPRI Yearbook 1976/1979; Key.Aero). |
| `DateBased_Sparrow` | - (static `usn_aim-7e`) | `0,usn_aim-7e\|1972,usn_aim-7e2` | `usn_aim-7e`: - / 1963; `usn_aim-7e2`: - / 1969 | Added `AIM-7E-2` Dogfight Sparrow transition at `1972` matching Iranian deliveries (SIPRI Yearbook 1976; Key.Aero). Iran's F-4Es did not receive `AIM-7F/M`. |
| `LoadoutDate_CAS` | - | `1972` | `raf_bl755`: - / 1972 | Added `1972` date gate matching `raf_bl755` `FOCDate=1972` and UK BL755 export sales to Iran (Cluster Munition Monitor UK profile; Mofid 1990). |
| `LoadoutDate_StrikePrecision` | - | `1974` | `usaf_gbu-2`: - / 1968; `usaf_pave_spike`: - / - (1974 USAF IOC) | Added `1974` date gate matching `AN/AVQ-23` Pave Spike USAF/IIAF introduction and FMS deliveries of Paveway I LGBs to Iran (NMUSAF Pave Spike Fact Sheet; U.S. Senate 1976). |
| `LoadoutDate_AntiArmor` | - | `1975` | `usn_agm-65b`: - / 1975 | Added `1975` date gate matching `AGM-65B` `FOCDate=1975` and documented 1975–1978 FMS `AGM-65A/B` Maverick deliveries to Iran (2,500+ missiles; U.S. Senate 1976; SIPRI Yearbook 1976). |
| `LoadoutDate_SEAD` | - | `1978` | `usn_agm-45`: - / 1965 | Added `1978` date gate matching documented 1978 IIAF `AGM-45 Shrike` deliveries (~150 missiles prior to the 1979 revolution; Forecast International AGM-45; SIPRI Yearbook 1979). |

## Hardpoint Mapping

Per T.O. 1F-4E-1 (1 Feb 1979) and T.O. 1F-4C-1 (1 Oct 1970), the F-4E carries 639 rounds of internal 20 mm ammunition (373 lb / 169 kg on p. A10-1), 12,941 lb (5,870 kg) internal fuel, and has a **61,795 lb** (28,030 kg) maximum takeoff gross weight (MTOW). Sea Power sets `EmptyMass=13,701 kg` (30,206 lb) and `MaxFuel=5,870 kg` (12,941 lb), yielding a 43,519 lb clean wet armed baseline. Unlike `usaf_f-4e.ini` (17 stations), `iriaf_f-4e.ini` defines 19 stations including dedicated outer-wing TER stations `Station18` and `Station19` for `CAS` (`8x raf_bl755`). Fixed four vanilla `SubModelsToHide` bugs: added `TER_Rack_Outer_Left,TER_Rack_Outer_Right` to `AirToAirLongRange` and `AntiArmor` (`BUG-015`), added `LAU-88_Left,LAU-88_Right` to `CAS` (`BUG-012`), added `Pave_Spike_Adapter` to `SEAD` (`BUG-015`), deduplicated `LAU-34_Left,LAU-34_Right` in `Strike`, removed dead `FuelTanks_370` in `Default`/`AirToAir`/`AirToAirLongRange`, and switched `AntiArmor` wing tanks to `iriaf_tank_370_f-4e`. Removed ahistorical `SEADAdvanced` (`usn_agm-78`): the U.S. Senate Foreign Relations Committee Report (April 1979) confirms the Carter administration vetoed Iran's requested Wild Weasel F-4G / `AGM-78` Standard ARM package in 1977–1978, and SIPRI records zero `AGM-78` deliveries to Iran. Vanilla mission contracts preserved verbatim: `NATO\Armilla Patrol 1980.ini` (`Strike`) and `Other\Operation Morvarid.ini` (`AntiArmor`). Every retained loadout sits safely below 61,795 lb MTOW.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/iriaf_f-4e.ini` |
|---|---|---|---|
| `Station1` | Stn 1 (Left Outer Wing) | Left Wing Station Outer | Unused (outer wing tanks use `Station15`; outer TER uses `Station18`) |
| `Station2` | Stn 9 (Right Outer Wing) | Right Wing Station Outer | Unused (outer wing tanks use `Station16`; outer TER uses `Station19`) |
| `Station3` | Stn 2 (Left Inboard Wing) | Left Wing Station Inner | `usn_mk-82\|TER`, `usaf_gbu-2\|GBU10`, `raf_bl755\|TERBL755`, `usn_agm-65b\|LAU-88_Left`, `usn_agm-45\|LAU-34` |
| `Station4` | Stn 8 (Right Inboard Wing) | Right Wing Station Inner | `usn_mk-82\|TER`, `usaf_gbu-2\|GBU10`, `raf_bl755\|TERBL755`, `usn_agm-65b\|LAU-88_Right`, `usn_agm-45\|LAU-34` |
| `Station5` | Stn 5 (Centerline Fuselage) | Centerline Fuselage Station | `usn_mk-82\|MER` |
| `Station6` | Stn 3 (Left Forward Well) | Sparrow Station 1 Left Fw | `DateBased_Sparrow`, `usaf_alq-119\|ALQ119`, `usaf_pave_spike\|PaveSpike` |
| `Station7` | Stn 7 (Right Forward Well) | Sparrow Station 2 Right Fw | `DateBased_Sparrow` |
| `Station8` | Stn 4 (Left Aft Well) | Sparrow Station 3 Left Back | `DateBased_Sparrow` |
| `Station9` | Stn 6 (Right Aft Well) | Sparrow Station 4 Right Back | `DateBased_Sparrow` |
| `Station10` | Stn 2 (Left Inboard Rail) | Sidewinder Station 1 | `DateBased_Sidewinder` |
| `Station11` | Stn 8 (Right Inboard Rail) | Sidewinder Station 2 | `DateBased_Sidewinder` |
| `Station12` | Stn 2 (Left Inboard Rail) | Sidewinder Station 3 | `DateBased_Sidewinder` |
| `Station13` | Stn 8 (Right Inboard Rail) | Sidewinder Station 4 | `DateBased_Sidewinder` |
| `Station14` | Stn 5 (Centerline Fuselage) | Centerline Drop Tank | `iriaf_tank_600_f-4e` |
| `Station15` | Stn 1 (Left Outer Wing) | Left Wing Drop Tank | `iriaf_tank_370_f-4e` |
| `Station16` | Stn 9 (Right Outer Wing) | Right Wing Drop Tank | `iriaf_tank_370_f-4e` |
| `Station17` | Stn 3 (Left Forward Well) | Pave Spike Pod | Unused (`Pave Spike` and `ALQ-119` mount on `Station6`) |
| `Station18` | Stn 1 (Left Outer Wing TER) | Left Wing Station Outer TER | `raf_bl755\|TERBL755L` |
| `Station19` | Stn 9 (Right Outer Wing TER) | Right Wing Station Outer TER | `raf_bl755\|TERBL755R` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Clean | `HISTORICAL_VERIFIED` | Clean airframe with zero external stores or tanks (30,206 lb empty); matches `loadout_names.ini` contract. |
| `Ferry` | - | 1x `iriaf_tank_600_f-4e` + 2x `iriaf_tank_370_f-4e` | 1x `iriaf_tank_600_f-4e` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Standard three-tank F-4E ferry fit with native Iranian tanks (53,396 lb est. T.O.G.W., 8,399 lb below 61,795 lb MTOW; T.O. 1F-4E-1). |
| `Default` | - | 4x `usn_aim-7e` + 4x `usaf_aim-9j` + 1x `iriaf_tank_600_f-4e` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `iriaf_tank_600_f-4e` | `HISTORICAL_VERIFIED` | Standard IRIAF F-4E air-defense fit (internal 639-rd M61A1 + 4x Sparrow + 4x Sidewinder + 600-gal tank; 50,689 lb est. T.O.G.W., 11,106 lb below MTOW; T.O. 1F-4E-1). Wired `DateBased_*` and removed dead `FuelTanks_370` token. |
| `AirToAir` | - | 4x `usn_aim-7e` + 4x `usaf_aim-9j` + 1x `iriaf_tank_600_f-4e` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `iriaf_tank_600_f-4e` | `HISTORICAL_VERIFIED` | Same 4x Sparrow + 4x Sidewinder + 600-gal tank baseline air-superiority fit (50,689 lb est. T.O.G.W.; T.O. 1F-4E-1). Wired `DateBased_*` and removed dead `FuelTanks_370` token. |
| `AirToAirLongRange` | - | 4x `usn_aim-7e` + 4x `usaf_aim-9j` + 1x `iriaf_tank_600_f-4e` + 2x `iriaf_tank_370_f-4e` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `iriaf_tank_600_f-4e` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Three-tank long-range CAP/escort fit (56,174 lb est. T.O.G.W., 5,621 lb below MTOW; T.O. 1F-4E-1). Wired `DateBased_*`, added `TER_Rack_Outer_Left,TER_Rack_Outer_Right` to `SubModelsToHide` (`BUG-015`), and removed dead `FuelTanks_370`. |
| `Strike` | - | 2x `usn_mk-82\|TER` + 1x `usn_mk-82\|MER` + 1x `usaf_alq-119\|ALQ119` + 2x `iriaf_tank_370_f-4e` | 2x `usn_mk-82\|TER` + 1x `usn_mk-82\|MER` + 1x `usaf_alq-119\|ALQ119` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Preserves `NATO\Armilla Patrol 1980.ini` mission contract. 12x `Mk-82` 500-lb LDGP bombs (2x inboard TER + centerline MER) + forward-left `AN/ALQ-119` + 2x 370-gal wing tanks (56,094 lb est. T.O.G.W., 5,701 lb below MTOW; T.O. 1F-4E-1). Deduplicated `LAU-34_Left,LAU-34_Right` in `SubModelsToHide`. |
| `StrikePrecision` | 1974 | 2x `usaf_gbu-2\|GBU10` + 1x `usaf_pave_spike\|PaveSpike` + 2x `usn_aim-7e` + 2x `iriaf_tank_370_f-4e` | 2x `usaf_gbu-2\|GBU10` + 1x `usaf_pave_spike\|PaveSpike` + 2x `DateBased_Sparrow` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Added `LoadoutDate_StrikePrecision=1974` and wired `DateBased_Sparrow`. 2x Paveway I `GBU-10` (`usaf_gbu-2`) + `AN/AVQ-23` Pave Spike pod + 2x aft Sparrow + 2x 370-gal tanks (54,785 lb est. T.O.G.W., 7,010 lb below MTOW; U.S. Senate 1976; NMUSAF Pave Spike Fact Sheet). |
| `CAS` | 1972 | 1x `raf_bl755\|TERBL755L` + 1x `raf_bl755\|TERBL755R` + 2x `raf_bl755\|TERBL755` + 4x `usn_aim-7e` + 1x `iriaf_tank_600_f-4e` | 1x `raf_bl755\|TERBL755L` + 1x `raf_bl755\|TERBL755R` + 2x `raf_bl755\|TERBL755` + 4x `DateBased_Sparrow` + 1x `iriaf_tank_600_f-4e` (`SalvoFireAmount=raf_bl755,1`) | `HISTORICAL_VERIFIED` | Added `LoadoutDate_CAS=1972`, wired `DateBased_Sparrow`, and added `LAU-88_Left,LAU-88_Right` to `SubModelsToHide` (`BUG-012` sibling). 8x British `BL755` cluster bombs (4x TER: 2 inboard + 2 outer) + 4x Sparrow + 600-gal centerline tank (55,140 lb est. T.O.G.W., 6,655 lb below MTOW; Cluster Munition Monitor; Mofid 1990). |
| `AntiArmor` | 1975 | 1x `usn_agm-65b\|LAU-88_Left` + 1x `usn_agm-65b\|LAU-88_Right` + 1x `usaf_alq-119\|ALQ119` + 3x `usn_aim-7e` + 2x `usaf_tank_370_f-4e` | 1x `usn_agm-65b\|LAU-88_Left` + 1x `usn_agm-65b\|LAU-88_Right` + 1x `usaf_alq-119\|ALQ119` + 3x `DateBased_Sparrow` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Preserves `Other\Operation Morvarid.ini` mission contract (historic Nov 1980 IRIAF F-4E Maverick anti-ship/anti-armor strikes). Added `LoadoutDate_AntiArmor=1975`, wired `DateBased_Sparrow`, switched wing tanks to `iriaf_tank_370_f-4e`, and added `TER_Rack_Outer_Left,TER_Rack_Outer_Right` to `SubModelsToHide` (`BUG-015`). 4x `AGM-65B` (2 per `LAU-88/A`) + `AN/ALQ-119` + 3x Sparrow + 2x 370-gal tanks (53,888 lb est. T.O.G.W., 7,907 lb below MTOW; U.S. Senate 1976; T.O. 1F-4C-34-1-1). |
| `SEAD` | 1978 | 2x `usn_agm-45\|LAU-34` + 4x `usn_aim-7e` + 2x `iriaf_tank_370_f-4e` | 2x `usn_agm-45\|LAU-34` + 4x `DateBased_Sparrow` + 2x `iriaf_tank_370_f-4e` | `HISTORICAL_VERIFIED` | Added `LoadoutDate_SEAD=1978`, wired `DateBased_Sparrow`, and added `Pave_Spike_Adapter` to `SubModelsToHide` (`BUG-015`) because `Station6` carries a Sparrow rather than a pod. 2x `AGM-45 Shrike` (`LAU-34/A`) + 4x Sparrow + 2x 370-gal tanks (51,980 lb est. T.O.G.W., 9,815 lb below MTOW; Forecast International AGM-45; SIPRI Yearbook 1979). |
| `SEADAdvanced` | - | 2x `usn_agm-78\|LAU-34` + 4x `usn_aim-7e` + 2x `usn_agm-45\|Shrike` | Removed | `HISTORICAL_VERIFIED` | Removed ahistorical loadout: the U.S. Senate Foreign Relations Committee Report (April 1979) confirms the U.S. vetoed Iran's requested Wild Weasel F-4G / `AGM-78` Standard ARM package, and SIPRI records zero `AGM-78` deliveries to Iran; no vanilla mission references `SEADAdvanced` on `iriaf_f-4e`. |

## Primary & Accredited Sources

1. U.S. Air Force, [T.O. 1F-4E-1 Flight Manual: USAF Series F-4E Aircraft (1 Feb 1979)](https://www.f4phantom.com/docs/F4Manual-1979-T-O-1F-4E-1-Flight-Manual-USAF-Series-F-4E-Aircraft.pdf) (639 rounds internal M61A1 20 mm = 373 lb on p. A10-1, operating and external fuel weights, external store loading limits)
2. U.S. Air Force, [T.O. 1F-4C-34-1-1 Aircrew Weapons Delivery Manual (Non-Nuclear): F-4C, F-4D, and F-4E Aircraft (Mar 1970 / Chg 9 Jan 1973)](https://archive.org/details/f4cdennwdmanual) (F-4E `Mk-82` TER/MER, `AGM-65` on `LAU-88/A` blast-clearance rule, `AGM-45` on `LAU-34/A`, `AN/ALQ-119`)
3. U.S. Senate Committee on Foreign Relations, [U.S. Military Sales to Iran (July 1976, CPRT-94SPRT76929O)](https://www.govinfo.gov/app/details/CPRT-94SPRT76929O) (177 IIAF F-4E Peace Zebra program, FMS `AIM-9E/J`, `AIM-7E-2`, `AGM-65` Maverick, `AN/ALQ-119`, and Paveway I deliveries)
4. U.S. Senate Committee on Foreign Relations, [Report on U.S. Arms Sales Policy Toward Iran (April 1979, CPRT-96SPRT41702O)](https://www.govinfo.gov/content/pkg/CPRT-96SPRT41702O/pdf/CPRT-96SPRT41702O.pdf) (confirms U.S. refusal/veto of Iranian Wild Weasel F-4G / `AGM-78` Standard ARM request)
5. SIPRI, [SIPRI Yearbook 1976](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201976.pdf) and [SIPRI Yearbook 1979](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201979.pdf) (Iranian `AIM-9E/J/P`, `AIM-7E-2`, `AGM-65A/B`, and `AGM-45` delivery records; zero `AGM-78` transfers)
6. Forecast International, [AGM-45 Shrike Missile Report (ARC_ID=1064)](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=1064) (documents ~150 `AGM-45` missiles delivered to Iran in 1978 prior to 1979 order cancellation)
7. Cluster Munition Monitor, [United Kingdom Country Profile: Cluster Munition Ban Policy](https://the-monitor.org/country-profile/united-kingdom/cluster-munition-ban-policy) (documents UK export of Hunting `BL755` cluster bombs to Iran)
8. Kamran Mofid, [The Economic Consequences of the Gulf War (1990) — SIPRI Arms Transfers to Iran 1974–1980](https://iraqieconomists.net/en/wp-content/uploads/sites/3/2020/04/Iraq-Iran-War-Kamran-Mofid-1990.pdf) (pre-revolution Iranian air-to-air and air-to-surface munition transfers)
9. National Museum of the U.S. Air Force, [AN/AVQ-23 Pave Spike Fact Sheet](https://www.nationalmuseum.af.mil/Visit/Museum-Exhibits/Fact-Sheets/Display/Article/195741/anavq-23-pave-spike/) (1974 operational introduction of Pave Spike laser designator pod)
10. Key.Aero, [New Claws for Persian Cats](https://www.key.aero/article/new-claws-persian-cats) (IRIAF F-4E employment of `AIM-9J/P` and `AIM-7E-2` missiles)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 10 loadouts plus `DateBased_*` indicators/tooltips on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, 639 rounds 20 mm, 20 chaff, `AIM-7E`/`1972: AIM-7E-2` tooltip, active `AIM-9P*` chain, `(1972)`/`(1974)`/`(1975)`/`(1978)` loadout date tags on `CAS`, `StrikePrecision`, `AntiArmor`, and `SEAD`, removal of `SEADAdvanced`/`AGM-78D`, hidden `LAU-88_*` on `CAS`, hidden `TER_Rack_Outer_*` on `AirToAirLongRange` and `AntiArmor` (with `iriaf_tank_370_f-4e`), hidden `Pave_Spike_Adapter` on `SEAD`, clean `Empty` and 3-tank `Ferry`, and zero clipping across all angles, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
