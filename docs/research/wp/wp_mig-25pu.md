# Research Dossier: `wp_mig-25pu` (Mikoyan-Gurevich MiG-25PU Foxbat-C)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_mig-25pu` (`original/aircraft/wp_mig-25pu.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1970` (`original/aircraft/wp_mig-25pu_squadrons.ini`; 1 Soviet conversion-trainer squadron plus `[Default]`; serial production 1970–1985, state trials completed July 1971)
- **Modeled Variant:** Mikoyan-Gurevich MiG-25PU (`Izdeliye 22`, NATO Foxbat-C) unarmed two-seat operational conversion trainer (stepped dual cockpit replacing nose radar, `Eyes` + `SPO-3` RWR only, electronic radar/attack simulator in instructor cockpit, no internal cannon, no chaff/flare dispensers, no ventral drop-tank plumbing, 4 wing pylons restricted to inert `BL-46` training mock-ups)
- **Mod Override File:** `mod/aircraft/wp_mig-25pu.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| Live AAM Store (`wp_aa-6b` removed) | Ungated `AirToAir` (`2x wp_aa-6b`) | Removed (`AvailableLoadouts=Empty`) | `wp_aa-6b` (`R-40T`): `- / 1971` | `MiG-25PU` lacked nose radar and combat firing capability, carrying only inert `BL-46` (`R-40UT`) captive training mock-ups; live `wp_aa-6b` was removed and `BL-46` logged in `docs/ASSET_GAPS.md` ([Forecast International MiG-25/31](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=1024); [Testpilot.ru MiG-25PU](https://testpilot.ru/rossiya/mikoyan/mig25pu/)). |

## Hardpoint Mapping

Per [Forecast International Mikoyan MiG-25/31 (ARC_ID 1024)](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=1024), [Airwar.ru MiG-25PU](https://www.airwar.ru/enc/other/mig25pu.html), [Testpilot.ru MiG-25PU](https://testpilot.ru/rossiya/mikoyan/mig25pu/), and [Variant Briefing: MiG-25 Foxbat and MiG-31 Foxhound (Fall 1998)](https://archive.org/stream/variant-briefing-mig-25-foxbat-and-mig-31-foxhound-fall-1998/Variant_briefing_MIG-25_Foxbat_and_MIG-31_Foxhound_-_Fall_1998_djvu.txt), the `MiG-25PU` (`EmptyMass=18800.0`, `MaxFuel=14470.0`) replaced the `MiG-25P` radar bay with a stepped forward instructor cockpit and carried an electronic intercept simulator instead of combat avionics. Neither `MiG-25PU` nor `MiG-25RU` had combat capability, chaff/flare dispensers, or `MiG-25PD`-style ventral drop-tank plumbing (`Ferry` intentionally absent); its four wing pylons suspended only inert `BL-46` (`4x BL-46`) captive-training rounds for aerodynamic and seeker-cueing instruction.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_mig-25pu.ini` |
|---|---|---|---|
| `Station1` | Left Wing Inboard Training Pylon (`BL-46` only) | Left Wing Station Inner | Unarmed (inert `BL-46` absent in vanilla v0.9.3) |
| `Station2` | Left Wing Outboard Training Pylon (`BL-46` only) | Left Wing Station Outer | Unarmed (inert `BL-46` absent in vanilla v0.9.3) |
| `Station3` | Right Wing Inboard Training Pylon (`BL-46` only) | Right Wing Station Inner | Unarmed (inert `BL-46` absent in vanilla v0.9.3) |
| `Station4` | Right Wing Outboard Training Pylon (`BL-46` only) | Right Wing Station Outer | Unarmed (inert `BL-46` absent in vanilla v0.9.3) |

- **Non-Loadout Weapon System Correction:** Removed ahistorical vanilla `[WeaponSystem2]` (`Type=Chaff`, `WP_AIR_CHAFF_DISP`, `15x all_air_chaff_heavy`) and `[WeaponMagazineChaff]`, setting `NumberOfWeaponSystems=1`; the unarmed conversion trainer carried no chaff/flare dispensers ([Airwar.ru MiG-25PU](https://www.airwar.ru/enc/other/mig25pu.html)).

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (with ahistorical `15x` chaff) | Clean (chaff removed) | `HISTORICAL_VERIFIED` | Unarmed two-seat conversion trainer with zero live ordnance, zero internal gun, and no chaff dispensers ([Forecast International MiG-25/31](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=1024); [Airwar.ru MiG-25PU](https://www.airwar.ru/enc/other/mig25pu.html)). |
| `Default` | - | Clean (with ahistorical `15x` chaff) | Clean (chaff removed) | `HISTORICAL_VERIFIED` | Matches unarmed operational training configuration without radar or live missiles ([Forecast International MiG-25/31](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=1024)). |
| `AirToAir` | - | `2x wp_aa-6b` (Stn 1, 3; live `R-40T`) | Removed | `REMOVED` | `MiG-25PU` had no combat capability and carried only inert `BL-46` (`R-40UT`) dummy/captive-training rounds, not live combat `R-40T` missiles; inert `BL-46` is logged in `docs/ASSET_GAPS.md` ([Testpilot.ru MiG-25PU](https://testpilot.ru/rossiya/mikoyan/mig25pu/); [Variant Briefing Fall 1998](https://archive.org/stream/variant-briefing-mig-25-foxbat-and-mig-31-foxhound-fall-1998/Variant_briefing_MIG-25_Foxbat_and_MIG-31_Foxhound_-_Fall_1998_djvu.txt)). |

- **Implicit `Ferry` Disposition:** Intentionally absent; built on the baseline `MiG-25P` airframe without ventral drop-tank plumbing.
- **Vanilla Mission Compatibility:** No vanilla missions reference `wp_mig-25pu`.

## Primary & Accredited Sources

1. Forecast International, [Mikoyan MiG-25 / MiG-31 Report (ARC_ID 1024, March 2002)](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=1024) (confirms neither `MiG-25PU` nor `MiG-25RU` had nose-mounted radar or combat capability)
2. Testpilot.ru Aviation Archive, [MiG-25PU (Izdeliye 22) Specifications & Armament Table](https://testpilot.ru/rossiya/mikoyan/mig25pu/) (serial production 1970–1985, state trials completed July 1971, armament limited to `4x BL-46` inert training rounds)
3. Airwar.ru Aviation Encyclopedia, [MiG-25PU Conversion Trainer](https://www.airwar.ru/enc/other/mig25pu.html) (radar simulator, absence of nose radar and countermeasures, training missile carriage only)
4. World Air Power Journal, [Variant Briefing: MiG-25 Foxbat and MiG-31 Foxhound (Fall 1998, Internet Archive)](https://archive.org/stream/variant-briefing-mig-25-foxbat-and-mig-31-foxhound-fall-1998/Variant_briefing_MIG-25_Foxbat_and_MIG-31_Foxhound_-_Fall_1998_djvu.txt) (confirms `MiG-25PU` carried dummy missiles only)
5. Yefim Gordon & Dmitriy Komissarov, [Mikoyan MiG-25 Foxbat: Guardian of the Soviet Borders (Red Star Vol. 34, Internet Archive)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt) (`MiG-25PU` exclusion of `R-40R`/`R-40RD` and baseline `MiG-25P` fuel architecture)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across unarmed trainer configurations (`Empty`, `Default`) on 2026-12-30: verified `Source: Historical Aircraft Loadouts`, Armament `None`, zero chaff countermeasures, removal of live `AirToAir` loadout, clean empty wing pylons, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
