# Research Dossier: `wp_tu-22m2` (Tupolev Tu-22M2 Backfire-B)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_tu-22m2` (`original/aircraft/wp_tu-22m2.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1976` (`original/aircraft/wp_tu-22m2_squadrons.ini`: `[Default]` plus `Squadron1`–`Squadron14`, 15 Soviet entries, all `ServiceDate=1976`; first Tu-22M2 flew 7 May 1973, fleet deliveries to AV-MF and Long-Range Aviation began 1974–1975, `K-22M` missile complex formally adopted into service in August 1976)
- **Modeled Variant:** Tupolev Tu-22M2 (Izdeliye 45-02 / Backfire-B) variable-sweep maritime strike and long-range missile carrier (`PN-A` attack radar, `NK-22` turbofans, `UKU-9A-502` remotely controlled tail turret with twin `2x GSh-23L` 23 mm cannons and **`1,200 rounds`** total—600 rounds per gun—and 3 `BD-45` `Kh-22` missile stations)
- **Mod Override File:** `mod/aircraft/wp_tu-22m2.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `wp_as-4` (`Kh-22M` / `Kh-22N` active-radar ASM) | None | **Unchanged (`1976+`)** | Unset (always available) | Base `K-22` adopted 9 Feb 1971; upgraded `Kh-22M` adopted 1974 and `Kh-22N` adopted **1976**, coinciding with `Tu-22M2` `K-22M` August 1976 adoption and `ServiceDate=1976` ([Airwar.ru Kh-22](https://www.airwar.ru/weapon/kr/x22.html); [Missilery.info Kh-22](https://en.missilery.info/missile/x22); [Testpilot.ru Tu-22M2](https://testpilot.ru/russia/tupolev/145/02/)). |
| `wp_as-4b` (`Kh-22MA` / `Kh-22NA` inertial land-attack, labeled `Kh-22MP` in vanilla UI) | None | **Unchanged (`1976+`)** | Unset (always available) | Inertial land-attack `Kh-22MA` (1974) / `Kh-22NA` (1976) match `wp_as-4b.ini`'s inertial land-attack guidance (`GuidanceType=0`, `CanNotAttackTypes=Vessel,Submarine`) and align with `ServiceDate=1976` ([Airwar.ru Kh-22](https://www.airwar.ru/weapon/kr/x22.html); [Missilery.info Kh-22](https://en.missilery.info/missile/x22)). |
| `[WeaponMagazineGSh-23L]` (`UKU-9A-502` tail turret) | `400` rounds | **`1200` rounds** (`2x GSh-23L`, 600 rpg) | - | `Tu-22M2` mounted the `UKU-9A-502` tail turret with **two** `GSh-23L` cannons fed `600 rounds` each (`1,200 rounds` total); vanilla `400` was one-third of historical capacity ([Shirokorad / RuAviGun048](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun048.htm); [Airwar.ru Tu-22M2](https://www.airwar.ru/enc/bomber/tu22m2.html); [Gordon & Rigmant Tu-22/Tu-22M](https://dn720001.ca.archive.org/0/items/tu_20220913/Tu-22_text.pdf)). |

## Hardpoint Mapping

Per [Airwar.ru Tu-22M2](https://www.airwar.ru/enc/bomber/tu22m2.html) and [Gordon & Rigmant, *Tupolev Tu-22 'Blinder', Tu-22M 'Backfire'*](https://dn720001.ca.archive.org/0/items/tu_20220913/Tu-22_text.pdf), the `Tu-22M2` has empty mass `~53,500–54,000 kg`, internal fuel `~53,500 kg` (no external drop tanks; `[WeaponSystem1Ferry]` properly omitted), maximum takeoff weight `122,000 kg`, maximum combat payload `24,000 kg` (missile load up to `3x Kh-22` at `~5,800 kg` each = `~17,400 kg` in overload configuration), and **3 `Kh-22` missile stations** (`1x BD-45F` semi-recessed under the fuselage bomb bay + `2x BD-45K` under the fixed inner wing gloves). Conventional bomb bay / external `MBD6-67U` racks are not modeled on the vanilla `wp_tu-22m2` 3D mesh and are documented in `docs/ASSET_GAPS.md`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_tu-22m2.ini` |
|---|---|---|---|
| `Station1` | Port `BD-45K` (inner wing glove) | Left Wing Station | `wp_as-4`, `wp_as-4b` |
| `Station2` | Centerline `BD-45F` (semi-recessed ventral bay) | Center Station | `wp_as-4`, `wp_as-4b` |
| `Station3` | Starboard `BD-45K` (inner wing glove) | Right Wing Station | `wp_as-4`, `wp_as-4b` |

