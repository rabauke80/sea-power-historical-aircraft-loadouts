# Research Dossier: `wp_mig-25bm` (Mikoyan-Gurevich MiG-25BM Foxbat-F)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_mig-25bm` (`original/aircraft/wp_mig-25bm.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1977` (`original/aircraft/wp_mig-25bm_squadrons.ini`; 3 Soviet squadrons plus `[Default]`; historically prototype first flew 27 January 1977, state trials ran 1977–1980, `4x Kh-58U` trials ran 1981, and 40 serial aircraft were produced 1982–1985)
- **Modeled Variant:** Mikoyan-Gurevich MiG-25BM (`Izdeliye 02M`, NATO Foxbat-F) dedicated supersonic SEAD strike aircraft built on the `MiG-25RB` airframe (`Jaguar` passive ELINT/target-acquisition and active ECM suite, no internal cannon, no chaff/flare dispensers, 4 underwing `AKU-58` / `AKU-58-1` launchers for `4x Kh-58/Kh-58U` ARMs, and ventral `5,280 L` / `5,300 L` drop-tank station)
- **Mod Override File:** `mod/aircraft/wp_mig-25bm.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| Fixed ARM & Tank Stores (`wp_as-11`, `wp_tank_5280_mig-25`) | Ungated (`1977+`) | Unchanged (`1977+`) | `wp_as-11` (`Kh-58/Kh-58U`): `- / -`; `wp_tank_5280_mig-25`: `- / -` | Prototype `MiG-25BM` flew 27 January 1977 with `Kh-58` state trials 1977–1980 (`Kh-58` adopted 1980, serial `MiG-25BM` produced 1982–1985). Because `SEAD` is its sole combat loadout and `wp_as-11` has no vanilla `IOCDate`/`FOCDate`, keeping `SEAD` ungated prevents an unarmed gap in 1977–1979 scenarios ([Airwar.ru MiG-25BM](https://www.airwar.ru/enc/fighter/mig25bm.html); [Airwar.ru Kh-58U](https://www.airwar.ru/weapon/avz/x58u.html)). |

## Hardpoint Mapping

Per [Airwar.ru MiG-25BM](https://www.airwar.ru/enc/fighter/mig25bm.html), [Airwar.ru Kh-58U](https://www.airwar.ru/weapon/avz/x58u.html), and [Gordon & Komissarov, Mikoyan MiG-25 Foxbat (Red Star Vol. 34, p. 55)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt), the `MiG-25BM` was developed directly from the `MiG-25RB` airframe (`EmptyMass=18800.0`, `MaxFuel=14470.0` in Sea Power; real MTOW `41,200 kg`) and carried four `Kh-58` / `Kh-58U` (`640 kg` each, `2,560 kg` total) anti-radiation missiles on underwing `AKU-58` / `AKU-58-1` launchers (`AKU58_inner`, `AKU58_outer`). Contrary to the copy-pasted MiG-25P comment in vanilla `wp_mig-25bm.ini`, `MiG-25BM` retained full `5,280 L` / `5,300 L` ventral drop-tank capability for ferry and extended-range flights (`2,130 km` supersonic / `2,400 km` subsonic ferry range; confirmed photographically in [Gordon & Komissarov, p. 55](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)). Real `MiG-25BM` aircraft also retained secondary `MiG-25RB` `4x FAB-500` bombing capability, but the vanilla 3D mesh lacks bomb-rack submodels (logged in `docs/ASSET_GAPS.md`).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_mig-25bm.ini` |
|---|---|---|---|
| `Station1` | Left Wing Inboard `AKU-58` / `AKU-58-1` | Left Wing Station Inner | `wp_as-11` (`Kh-58`/`Kh-58U`, `640 kg`) |
| `Station2` | Left Wing Outboard `AKU-58` / `AKU-58-1` | Left Wing Station Outer | `wp_as-11` (`Kh-58`/`Kh-58U`, `640 kg`) |
| `Station3` | Right Wing Inboard `AKU-58` / `AKU-58-1` | Right Wing Station Inner | `wp_as-11` (`Kh-58`/`Kh-58U`, `640 kg`) |
| `Station4` | Right Wing Outboard `AKU-58` / `AKU-58-1` | Right Wing Station Outer | `wp_as-11` (`Kh-58`/`Kh-58U`, `640 kg`) |
| `Station5` | Ventral Centerline Wet Station (`5,280 L` PTB) | Ventral Centerline (`0,0,0`) | `wp_tank_5280_mig-25` (`4,224 kg` modeled fuel; `Ferry` loadout) |

