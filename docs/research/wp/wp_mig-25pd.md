# Research Dossier: `wp_mig-25pd` (Mikoyan-Gurevich MiG-25PD Foxbat-E)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_mig-25pd` (`original/aircraft/wp_mig-25pd.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1978` (`original/aircraft/wp_mig-25pd_squadrons.ini`; 6 Soviet PVO fighter-interceptor squadrons plus `[Default]`)
- **Modeled Variant:** Mikoyan-Gurevich MiG-25PD (`Izdeliye 84D`, NATO Foxbat-E) upgraded look-down/shoot-down Mach 2.83 interceptor (`RP-25M Sapfir-25` pulse-Doppler radar, `TP-26Sh1` undernose IRST, `SPO-15` RWR, no internal cannon, no production chaff/flare dispensers, 4 wing `APU-84-46` pylons with optional outer twin `APU-60-2` rails, and ventral `5,280 L` / `5,300 L` drop-tank station)
- **Mod Override File:** `mod/aircraft/wp_mig-25pd.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| Fixed BVR AAM Stores (`wp_aa-6c`, `wp_aa-6d`) | Ungated (`1978+`) | Unchanged (`1978+`) | `wp_aa-6c` (`R-40RD`): `1978 / 1980`; `wp_aa-6d` (`R-40TD`): `1978 / 1980` | `MiG-25PD` entered serial production in 1978 and `R-40RD`/`R-40TD` were adopted on 30 June 1979 (`MiG-25-40D` decree 16 June 1980), aligning directly with `IOCDate=1978` and `FOCDate=1980` ([Airwar.ru R-40D](https://www.airwar.ru/weapon/avv/k40d.html); [Missilery.info R-40](https://en.missilery.info/missile/r40)). |
| Fixed WVR AAM Store (`wp_aa-8`) | Ungated (`1978+`) | Unchanged (`1978+`) | `wp_aa-8` (`R-60/R-60M`): `- / 1982` | `MiG-25PD` carried `4x R-60` (adopted 1974) on outboard twin `APU-60-2` rails from 1978 initial service and transitioned seamlessly to `R-60M` (1982); vanilla Sea Power v0.9.3 has only a single `wp_aa-8` INI (logged in `docs/ASSET_GAPS.md`), so keeping `AirToAirLongRange` ungated accurately reflects `1978+` operational capability ([MiG-25PD Flight Manual](https://www.secretprojects.co.uk/MiG-25PD%20Flight%20and%20Combat%20Employment%20Training%20Manual-OCR.pdf); [Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)). |

## Hardpoint Mapping

Per the official [MiG-25PD / MiG-25PDS Flight and Combat Employment Training Manual (pp. 5, 24)](https://www.secretprojects.co.uk/MiG-25PD%20Flight%20and%20Combat%20Employment%20Training%20Manual-OCR.pdf), [Gordon & Komissarov, Mikoyan MiG-25 Foxbat (Red Star Vol. 34)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt), and [Testpilot.ru MiG-25PD](https://testpilot.ru/rossiya/mikoyan/mig25pd/2/), the `MiG-25PD` has empty weight `~18,800–20,000 kg` (Sea Power `EmptyMass=18800.0`), internal fuel `14,570 kg` (`MaxFuel=14570.0`), and maximum takeoff weight `41,200 kg` with the `5,280 L` / `5,300 L` (`4,370–4,450 kg` real T-6 fuel; `4,224 kg` modeled in `wp_tank_5280_mig-25`) ventral drop tank. Its three standard combat suspension variants were: `2x R-40TD` (inner) + `2x R-40RD` (outer), `4x R-40RD`, or `2x R-40RD` (inner) + `4x R-60/R-60M` (outer twin `APU-60-2`). Carrying the ventral drop tank restricted maximum speed to Mach `1.5` / `1,000 km/h` IAS (versus Mach `2.83` clean-belly intercept).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_mig-25pd.ini` |
|---|---|---|---|
| `Station1` | Left Wing Inboard `APU-84-46` | Left Wing Station Inner R-40 | `wp_aa-6d` (`R-40TD`, `471 kg`), `wp_aa-6c` (`R-40RD`, `469 kg`) |
| `Station2` | Left Wing Outboard `APU-84-46` | Left Wing Station Outer R-40 | `wp_aa-6c` (`R-40RD`, `469 kg`) |
| `Station3` | Right Wing Inboard `APU-84-46` | Right Wing Station Inner R-40 | `wp_aa-6d` (`R-40TD`, `471 kg`), `wp_aa-6c` (`R-40RD`, `469 kg`) |
| `Station4` | Right Wing Outboard `APU-84-46` | Right Wing Station Outer R-40 | `wp_aa-6c` (`R-40RD`, `469 kg`) |
| `Station5` | Left Wing Outboard `APU-60-2` Lower Rail | Left Wing APU under | `wp_aa-8` (`R-60/R-60M`, `44 kg`) |
| `Station6` | Left Wing Outboard `APU-60-2` Side Rail | Left Wing APU side | `wp_aa-8` (`R-60/R-60M`, `44 kg`) |
| `Station7` | Right Wing Outboard `APU-60-2` Lower Rail | Right Wing APU under | `wp_aa-8` (`R-60/R-60M`, `44 kg`) |
| `Station8` | Right Wing Outboard `APU-60-2` Side Rail | Right Wing APU side | `wp_aa-8` (`R-60/R-60M`, `44 kg`) |
| `Station9` | Ventral Centerline Wet Station (`5,280 L` PTB) | Ventral Centerline (`0,0,0`) | `wp_tank_5280_mig-25` (`4,224 kg` modeled fuel) |