- **Loadout Mass Verification (All Within 122,000 kg MTOW & 24,000 kg Max Load):**
  - `Empty`: `0 kg`
  - `AntiShipLongRange` / `StrikeLongRange`: `1x ~5,800 = ~5,800 kg` (normal long-range sortie)
  - `Default` / `AntiShip`: `2x ~5,800 = ~11,600 kg` (standard 2-missile anti-CVBG sortie)
  - `AntiShipHeavy` / `StrikeHeavy`: `3x ~5,800 = ~17,400 kg` (documented maximum 3-missile overload configuration with reduced fuel/range)

## Loadout Audit

All 5 selectable vanilla `AvailableLoadouts` (`AntiShip,AntiShipLongRange,AntiShipHeavy,StrikeLongRange,StrikeHeavy`) plus implicit `Default` and `Empty` are preserved intact; the only INI change is correcting the `UKU-9A-502` tail turret magazine from `400` to `1,200` rounds.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`UKU-9A-502` tail turret `400` rds) | Clean (**`1,200` rds** in `UKU-9A-502`) | `HISTORICAL_VERIFIED` | Standard clean configuration with corrected `2x GSh-23L` (`1,200` rds) tail turret magazine ([Airwar.ru Tu-22M2](https://www.airwar.ru/enc/bomber/tu22m2.html); [Shirokorad / RuAviGun048](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun048.htm)). |
| `Default` | - | `2x Kh-22` (`wp_as-4`, Stn 1, 3) | Unchanged stores (`1,200` rds tail gun) | `HISTORICAL_VERIFIED` | Standard two-missile `BD-45K` anti-carrier configuration ([Airwar.ru Tu-22M2](https://www.airwar.ru/enc/bomber/tu22m2.html); [Gordon & Rigmant Tu-22/Tu-22M](https://dn720001.ca.archive.org/0/items/tu_20220913/Tu-22_text.pdf)). |
| `AntiShip` | - | `2x Kh-22` (`wp_as-4`, Stn 1, 3) | Unchanged stores (`1,200` rds tail gun) | `HISTORICAL_VERIFIED` | Standard AV-MF anti-CVBG sortie (`2x BD-45K`); preserves both vanilla mission contracts (`01A Senkaku Run.ini`, `Mind the Gap - Original 1988.ini`) ([Airwar.ru Tu-22M2](https://www.airwar.ru/enc/bomber/tu22m2.html)). |
| `AntiShipLongRange` | - | `1x Kh-22` (`wp_as-4`, Stn 2) | Unchanged stores (`1,200` rds tail gun) | `HISTORICAL_VERIFIED` | Standard maximum-range single semi-recessed `BD-45F` sortie minimizing drag and fuel burn ([Airwar.ru Tu-22M2](https://www.airwar.ru/enc/bomber/tu22m2.html); [Gordon & Rigmant Tu-22/Tu-22M](https://dn720001.ca.archive.org/0/items/tu_20220913/Tu-22_text.pdf)). |
| `AntiShipHeavy` | - | `3x Kh-22` (`wp_as-4`, Stn 1, 2, 3) | Unchanged stores (`1,200` rds tail gun) | `HISTORICAL_VERIFIED` | Documented maximum 3-missile overload configuration (`1x BD-45F` + `2x BD-45K`), rarely flown operationally due to drag/range penalty but certified and carried on `Tu-22M2` ([Airwar.ru Tu-22M2](https://www.airwar.ru/enc/bomber/tu22m2.html); [Gordon & Rigmant Tu-22/Tu-22M](https://dn720001.ca.archive.org/0/items/tu_20220913/Tu-22_text.pdf)). |
| `StrikeLongRange` | - | `1x Kh-22` land-attack (`wp_as-4b`, Stn 2) | Unchanged stores (`1,200` rds tail gun) | `HISTORICAL_VERIFIED` | Standard long-range single semi-recessed `Kh-22MA`/`Kh-22NA` inertial installation-attack configuration ([Airwar.ru Kh-22](https://www.airwar.ru/weapon/kr/x22.html); [Missilery.info Kh-22](https://en.missilery.info/missile/x22)). |
| `StrikeHeavy` | - | `3x Kh-22` land-attack (`wp_as-4b`, Stn 1, 2, 3) | Unchanged stores (`1,200` rds tail gun) | `HISTORICAL_VERIFIED` | Documented maximum 3-missile `Kh-22MA`/`Kh-22NA` overload land-attack configuration ([Airwar.ru Tu-22M2](https://www.airwar.ru/enc/bomber/tu22m2.html); [Missilery.info Kh-22](https://en.missilery.info/missile/x22)). |

- **Vanilla mission compatibility:** Both vanilla mission contracts (`Campaign Scenarios\Pacific Strike\01A Senkaku Run.ini` -> `AntiShip`; `NATO\Mind the Gap - Original 1988.ini` -> `AntiShip`) are preserved intact.

## Primary & Accredited Sources

1. Airwar.ru Encyclopedia, [Tu-22M2 Technical Description & Armament](https://www.airwar.ru/enc/bomber/tu22m2.html) (weights, `BD-45F`/`BD-45K` 1/2/3-missile `Kh-22` configurations, `UKU-9A-502` `2x GSh-23L` tail turret, no external drop tanks)
2. Yefim Gordon and Vladimir Rigmant, [Tupolev Tu-22 'Blinder', Tu-22M 'Backfire' (Aerofax / Midland)](https://dn720001.ca.archive.org/0/items/tu_20220913/Tu-22_text.pdf) (`Tu-22M2` service history, 1/2/3 `Kh-22` carriage doctrine, `UKU-9A-502` 1,200 rounds)
3. Testpilot.ru, [Tupolev Tu-22M2 (Izdeliye 45-02) Trials & Acceptance](https://testpilot.ru/russia/tupolev/145/02/) (May 1973 first flight, August 1976 formal adoption of `K-22M` complex)
4. Airwar.ru Encyclopedia, [Kh-22 / Kh-22M / Kh-22N (AS-4 Kitchen)](https://www.airwar.ru/weapon/kr/x22.html) and Missilery.info, [Kh-22 Missile Complex](https://en.missilery.info/missile/x22) (1971/1974/1976 acceptance timeline, active-radar anti-ship vs. inertial land-attack variants)
5. A. B. Shirokorad, [История авиационного вооружения — Bomber Defensive Turrets (`UKU-9A-502`)](https://ser-sarajkin.narod2.ru/ALL_OUT/TiVOut10/RuAviGun/RuAviGun048.htm) (`UKU-9A-502` twin `GSh-23L` with `1,200 rounds` = `600 rpg`)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across `Default` and all 5 selectable `AvailableLoadouts` (`AntiShip`, `AntiShipLongRange`, `AntiShipHeavy`, `StrikeLongRange`, `StrikeHeavy`) on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, `1,200` rounds `23 mm` on the `UKU-9A-502` tail turret, `20` Chaff, and clean underwing `BD-45K` and vanilla semi-recessed centerline `BD-45F` `AS-4`/`AS-4B` mounts, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
