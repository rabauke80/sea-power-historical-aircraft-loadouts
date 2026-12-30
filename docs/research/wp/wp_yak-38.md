# Research Dossier: `wp_yak-38` (Yakovlev Yak-38 Forger-A)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_yak-38` (`original/aircraft/wp_yak-38.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1976` (`original/aircraft/wp_yak-38_squadrons.ini`: `[Default]` plus `Squadron1`–`Squadron4`, 5 Soviet entries, all `ServiceDate=1976`; first carrier deployments aboard *Kiev* in 1976, formally adopted into Soviet Naval Aviation service on 11 August 1977)
- **Modeled Variant:** Yakovlev Yak-38 (Izdeliye 86 / Forger-A) carrier-based VTOL light attack aircraft (optical `ASP-PFD-21` gunsight, no radar, no internal cannon, no external drop-tank plumbing on baseline Yak-38—added only on 1985 `Yak-38M`—4 underwing `BD3-60-23F1` weapon stations rated `500 kg` inner / `250 kg` outer)
- **Mod Override File:** `mod/aircraft/wp_yak-38.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| All carried weapons (`wp_aa-8`, `wp_as-7`, `wp_pod_delta_fcr`, `wp_upk_23-250`, `wp_ub-16-57`, `wp_s-24`, `wp_fab-100`, `wp_fab-250`, `wp_fab-500`) | None | **Unchanged (`1976+`, no extra gates needed)** | `wp_aa-8`: - / **1982**; all other stores unset | `UPK-23-250` (adopted 1971–1973), `Kh-23M` + `Delta-NG` (1974), `R-60` (1974; vanilla `wp_aa-8` is the sole `AA-8` ID in v0.9.3), `UB-16-57` (1960s), `S-24` (1960), and `FAB-100/250/500` all predate `ServiceDate=1976` ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html); [Shirokorad / RuAviGun039](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun039.htm); [Airwar.ru Kh-23](https://www.airwar.ru/weapon/avz/x23.html)). |

## Hardpoint Mapping

Per [Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html), [CombatAVIA Yak-38](https://www.combatavia.info/index4yak38.html), and [OT-A-DO-YA Yak-38](https://ot-a-do-ya.org/Enc/RI-SSSR-RF/Airplanes/Yak38.aspx), the baseline `Yak-38` has empty mass `~7,385–7,485 kg`, internal fuel `2,750 kg`, vertical MTOW `10,300 kg`, short-takeoff MTOW `11,300 kg`, maximum external combat load `1,000 kg` VTOL / `1,500–2,000 kg` STO (normal `1,000 kg`), **no internal gun**, **no external fuel-tank plumbing** (`PTB-450`/`PTB-600` wet inner pylons were introduced only on the upgraded `Yak-38M` in 1985; [Airwar.ru Yak-38M](https://www.airwar.ru/enc/fighter/yak38m.html)), and **4 underwing `BD3-60-23F1` pylons** rated **`500 kg` inner (`Station1`, `Station3`)** and **`250 kg` outer (`Station2`, `Station4`)**.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_yak-38.ini` |
|---|---|---|---|
| `Station1` | Inner Port `BD3-60-23F1` (500 kg max) | Left Wing Station Inner | `wp_fab-250\|FAB250`, `wp_fab-500\|FAB500`, `wp_aa-8`, `wp_pod_delta_fcr\|Delta`, `wp_ub-16-57\|UB16`, `wp_s-24\|S24` |
| `Station2` | Outer Port `BD3-60-23F1` (250 kg max) | Left Wing Station Outer | `wp_aa-8`, `wp_upk_23-250\|UPK`, `wp_fab-250\|FAB250`, `wp_fab-100\|FAB250`, `wp_as-7\|AS-7`, `wp_s-24\|S24` |
| `Station3` | Inner Starboard `BD3-60-23F1` (500 kg max) | Right Wing Station Inner | `wp_fab-250\|FAB250`, `wp_fab-500\|FAB500`, `wp_aa-8`, `wp_ub-16-57\|UB16`, `wp_s-24\|S24` |
| `Station4` | Outer Starboard `BD3-60-23F1` (250 kg max) | Right Wing Station Outer | `wp_aa-8`, `wp_upk_23-250\|UPK`, `wp_fab-250\|FAB250`, `wp_fab-100\|FAB250`, `wp_as-7\|AS-7`, `wp_s-24\|S24` |