- **Non-Loadout Weapon System Correction:** Removed ahistorical vanilla `[WeaponSystem2]` (`Type=Chaff`, `WP_AIR_CHAFF_DISP`, `15x all_air_chaff_heavy`), `[WeaponSystem2Ferry]`, and `[WeaponMagazineChaff]`, setting `NumberOfWeaponSystems=1`; standard production `MiG-25PD`/`PDS` interceptors had no chaff/flare dispensers (`KDS-155` dispensers were tested only experimentally on `MiG-25PDSL` `#7011`/`#94` in 1982–1985) ([Airwar.ru MiG-25PD](https://www.airwar.ru/enc/fighter/mig25pd.html); [Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)).
- **Loadout Mass Verification:**
  - `Default` / `AirToAirIntercept`: `2x 471 + 2x 469 = 1,880 kg` (`35,250 kg` modeled TOW, clean belly for Mach 2.83)
  - `AirToAirLongRange`: `2x 469 + 4x 44 + ~4,500 PTB = ~5,614 kg` (`~38,984 kg` modeled TOW, within `41,200 kg` MTOW)
  - `Ferry`: `~4,500 kg` ventral drop tank (`~37,870 kg` modeled TOW)

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=APU-60-2_*`, ahistorical `15x` chaff) | Clean (chaff removed) | `HISTORICAL_VERIFIED` | Clean `MiG-25PD` airframe with `APU-60-2` twin adapters/rails hidden and no chaff dispensers ([Airwar.ru MiG-25PD](https://www.airwar.ru/enc/fighter/mig25pd.html)). |
| `Ferry` | - | `1x wp_tank_5280_mig-25` (Stn 9; `APU-60-2_*` hidden) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Verified `5,280 L` / `5,300 L` ventral ferry tank introduced on `MiG-25PD` ([Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)). |
| `Default` | - | `2x wp_aa-6d` (Stn 1, 3) + `2x wp_aa-6c` (Stn 2, 4) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Standard clean-belly Mach 2.83 intercept fit (`2x R-40TD` inboard + `2x R-40RD` outboard) ([Testpilot.ru MiG-25PD](https://testpilot.ru/rossiya/mikoyan/mig25pd/2/); [MiG-25PD Flight Manual](https://www.secretprojects.co.uk/MiG-25PD%20Flight%20and%20Combat%20Employment%20Training%20Manual-OCR.pdf)). |
| `AirToAirIntercept` | - | `2x wp_aa-6d` + `2x wp_aa-6c` + `1x wp_tank_5280_mig-25` (Stn 9) | **`2x wp_aa-6d` (Stn 1, 3) + `2x wp_aa-6c` (Stn 2, 4)** (ventral tank & chaff removed) | `HISTORICAL_VERIFIED` | Ventral PTB caps maximum speed at Mach 1.5 / 1,000 km/h IAS ([MiG-25PD Flight Manual](https://www.secretprojects.co.uk/MiG-25PD%20Flight%20and%20Combat%20Employment%20Training%20Manual-OCR.pdf), p. 24); removing the drop tank restores the historical clean-belly Mach 2.83 supersonic point-interception configuration ([Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)). |
| `AirToAirLongRange` | - | Asymmetric `1x wp_aa-6c` (Stn 1) + `1x wp_aa-6d` (Stn 3) + `4x wp_aa-8` + `1x wp_tank_5280_mig-25` | **Symmetric `2x wp_aa-6c` (Stn 1, 3) + `4x wp_aa-8` (Stn 5–8) + `1x wp_tank_5280_mig-25` (Stn 9)** (chaff removed) | `HISTORICAL_VERIFIED` | Corrects vanilla inboard asymmetry to the documented organic long-range patrol/overloaded MTOW variant: symmetric `2x R-40RD` inboard + `4x R-60/R-60M` on outboard twin `APU-60-2` rails + `5,280 L` ventral PTB ([Testpilot.ru MiG-25PD](https://testpilot.ru/rossiya/mikoyan/mig25pd/2/); [Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)). |

- **Vanilla Mission Compatibility:** No vanilla missions reference `wp_mig-25pd`.

## Primary & Accredited Sources

1. Soviet Air Forces / Export Official Flight Manual, [AIRCRAFT MiG-25PD (MiG-25PDS) Flight and Combat Employment Training Manual (578 pp., pp. 5, 24)](https://www.secretprojects.co.uk/MiG-25PD%20Flight%20and%20Combat%20Employment%20Training%20Manual-OCR.pdf) (`C-25` / `Sapfir-25` / `TP-26Sh1`, `4x R-40D` and `2x R-40D + 4x R-60/R-60M` outboard suspensions, Mach 1.5 / 1,000 km/h IAS drop-tank speed limit, zero chaff/flare suite)
2. Yefim Gordon & Dmitriy Komissarov, [Mikoyan MiG-25 Foxbat: Guardian of the Soviet Borders (Red Star Vol. 34, Internet Archive)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt) (`5,280 L` ventral tank for long-range MTOW patrols, symmetric `2x R-40RD + 4x R-60M`, experimental-only `MiG-25PDSL` `KDS-155` trial)
3. Airwar.ru Aviation Encyclopedia, [MiG-25PD (Izdeliye 84D)](https://www.airwar.ru/enc/fighter/mig25pd.html) (1978 production, `TP-26Sh1` IRST, `APU-60-2` twin launchers, `MiG-25PDSL` `#7011`/`#94` experimental dispenser note)
4. Testpilot.ru Aviation Archive, [MiG-25PD Technical & Armament Specifications](https://testpilot.ru/rossiya/mikoyan/mig25pd/2/) (three organic suspension variants: `2x R-40RD + 2x R-40TD`, `4x R-40RD`, `2x R-40RD + 4x R-60M`)
5. Airwar.ru Weapons Encyclopedia, [R-40D (R-40RD / R-40TD) Air-to-Air Missile](https://www.airwar.ru/weapon/avv/k40d.html) (adoption 30 June 1979, performance and seeker upgrades)
6. Missilery.info Technical Database, [R-40 Air-to-Air Missile](https://en.missilery.info/missile/r40) (`MiG-25-40D` adoption decree 16 June 1980)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 5 loadouts (`Empty`, `Ferry`, `Default`, `AirToAirIntercept`, `AirToAirLongRange`) on 2026-12-30: verified `Source: Historical Aircraft Loadouts`, zero chaff countermeasures, clean empty pylons on `Empty`, flush ventral `5,280 L` drop tank (`100% Drop Fueltanks`) on `Ferry`, clean belly with flush `2x AA-6D` + `2x AA-6C` (zero drop tank) on `Default` and `AirToAirIntercept`, symmetric `2x AA-6C` inboard + `4x AA-8` outboard on twin rails + flush ventral drop tank on `AirToAirLongRange`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
