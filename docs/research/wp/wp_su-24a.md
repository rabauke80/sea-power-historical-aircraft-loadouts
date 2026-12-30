# Research Dossier: `wp_su-24a` (Sukhoi Su-24 Fencer-A/B/C)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_su-24a` (`original/aircraft/wp_su-24a.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1972` (`original/aircraft/wp_su-24a_squadrons.ini`: `[Default]` plus `Squadron1`–`Squadron4`, 5 Soviet entries, all `ServiceDate=1972`; first serial Su-24 Izdeliye 41 flew 31 December 1971, troop deliveries began 1973–1974, formally accepted into Soviet Air Force service by Decree of 4 February 1975)
- **Modeled Variant:** Sukhoi Su-24 (Izdeliye 41 / Fencer-A/B/C, pre-series-8 6-pylon airframe) all-weather frontline strike bomber (`PNS-24 Puma` navigation-attack system, `Orion-A` radar, `Relyef` terrain-following radar, internal `Delta`/`Chaika` radio-command guidance for `Kh-23`/`Kh-23M`, `Filin-N` emitter-locator for `Kh-28`, internal `GSh-6-23` 23 mm rotary cannon with 500 rounds, 6 external weapon stations)
- **Mod Override File:** `mod/aircraft/wp_su-24a.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `LoadoutDate_CAS` | None | **`1974`** | `wp_b8m-1`: container (unset); `wp_rbk-250`: unset | `S-8` 80 mm rocket family completed state trials in July 1974 and entered operational service from 1974 onward ([Airwar.ru S-8](https://www.airwar.ru/weapon/anur/s8.html); [Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `LoadoutDate_AntiArmor` | None | **`1975`** | `wp_s-25_pod`: container (unset) | `S-25` 340 mm heavy unguided rocket (`O-25` launcher) was adopted into Soviet Air Force service in **1975** ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html); [Fomin 1996 Su-24 Monograph](https://djvu.online/file/cEizQCb8lLOxD)). |
| `LoadoutDate_SEAD` | None | **`1980`** | `wp_as-11`: unset; `wp_fantasmagoria`: container (unset) | `Kh-58` (`wp_as-11`) paired with the `L-080/L-081 Fantasmagoria` pod entered service in **1980** (retrofitted onto late-series baseline Su-24s alongside `Su-24M`); earlier 1975–1979 `Kh-28` (`AS-9`) is absent from vanilla v0.9.3 and logged in `docs/ASSET_GAPS.md` ([Airwar.ru Kh-58U](https://airwar.ru/weapon/avz/x58u.html); [Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `LoadoutDate_StrikePrecision` / `LoadoutDate_AntiShip` (`wp_as-7`) | Unset (`wp_as-14b`) | **`1974` (replaced with `wp_as-7`)** | `wp_as-7`: unset | Baseline `Su-24` (`PNS-24 Puma`) lacked the `Kaira-24` TV/laser system required for `Kh-29T` (`wp_as-14b`, `Su-24M` only) and instead carried `2x Kh-23`/`Kh-23M` (`wp_as-7`, adopted Dec 1973 / `Kh-23M` 1974) guided via its built-in `Delta`/`Chaika` radio-command link; gated to `1974` so `wp_as-7` cannot appear on `ServiceDate=1972` squadrons prior to service entry ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html); [Airwar.ru Kh-29T](https://www.airwar.ru/weapon/avz/x29t.html); [Airwar.ru Kh-23](https://www.airwar.ru/weapon/avz/x23.html)). |
| Conventional bombs (`wp_fab-250`, `wp_fab-500`, `wp_rbk-250`) | None | **Unchanged (`1972+`)** | Unset (always available) | `FAB-250 M-62`, `FAB-500 M-62`, and `RBK-250` all predate `ServiceDate=1972` ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |

## Hardpoint Mapping

Per [Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html) and [Fomin 1996, Frontline Bomber Su-24](https://djvu.online/file/cEizQCb8lLOxD), early-series baseline Su-24 airframes (prior to serial `#0815311`, which added outer swiveling wing pylons) had **6 external stations** (2 wet fixed inner wing glove stations plus 4 ventral fuselage stations), empty mass `~21,150 kg` (Sea Power `EmptyMass=21200.0`), internal fuel `9,800 kg`, maximum takeoff weight `39,700 kg`, maximum combat payload **`7,000–8,000 kg`**, and one internal `GSh-6-23` 23 mm rotary cannon with `500 rounds` (vanilla `Ammunition1_Count=500`, verified exact).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_su-24a.ini` |
|---|---|---|---|
| `Station1` | №1 / №2 (inner wing glove, wet) | Left Wing Station | `wp_fueltank3000_w\|FT3000`, `wp_fab-500\|FAB500TwinWing`, `wp_fab-250\|FAB250MBD3Wing`, `wp_as-7\|AS7`, `wp_b8m-1\|BM8InnerTwin`, `wp_s-25_pod\|S25TwinWing`, `wp_as-11\|AS11` |
| `Station2` | №3 / №4 (lateral fuselage pair) | Left Fuselage Station | `wp_fab-500\|FAB500`, `wp_fab-250\|FAB250Twin`, `wp_fab-250`, `wp_rbk-250` |
| `Station3` | №3 / №4 (lateral fuselage pair) | Right Fuselage Station | `wp_fab-500\|FAB500`, `wp_fab-250\|FAB250Twin`, `wp_fab-250`, `wp_rbk-250` |
| `Station4` | №1 / №2 (inner wing glove, wet) | Right Wing Station | `wp_fueltank3000_w\|FT3000`, `wp_fab-500\|FAB500TwinWing`, `wp_fab-250\|FAB250MBD3Wing`, `wp_as-7\|AS7`, `wp_b8m-1\|BM8InnerTwin`, `wp_s-25_pod\|S25TwinWing`, `wp_as-11\|AS11` |
| `Station5` | №7 | Front Fuselage Station | `wp_fab-500\|FAB500`, `wp_fab-250`, `wp_rbk-250`, `wp_fantasmagoria\|Fantasmagoria` |
| `Station6` | №8 (wet) | Back Fuselage Station | `wp_fab-500\|FAB500`, `wp_fab-250`, `wp_rbk-250` |