- **Non-Loadout Weapon System Correction:** Removed ahistorical vanilla `[WeaponSystem2]` (`Type=Chaff`, `WP_AIR_CHAFF_DISP`, `15x all_air_chaff_heavy`) and `[WeaponMagazineChaff]`, setting `NumberOfWeaponSystems=1`; `MiG-25BM` relied on its `Jaguar` active ECM suite (`Siren-1D-OZH` / `SPS-151 Lyutik`) with no chaff/flare dispensers ([Airwar.ru MiG-25BM](https://www.airwar.ru/enc/fighter/mig25bm.html)).
- **Loadout Mass Verification:**
  - `Default` / `SEAD`: `4x 640 = 2,560 kg` (`35,830 kg` modeled TOW, within `41,200 kg` MTOW)
  - `Ferry`: `~4,500 kg` ventral drop tank (`~37,770 kg` modeled TOW, within `41,200 kg` MTOW)
- **Out-of-Scope Baseline Observation (Untouched):** Vanilla `[SensorSystem2]` copy-pasted the interceptor `Smerch-A3` air-to-air radar onto `wp_mig-25bm.ini`, whereas the real `MiG-25BM` carried no air-to-air radar (only passive `Jaguar` / `Sych-M` ELINT/SEAD sensors inside the lengthened dielectric nose); sensor sections remain untouched under loadout-only scope ([Airwar.ru MiG-25BM](https://www.airwar.ru/enc/fighter/mig25bm.html)).

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (with ahistorical `15x` chaff) | Clean (chaff removed) | `HISTORICAL_VERIFIED` | Clean SEAD airframe with zero external stores, zero internal gun, and no chaff dispensers (`AKU58_inner`/`AKU58_outer` remain visible per vanilla wing-pylon convention) ([Airwar.ru MiG-25BM](https://www.airwar.ru/enc/fighter/mig25bm.html)). |
| `Ferry` | - | Missing (copy-pasted MiG-25P comment) | **Added `1x wp_tank_5280_mig-25` (Stn 5)** | `HISTORICAL_VERIFIED` | Built on the `MiG-25RB` airframe, `MiG-25BM` carried the `5,280 L` / `5,300 L` ventral drop tank for `2,130–2,400 km` ferry range, confirmed photographically ([Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt), p. 55; [Airwar.ru MiG-25BM](https://www.airwar.ru/enc/fighter/mig25bm.html)). |
| `Default` | - | `4x wp_as-11` (Stn 1–4) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Primary SEAD combat armament of `4x Kh-58/Kh-58U` (`2,560 kg`) on underwing `AKU-58` launchers ([Airwar.ru MiG-25BM](https://www.airwar.ru/enc/fighter/mig25bm.html); [Airwar.ru Kh-58U](https://www.airwar.ru/weapon/avz/x58u.html)). |
| `SEAD` | - | `4x wp_as-11` (Stn 1–4) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Standard operational `MiG-25BM` anti-SAM suppression fit (`4x Kh-58/Kh-58U` on `AKU-58`) ([Airwar.ru MiG-25BM](https://www.airwar.ru/enc/fighter/mig25bm.html); [Airwar.ru Kh-58U](https://www.airwar.ru/weapon/avz/x58u.html)). |

- **Vanilla Mission Compatibility:** No vanilla missions reference `wp_mig-25bm`.

## Primary & Accredited Sources

1. Yefim Gordon & Dmitriy Komissarov, [Mikoyan MiG-25 Foxbat: Guardian of the Soviet Borders (Red Star Vol. 34, Internet Archive)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt) (p. 55 photographic confirmation of `5,280 L` ventral drop tank on `MiG-25BM`, `MiG-25RB` airframe lineage, `4x Kh-58` SEAD role)
2. Airwar.ru Aviation Encyclopedia, [MiG-25BM (Izdeliye 02M)](https://www.airwar.ru/enc/fighter/mig25bm.html) (prototype 27 Jan 1977, state trials 1977–1980, `4x Kh-58U` 1981 trials, serial production 1982–1985, `Jaguar` active ECM suite, `5,300 L` PTB ferry ranges `2,130/2,400 km`, secondary bomb capability)
3. Airwar.ru Weapons Encyclopedia, [Kh-58 / Kh-58U (AS-11 Kilter) Anti-Radiation Missile](https://www.airwar.ru/weapon/avz/x58u.html) (`1980` adoption, `AKU-58` / `AKU-58-1` launchers, `640 kg` launch mass)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 4 loadouts (`Empty`, `Ferry`, `Default`, `SEAD`) on 2026-12-30: verified `Source: Historical Aircraft Loadouts`, zero chaff countermeasures, clean empty `AKU-58` rails on `Empty`, flush `4x AS-11` on `Default` and `SEAD`, flush newly added ventral `5,280 L` drop tank (`Station5=0,0,0`, `100% Drop Fueltanks`) on `Ferry` with zero clipping or pylon gaps, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