- **Loadout Mass Verification (All Within 1,000 kg VTOL / 1,500–2,000 kg STO Max External Load):**
  - `Empty` / `Ferry`: `0 kg` (baseline Yak-38 had no external drop tanks)
  - `Default`: `2x 227 + 2x 44 = 542 kg`
  - `AirToAir`: `2x 44 + 2x 218 = 524 kg`
  - `AirToAirLongRange`: `2x 44 = 88 kg`
  - `AirToAirIntercept`: `4x 44 = 176 kg`
  - `Strike`: `2x 227 = 454 kg`
  - `StrikeHeavy`: `4x 227 = 908 kg`
  - `StrikeLongRange`: `2x 103 = 206 kg`
  - `StrikePrecision`: `1x 160 + 2x 289 = 738 kg`
  - `CAS`: `2x 138 + 2x 218 = 712 kg`
  - `AntiArmor`: `4x 235 = 940 kg`
  - `AntiShip`: `2x 500 = 1,000 kg` (moved from `250 kg`-limited outer pylons to `500 kg`-rated inner pylons)

## Loadout Audit

All 10 selectable vanilla `AvailableLoadouts` (`AirToAir,AirToAirLongRange,AirToAirIntercept,Strike,StrikeHeavy,StrikeLongRange,StrikePrecision,CAS,AntiArmor,AntiShip`) plus implicit `Default`, `Ferry`, and `Empty` are preserved.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Unchanged | `HISTORICAL_VERIFIED` | Standard clean configuration ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html)). |
| `Ferry` | - | Clean (vanilla bug `BUG-025`: defined under `[WeaponSystem2Ferry]` on chaff dispenser instead of `[WeaponSystem1Ferry]`) | Clean under **`[WeaponSystem1Ferry]`** (`BUG-025` fixed) | `HISTORICAL_VERIFIED` | Baseline `Yak-38` lacked external drop-tank plumbing (`PTB-450`/`PTB-600` introduced on 1985 `Yak-38M`); clean ferry is historically exact ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html); [Airwar.ru Yak-38M](https://www.airwar.ru/enc/fighter/yak38m.html)). |
| `Default` | - | `2x FAB-250` (Stn 1, 3) + `2x R-60` (Stn 2, 4) | Unchanged | `HISTORICAL_VERIFIED` | Standard Kiev-class deck alert attack/self-defense load (`542 kg`) ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html)). |
| `AirToAir` | - | `2x R-60` (Stn 1, 3) + `2x UPK-23-250` (Stn 2, 4) | Unchanged | `HISTORICAL_VERIFIED` | Standard fleet air defense load pairing `R-60` with `UPK-23-250` 23 mm gun pods (`524 kg`); preserves vanilla mission `Showdown off Guam Blue 1985.ini` ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html); [Shirokorad / RuAviGun039](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun039.htm)). |
| `AirToAirLongRange` | - | `2x R-60` (Stn 2, 4) | Unchanged | `HISTORICAL_VERIFIED` | Lightweight `88 kg` patrol/CAP configuration maximizing VTOL fuel margin ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html)). |
| `AirToAirIntercept` | - | `4x R-60` (Stn 1–4) | Unchanged | `HISTORICAL_VERIFIED` | Documented maximum single-rail `4x R-60` (`APU-60-1`) intercept configuration (`176 kg`) ([CombatAVIA Yak-38](https://www.combatavia.info/index4yak38.html)). |
| `Strike` | - | `2x FAB-250` (Stn 2, 4) | Unchanged | `HISTORICAL_VERIFIED` | Lightweight `454 kg` bombing load within `250 kg` outer-pylon limit; preserves vanilla mission `Dangerous Straits 1985.ini` ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html)). |
| `StrikeHeavy` | - | `4x FAB-250` (Stn 1–4) | Unchanged | `HISTORICAL_VERIFIED` | Documented `4x FAB-250` (`908 kg`) full conventional bomb load across all 4 `BD3-60-23F1` stations ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html); [CombatAVIA Yak-38](https://www.combatavia.info/index4yak38.html)). |
| `StrikeLongRange` | - | `2x FAB-100` (Stn 2, 4) | Unchanged | `HISTORICAL_VERIFIED` | Documented lightweight `2x OFAB-100-120`/`FAB-100` (`206 kg`) load for hot/high VTOL radius ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html)). |
| `StrikePrecision` | - | `1x Delta-NG` (Stn 1) + `2x Kh-23M` (Stn 2, 4) | Unchanged | `HISTORICAL_VERIFIED` | Exact documented `Yak-38` guided ASM load: `2x Kh-23M` (`APU-68UM`) + asymmetric port inner `Delta-NG` radio-command guidance pod (`738 kg`) ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html); [Airwar.ru Kh-23](https://www.airwar.ru/weapon/avz/x23.html)). |
| `CAS` | - | `2x UB-16-57` (Stn 1, 3) + `2x UPK-23-250` (Stn 2, 4) | Unchanged | `HISTORICAL_VERIFIED` | Standard rocket-and-gun-pod CAS load (`712 kg`) ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html); [Airwar.ru S-5](https://www.airwar.ru/weapon/anur/s5.html)). |
| `AntiArmor` | - | `4x S-24` (Stn 1–4) | Unchanged | `HISTORICAL_VERIFIED` | Documented `4x S-24` 240 mm heavy rocket load (`940 kg`, within `250 kg` outer-pylon rating) ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html); [Airwar.ru S-24](https://www.airwar.ru/weapon/anur/s24.html)). |
| `AntiShip` | - | `2x FAB-500` on **outer** Stn 2, 4 (overloads 250 kg outer limit) | **`2x FAB-500` moved to inner Stn 1, 3 (`500 kg` inner limit)** | `HISTORICAL_VERIFIED` | `Yak-38` carried `2x FAB-500` (`1,000 kg`) exclusively on the `500 kg`-rated inner `BD3-60-23F1` stations (`Station1`, `Station3`), never the `250 kg`-rated outer pylons; preserves vanilla mission `Dangerous Straits 1985.ini` ([Airwar.ru Yak-38](https://www.airwar.ru/enc/fighter/yak38.html); [CombatAVIA Yak-38](https://www.combatavia.info/index4yak38.html); [OT-A-DO-YA Yak-38](https://ot-a-do-ya.org/Enc/RI-SSSR-RF/Airplanes/Yak38.aspx)). |

- **Vanilla mission compatibility:** All 3 vanilla mission contracts (`NATO\Dangerous Straits 1985.ini` -> `AntiShip`, `Strike`; `NATO\Showdown off Guam Blue 1985.ini` -> `AirToAir`) are preserved intact.

## Primary & Accredited Sources

1. Airwar.ru Encyclopedia, [Yak-38 (Izdeliye 86) Technical Description & Armament](https://www.airwar.ru/enc/fighter/yak38.html) (`BD3-60-23F1` `500 kg` inner / `250 kg` outer pylon ratings, `2x FAB-500` inner-station limit, `Kh-23M` + `Delta-NG`, `UPK-23-250`, `UB-16-57`, `S-24`, `R-60`, no external drop tanks on baseline Yak-38)
2. Airwar.ru Encyclopedia, [Yak-38M](https://www.airwar.ru/enc/fighter/yak38m.html) (confirms wet inner pylons for external drop tanks were introduced only on the 1985 `Yak-38M`)
3. CombatAVIA, [Yak-38 Service & Armament Specification](https://www.combatavia.info/index4yak38.html) (station limits, VTOL/STO payload envelope, `4x R-60`, `4x FAB-250`, `2x FAB-500` inner stations)
4. OT-A-DO-YA Encyclopedia, [Yak-38 Technical Data](https://ot-a-do-ya.org/Enc/RI-SSSR-RF/Airplanes/Yak38.aspx) (empty/fuel/MTOW weights and inner vs. outer pylon structural limits)
5. A. B. Shirokorad, [История авиационного вооружения — UPK-23-250 Gun Pod](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun039.htm) (`UPK-23-250` 250-round `GSh-23L` pod trials 1971 and 1971–1973 adoption)
6. Airwar.ru Encyclopedia, [Kh-23 / Kh-23M](https://www.airwar.ru/weapon/avz/x23.html), [S-5 / UB-16-57](https://www.airwar.ru/weapon/anur/s5.html), and [S-24](https://www.airwar.ru/weapon/anur/s24.html) (weapon adoption dates and launcher specs)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 13 loadouts (`Default`, `Empty`, `Ferry`, and 10 selectable `AvailableLoadouts`) on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, `15` Chaff, flush inner-pylon `2x FAB-500` mounts on `Station1`/`Station3` in `AntiShip` with clear fuselage and intake clearance, clean fixed `[WeaponSystem1Ferry]` (`BUG-025`), and clean `Delta-NG` pod + `2x AS-7` on `StrikePrecision`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