- **Loadout Mass Verification (All Within 7,000–8,000 kg Max External Load):**
  - `Ferry`: `2x 2,570 = 5,140 kg`
  - `Default` / `StrikeHeavy`: `8x 500 = 4,000 kg`
  - `Strike`: `12x 227 = 2,724 kg`
  - `StrikeLongRange`: `2x 2,570 + 4x 227 = 6,048 kg`
  - `StrikePrecision`: `2x 289 = 578 kg`
  - `CAS`: `4x 376 + 4x 273 = 2,596 kg`
  - `AntiArmor`: `4x ~420 = ~1,680 kg`
  - `AntiShip`: `2x 289 + 4x 500 = 2,578 kg`
  - `AntiShipLongRange`: `2x 2,570 + 4x 500 = 7,140 kg`
  - `SEAD`: `2x 640 + 260 = 1,540 kg`

## Loadout Audit

Vanilla `AvailableLoadouts` had 11 selectable slots; modded `AvailableLoadouts` retains 10 historically verified slots (`Strike,StrikeLongRange,StrikePrecision,StrikeHeavy,CAS,AntiArmor,AntiShip,AntiShipLongRange,SEAD,Gun`) plus implicit `Default`, `Ferry`, and `Empty`.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (internal 23 mm `GSh-6-23`, 500 rds) | Unchanged | `HISTORICAL_VERIFIED` | Standard clean configuration ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `Gun` | - | Internal 23 mm `GSh-6-23` (500 rds) | Unchanged | `HISTORICAL_VERIFIED` | Standard cannon-only configuration ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `Ferry` | - | `2x PTB-3000` (Stn 1, 4) | Unchanged | `HISTORICAL_VERIFIED` | Standard 2-tank ferry load on fixed inner wing stations (`PTB-2000` centerline tank absent in vanilla v0.9.3 and logged in `docs/ASSET_GAPS.md`) ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `Default` | - | `8x FAB-500 M-62` (twin Stn 1, 4 + single Stn 2, 3, 5, 6) | Unchanged | `HISTORICAL_VERIFIED` | Standard 6-pylon `Su-24` heavy iron-bomb load (`4,000 kg`) ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `Strike` | - | `12x FAB-250 M-62` (`2x` `MBD3-U6-68` Stn 1, 4 + `2x` twin Stn 2, 3 + `2x` single Stn 5, 6) | Unchanged | `HISTORICAL_VERIFIED` | Matches 3-bomb `MBD3-U6-68` carriage for longer `FAB-250 M-62` plus ventral racks ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html); [Fomin 1996 Su-24 Monograph](https://djvu.online/file/cEizQCb8lLOxD)). |
| `StrikeLongRange` | - | `2x PTB-3000` (Stn 1, 4) + `4x FAB-250` (Stn 2, 3, 5, 6) | Unchanged | `HISTORICAL_VERIFIED` | Standard tanked ventral bombing configuration ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `StrikePrecision` | 1974 | `3x Kh-29T` (`wp_as-14b`, Stn 1, 4, 6) | **`2x Kh-23M` (`wp_as-7\|AS7`, Stn 1, 4); added `1974` date gate** | `HISTORICAL_VERIFIED` | Baseline `Su-24` (`PNS-24 Puma`) could not employ `Kh-29T` (`Su-24M` + `Kaira-24` only); `2x Kh-23`/`Kh-23M` on `APU-68UM` inner wing stations guided via internal `Delta`/`Chaika` was the baseline Su-24's documented guided ASM load (Dec 1973 / 1974 adoption; [Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html); [Airwar.ru Kh-29T](https://www.airwar.ru/weapon/avz/x29t.html); [Airwar.ru Kh-23](https://www.airwar.ru/weapon/avz/x23.html)). |
| `StrikeHeavy` | - | `8x FAB-500 M-62` (twin Stn 1, 4 + single Stn 2, 3, 5, 6) | Unchanged | `HISTORICAL_VERIFIED` | Standard 6-pylon heavy GP bomb load (`4,000 kg`) ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `CAS` | 1974 | `4x B-8M1` (Stn 1, 4 twin) + `4x RBK-250` (Stn 2, 3, 5, 6) | Same stores; added `1974` date gate | `HISTORICAL_VERIFIED` | Confirmed twin `B-8M` 80 mm rocket pods + ventral `RBK-250` cluster bombs; date-gated to `S-8` 1974 trials completion ([Airwar.ru S-8](https://www.airwar.ru/weapon/anur/s8.html); [Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `AntiArmor` | 1975 | `4x S-25` (Stn 1, 4 twin); vanilla bug `BUG-026`: nonexistent `TwinRackLeftWingOuter,TwinRackRightWingOuter` in `SubModelsToHide` | Same stores; added `1975` date gate and removed dead outer-wing hides (`BUG-026`) | `HISTORICAL_VERIFIED` | Documented `4x O-25`/`S-25` carriage on 6-pylon baseline `Su-24`, date-gated to 1975 `S-25` adoption ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html); [Fomin 1996 Su-24 Monograph](https://djvu.online/file/cEizQCb8lLOxD)). |
| `AntiShip` | 1974 | `2x Kh-29T` (Stn 1, 4) + `4x FAB-500` (Stn 2, 3, 5, 6) | **`2x Kh-23M` (`wp_as-7\|AS7`, Stn 1, 4) + `4x FAB-500` (Stn 2, 3, 5, 6); added `1974` date gate** | `HISTORICAL_VERIFIED` | Replaces impossible `Kh-29T` with documented baseline `Su-24` `2x Kh-23M` (`APU-68UM`) plus `4x FAB-500` ventral bombs (`2,578 kg`, date-gated to `Kh-23M` 1974 service entry; [Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html); [Missilery.info Kh-23](https://en.missilery.info/missile/x23)). |
| `AntiShipLongRange` | - | `2x PTB-3000` (Stn 1, 4) + `4x FAB-500` (Stn 2, 3, 5, 6) | Unchanged | `HISTORICAL_VERIFIED` | Standard tanked anti-ship bombing load (`7,140 kg`, within `8,000 kg` max load) ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). |
| `SEAD` | 1980 | `2x Kh-58` (Stn 1, 4) + `1x Fantasmagoria` (Stn 5) | Same stores; added `1980` date gate | `HISTORICAL_VERIFIED` | Late-series baseline Su-24s were retrofitted to carry `Kh-58` + `Fantasmagoria` (`1980+`); pre-1980 `Kh-28` (`AS-9`) is absent in vanilla v0.9.3 and logged in `docs/ASSET_GAPS.md` ([Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html); [Airwar.ru Kh-58U](https://airwar.ru/weapon/avz/x58u.html)). |
| `Recon` | - | `1x PTB-3000` (Stn 1) + `1x Tangazh` (Stn 4) + `1x KKR-M` (Stn 5) | **Removed** | `REMOVED` | Unhistorical: `SRS-14 Tangazh` belonged strictly to the dedicated unarmed `Su-24MR` (centerline station №8, never wing station), `KKR-M` belonged to `Su-17M3R/M4R`, and asymmetric single `PTB-3000` was prohibited ([Airwar.ru Su-24MR](https://airwar.ru/enc/spy/su24mr.html); [Airwar.ru Su-24](https://www.airwar.ru/enc/bomber/su24.html)). Zero vanilla missions reference `wp_su-24a`. |

- **Vanilla mission compatibility:** Zero vanilla mission files reference `wp_su-24a`; removing `Recon` and adding `LoadoutDate_*` gates breaks zero mission contracts.

## Primary & Accredited Sources

1. Airwar.ru Encyclopedia, [Su-24 (Izdeliye 41) Technical Description & Armament](https://www.airwar.ru/enc/bomber/su24.html) (6-pylon early-series vs. 8-pylon `#0815311+` airframe, `PNS-24 Puma`, `Delta`/`Chaika`, `Kh-23`/`Kh-23M`, `Kh-28`, `Kh-58`, `FAB-250`/`500`, `RBK-250`, `B-8M`, `S-25`, `PTB-3000`, `GSh-6-23` 500 rounds)
2. Andrey Fomin, [Фронтовой бомбардировщик Су-24 (Frontline Bomber Su-24, 1996)](https://djvu.online/file/cEizQCb8lLOxD) (weights, station ratings, `O-25`/`S-25`, `MBD3-U6-68`, and `Su-24` vs. `Su-24M` weapons architecture)
3. Airwar.ru Encyclopedia, [Kh-29T (AS-14B)](https://www.airwar.ru/weapon/avz/x29t.html) (confirms `Kh-29T` TV guidance requires `Su-24M` `Kaira-24` / `Tubus-2`, incompatible with baseline `Su-24`)
4. Airwar.ru Encyclopedia, [Kh-23 / Kh-23M (AS-7)](https://www.airwar.ru/weapon/avz/x23.html) and Missilery.info, [Kh-23 / Kh-23M](https://en.missilery.info/missile/x23) (Dec 1973 / 1974 adoption, `APU-68UM`, internal `Delta` guidance on baseline `Su-24`)
5. Airwar.ru Encyclopedia, [Kh-58U (AS-11)](https://airwar.ru/weapon/avz/x58u.html) (`1980` `Kh-58` + `Fantasmagoria` integration)
6. Airwar.ru Encyclopedia, [S-8 80 mm Rocket / B-8M](https://www.airwar.ru/weapon/anur/s8.html) (July 1974 state trials completion)
7. Airwar.ru Encyclopedia, [Su-24MR (Fencer-E)](https://airwar.ru/enc/spy/su24mr.html) (confirms `SRS-14 Tangazh` exclusivity to dedicated `Su-24MR` centerline station №8)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 13 loadouts (`Default`, `Empty`, `Ferry`, and 10 selectable `AvailableLoadouts`) plus `LoadoutDate_*` tags on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, `500` rounds `23 mm`, `15` Chaff, `Recon` removed, `CAS(1974)` / `AntiArmor(1975)` / `SEAD(1980)` date tags, flush `2x AS-7` mounts on `StrikePrecision` and `AntiShip`, clean `Empty` and 2-tank `Ferry`, and clean `AntiArmor` rack visibility after `BUG-026`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
