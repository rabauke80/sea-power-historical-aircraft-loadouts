# Research Dossier: `wp_tu-16k` (Tupolev Tu-16K-10 / Tu-16K-10-26 Badger-C/G)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_tu-16k` (`original/aircraft/wp_tu-16k.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1959` (`original/aircraft/wp_tu-16k_squadrons.ini`: `[Default]` plus `Squadron1`–`Squadron12`, 13 Soviet entries, all `ServiceDate=1959`; serial `Tu-16K-10` deliveries to AV-MF began 1959–1960, `K-10S` formally adopted 12 August 1961, upgraded `Tu-16K-10-26` dual-system conversion introduced from 1969–1970 with `KSR-5`, and `K-10SP` EW jammer drone adopted 11 April 1979)
- **Modeled Variant:** Tupolev Tu-16K-10 (Badger-C, 1959–1968, nose `YeN` radar + centerline `BD-238` for `1x K-10S`) evolving into upgraded Tu-16K-10-26 (Badger-C Mod, 1969+, retaining `BD-238` while adding underwing `BD-352` pylons for `2x KSR-5` and `1979+` `K-10SP Azaliya` EW drone), armed with the `PV-23` defensive armament system of three twin `23 mm AM-23` turrets (`DK-7` tail `1,000 rds`, `DT-N7S` ventral `700 rds`, `DT-V7` dorsal `500 rds` = **`2,200 rounds`** total; nose fixed `AM-23` omitted on `Tu-16K-10` nose radar installation)
- **Mod Override File:** `mod/aircraft/wp_tu-16k.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `Default` (`wp_as-2`) | `2x wp_as-6` (`Stn 1, 3`) | **`1x wp_as-2` (`Stn 2`, `1959+`)** | `wp_as-2`: unset; `wp_as-6`: unset | `K-10S` (`wp_as-2`) entered AV-MF fleet deliveries in **1959–1960** (formally adopted by USSR Council of Ministers Decree No. 742-315 of 12 August 1961), whereas `KSR-5` (`wp_as-6`) was adopted by Decree No. 882-315 of **12 November 1969** (MoD Order 4 December 1969); assigning `1x wp_as-2` to `Default` keeps the default loadout historically valid across the entire `1959+` `Tu-16K-10` / `Tu-16K-10-26` service window because Sea Power's `DateBased_*` syntax only swaps munitions on identical stations ([Airwar.ru K-10S](https://www.airwar.ru/weapon/pkr/k10c.html); [Airwar.ru KSR-5](https://www.airwar.ru/weapon/kr/ksr5.html); [Airwar.ru Tu-16K-10](https://airwar.ru/enc/bomber/tu16k10.html); [Airwar.ru Tu-16K-10-26](https://airwar.ru/enc/bomber/tu16k10-26.html)). |
| `LoadoutDate_Strike` | None | **`1969`** | `wp_as-6`: unset | Gates `2x KSR-5` (`wp_as-6`) to **1969** `KSR-5` adoption ([Airwar.ru KSR-5](https://www.airwar.ru/weapon/kr/ksr5.html); [Missilery.info KSR-5](https://en.missilery.info/missile/kcr-5)). |
| `LoadoutDate_StrikeHeavy` | None | **`1969`** | `wp_as-6`: unset; `wp_as-2`: unset | Gates `Tu-16K-10-26` dual-system `2x KSR-5` + `1x K-10S` overload to **1969** `KSR-5` adoption ([Airwar.ru Tu-16K-10-26](https://airwar.ru/enc/bomber/tu16k10-26.html); [Airwar.ru KSR-5](https://www.airwar.ru/weapon/kr/ksr5.html)). |
| `LoadoutDate_SEAD` | None | **`1979`** | `wp_as-2b`: unset | `K-10SP Azaliya` (`wp_as-2b`) EW jammer drone was developed 1972–1979 and formally adopted by USSR Ministry of Defense Order of **11 April 1979** ([Airwar.ru K-10S](https://www.airwar.ru/weapon/pkr/k10c.html); [Missilery.info K-10S](https://en.missilery.info/missile/k-10c)). |
| `StrikeLongRange` (`wp_as-2`) | None | **Unchanged (`1959+`)** | `wp_as-2`: unset | Matches `ServiceDate=1959` AV-MF `Tu-16K-10` fleet deliveries ([Airwar.ru Tu-16K-10](https://airwar.ru/enc/bomber/tu16k10.html); [Airwar.ru K-10S](https://www.airwar.ru/weapon/pkr/k10c.html)). |
| `PV-23` `AM-23` Turret Magazines | `400` / `400` / `400` (`1,200` total) | **Tail `1000` / Ventral `700` / Dorsal `500` (`2,200` total)** | - | Exact `Tu-16` `PV-23` defensive ammunition allocations: `DK-7` tail `1,000 rds` (`500 rpg`), `DT-N7S` ventral `700 rds` (`350 rpg`), `DT-V7` dorsal `500 rds` (`250 rpg`) ([Shirokorad / RuAviGun048](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun048.htm); [Shirokorad / Commi AM-23](https://commi.narod.ru/txt/shirad/185.htm)). |

## Hardpoint Mapping

Per [Airwar.ru Tu-16K-10](https://airwar.ru/enc/bomber/tu16k10.html) and [Airwar.ru Tu-16K-10-26](https://airwar.ru/enc/bomber/tu16k10-26.html), the `Tu-16K-10` / `Tu-16K-10-26` has empty mass `~37,200–38,500 kg`, internal fuel `~34,000–36,000 kg` (no external drop tanks; `[WeaponSystem1Ferry]` properly omitted), maximum takeoff weight `75,800–79,000 kg`, and **3 missile hardpoints**: one centerline semi-recessed `BD-238` beam inside the modified bomb bay (`1x K-10S` or `1x K-10SP`, `~4,533 kg`) plus two underwing `BD-352` pylons added on the `Tu-16K-10-26` conversion (`2x KSR-5`, `~3,900 kg` each). The `KSR-5P` anti-radiation missile is absent from vanilla v0.9.3 and logged in `docs/ASSET_GAPS.md`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_tu-16k.ini` |
|---|---|---|---|
| `Station1` | Port Underwing `BD-352` (`Tu-16K-10-26`, 1969+) | Left Wing Station | `wp_as-6` |
| `Station2` | Centerline Semi-Recessed `BD-238` (`Tu-16K-10`, 1959+) | Center Station | `wp_as-2`, `wp_as-2b` |
| `Station3` | Starboard Underwing `BD-352` (`Tu-16K-10-26`, 1969+) | Right Wing Station | `wp_as-6` |

- **Loadout Mass Verification (All Within 75,800–79,000 kg MTOW):**
  - `Empty`: `0 kg`
  - `Default` / `StrikeLongRange` / `SEAD`: `1x ~4,533 = ~4,533 kg`
  - `Strike` (1969+): `2x ~3,900 = ~7,800 kg`
  - `StrikeHeavy` (1969+): `2x ~3,900 + 1x ~4,533 = ~12,333 kg` (documented `Tu-16K-10-26` maximum 3-missile overload; reduced fuel load required to stay within `79,000 kg` MTOW)

## Loadout Audit

All 4 selectable vanilla `AvailableLoadouts` (`Strike,StrikeLongRange,StrikeHeavy,SEAD`) plus implicit `Default` and `Empty` are preserved.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`3x` twin `AM-23` turrets at `400` rds each) | Clean (**`1000`/`700`/`500` rds** on Tail/Ventral/Dorsal `AM-23` turrets) | `HISTORICAL_VERIFIED` | Standard clean configuration with exact `PV-23` turret ammunition capacities ([Shirokorad / RuAviGun048](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun048.htm); [Shirokorad / Commi AM-23](https://commi.narod.ru/txt/shirad/185.htm)). |
| `Default` | - | `2x KSR-5` (`wp_as-6`, Stn 1, 3) | **`1x K-10S` (`wp_as-2`, Stn 2; `ReadyUpTime=50`)** | `HISTORICAL_VERIFIED` | Historical baseline `Tu-16K-10` and retained `Tu-16K-10-26` centerline `K-10S` anti-ship configuration valid across the full `1959+` service window, avoiding anachronistic `1959–1968` `KSR-5` spawns ([Airwar.ru Tu-16K-10](https://airwar.ru/enc/bomber/tu16k10.html); [Airwar.ru Tu-16K-10-26](https://airwar.ru/enc/bomber/tu16k10-26.html); [Airwar.ru K-10S](https://www.airwar.ru/weapon/pkr/k10c.html)). |
| `Strike` | 1969 | `2x KSR-5` (`wp_as-6`, Stn 1, 3) | Same stores; added `1969` date gate | `HISTORICAL_VERIFIED` | Standard `Tu-16K-10-26` two-missile `KSR-5` strike load, gated to `1969` adoption ([Airwar.ru KSR-5](https://www.airwar.ru/weapon/kr/ksr5.html); [Missilery.info KSR-5](https://en.missilery.info/missile/kcr-5)). |
| `StrikeLongRange` | - | `1x K-10S` (`wp_as-2`, Stn 2) | Unchanged stores (corrected turret ammo) | `HISTORICAL_VERIFIED` | Standard `Tu-16K-10` single semi-recessed `K-10S` anti-ship sortie available across the full `1959+` service window ([Airwar.ru Tu-16K-10](https://airwar.ru/enc/bomber/tu16k10.html); [Airwar.ru K-10S](https://www.airwar.ru/weapon/pkr/k10c.html)). |
| `StrikeHeavy` | 1969 | `2x KSR-5` (Stn 1, 3) + `1x K-10S` (Stn 2) | Same stores; added `1969` date gate | `HISTORICAL_VERIFIED` | Documented `Tu-16K-10-26` dual-system 3-missile overload (`2x BD-352` + `1x BD-238`), gated to `1969` ([Airwar.ru Tu-16K-10-26](https://airwar.ru/enc/bomber/tu16k10-26.html)). |
| `SEAD` | 1979 | `1x K-10SP` (`wp_as-2b`, Stn 2) | Same stores; added `1979` date gate | `HISTORICAL_VERIFIED` | Documented `K-10SP Azaliya` EW jammer drone carried on `BD-238`, gated to 11 April 1979 MoD adoption ([Airwar.ru K-10S](https://www.airwar.ru/weapon/pkr/k10c.html); [Missilery.info K-10S](https://en.missilery.info/missile/k-10c)). |

- **Vanilla mission compatibility:** Zero vanilla mission files reference `wp_tu-16k`; updating `Default` and date-gating `Strike`, `StrikeHeavy`, and `SEAD` breaks zero mission contracts.

## Primary & Accredited Sources

1. Airwar.ru Encyclopedia, [Tu-16K-10 (Badger-C)](https://airwar.ru/enc/bomber/tu16k10.html) (1959–1960 AV-MF deliveries, `YeN` radar, `BD-238` centerline `K-10S` carriage, omission of fixed nose `AM-23`)
2. Airwar.ru Encyclopedia, [Tu-16K-10-26 (Badger-C Mod)](https://airwar.ru/enc/bomber/tu16k10-26.html) (`BD-352` underwing `KSR-5` integration and 3-missile `2x KSR-5` + `1x K-10S` dual-system capability)
3. Airwar.ru Encyclopedia, [K-10S / K-10SP (AS-2 Kipper)](https://www.airwar.ru/weapon/pkr/k10c.html) and Missilery.info, [K-10S Complex](https://en.missilery.info/missile/k-10c) (`K-10S` Decree No. 742-315 of 12 August 1961; `K-10SP Azaliya` MoD Order of 11 April 1979)
4. Airwar.ru Encyclopedia, [KSR-5 (AS-6 Kingfish)](https://www.airwar.ru/weapon/kr/ksr5.html) and Missilery.info, [KSR-5 Complex](https://en.missilery.info/missile/kcr-5) (`KSR-5` Decree No. 882-315 of 12 November 1969, `K-26` MoD Order of 4 December 1969)
5. A. B. Shirokorad, [История авиационного вооружения — Tu-16 `PV-23` Defensive Turrets](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun048.htm) and [AM-23 23 mm Aircraft Cannon](https://commi.narod.ru/txt/shirad/185.htm) (`DK-7` tail `1,000 rds`, `DT-N7S` ventral `700 rds`, `DT-V7` dorsal `500 rds` = `2,200` total)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 6 loadouts (`Default`, `Empty`, `Strike`, `StrikeLongRange`, `StrikeHeavy`, `SEAD`) plus `LoadoutDate_*` tags on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, `2,200` total `23 mm` `AM-23` rounds (`1000`/`700`/`500`), `20` Chaff, `Strike(1969)` / `StrikeHeavy(1969)` / `SEAD(1979)` date tags, clean `Empty`, `1x AS-2` on `Default` and `StrikeLongRange`, and flush `AS-6` / `AS-2` / `AS-2B` mounts, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
