# Research Dossier: `wp_mig-25p` (Mikoyan-Gurevich MiG-25P Foxbat-A)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_mig-25p` (`original/aircraft/wp_mig-25p.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1970` (`original/aircraft/wp_mig-25p_squadrons.ini`; 5 named squadrons plus `[Default]`: Soviet `50-й КИАП`, `82-й ИАП`, Iraq `96 FS`, Libya `1st FS`, `1025th FS`)
- **Modeled Variant:** Mikoyan-Gurevich MiG-25P (`Izdeliye 84`, NATO Foxbat-A) high-altitude Mach 2.83 supersonic interceptor (`RP-25 Smerch-A` / `Smerch-A3` radar, `SPO-3` RWR, no internal cannon, no chaff/flare dispensers, no ventral drop-tank plumbing, 4 wing `APU-84-46` missile pylons)
- **Mod Override File:** `mod/aircraft/wp_mig-25p.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| Fixed BVR AAM Stores (`wp_aa-6a`, `wp_aa-6b`) | Ungated (`1970+`) | Unchanged (`1970+`) | `wp_aa-6a` (`R-40R`): `- / 1971`; `wp_aa-6b` (`R-40T`): `- / 1971` | `K-40` / `R-40` state trials concluded in February 1970 and PVO troop deliveries of the `MiG-25-40` intercept complex began in 1970 ahead of formal adoption on 12 February 1971 (`MiG-25-40` decree 13 April 1972); `MiG-25P` carried no earlier missile ([Airwar.ru R-40](https://www.airwar.ru/weapon/avv/k40.html); [Missilery.info R-40](https://en.missilery.info/missile/r40)). |

## Hardpoint Mapping

Per [Airwar.ru MiG-25P](https://www.airwar.ru/enc/fighter/mig25.html), [Gordon & Komissarov, Mikoyan MiG-25 Foxbat (Red Star Vol. 34)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt), and the declassified [U.S. DoD Exploitation Report on Viktor Belenko's MiG-25P (30 Sep 1976)](https://www.fordlibrarymuseum.gov/sites/default/files/pdf_documents/library/document/0324/1553704.pdf), the `MiG-25P` had empty weight `~18,800–20,000 kg` (Sea Power `EmptyMass=18800.0`), internal fuel `14,570 kg` (`MaxFuel=14470.0`), normal takeoff weight `34,920–36,720 kg`, no internal gun, no chaff/flare dispensers, and no ventral drop-tank plumbing (`Ferry` intentionally absent). Its four underwing `APU-84-46` pylons carried four `R-40` missiles (`2x R-40T` inboard + `2x R-40R` outboard); infrared `R-40T` seekers were restricted to the inboard stations (`Station1`, `Station3`) to protect seeker cooling and aerodynamic margins ([Gordon Soviet/Russian Aircraft Weapons](https://ia601401.us.archive.org/29/items/sovi--349928etty/Soviet-Russian%20Aircraft%20Weapons_text.pdf)).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_mig-25p.ini` |
|---|---|---|---|
| `Station1` | Left Wing Inboard `APU-84-46` | Left Wing Station Inner | `wp_aa-6b` (`R-40T`, `471 kg`) |
| `Station2` | Left Wing Outboard `APU-84-46` | Left Wing Station Outer | `wp_aa-6a` (`R-40R`, `469 kg`) |
| `Station3` | Right Wing Inboard `APU-84-46` | Right Wing Station Inner | `wp_aa-6b` (`R-40T`, `471 kg`) |
| `Station4` | Right Wing Outboard `APU-84-46` | Right Wing Station Outer | `wp_aa-6a` (`R-40R`, `469 kg`) |

- **Non-Loadout Weapon System Correction:** Removed ahistorical vanilla `[WeaponSystem2]` (`Type=Chaff`, `WP_AIR_CHAFF_DISP`, `15x all_air_chaff_heavy`) and `[WeaponMagazineChaff]`, setting `NumberOfWeaponSystems=1`; production `MiG-25P` interceptors had no chaff or flare dispensers ([Airwar.ru MiG-25P](https://www.airwar.ru/enc/fighter/mig25.html); [Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)).
- **Loadout Mass Verification:** Full combat missile load `2x 471 kg + 2x 469 kg = 1,880 kg` (`18,800 + 14,470 + 1,880 = 35,150 kg`, within historical `36,720 kg` takeoff weight).

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (with ahistorical `15x` chaff) | Clean (chaff removed) | `HISTORICAL_VERIFIED` | Clean interceptor airframe with zero external stores, zero internal gun, and no chaff dispensers ([Airwar.ru MiG-25P](https://www.airwar.ru/enc/fighter/mig25.html)). |
| `Default` | - | `2x wp_aa-6b` (Stn 1, 3) + `2x wp_aa-6a` (Stn 2, 4) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Standard organic `MiG-25-40` intercept fit (`2x R-40T` inboard + `2x R-40R` outboard, `1,880 kg` total) ([Airwar.ru MiG-25P](https://www.airwar.ru/enc/fighter/mig25.html); [Gordon Soviet/Russian Aircraft Weapons](https://ia601401.us.archive.org/29/items/sovi--349928etty/Soviet-Russian%20Aircraft%20Weapons_text.pdf)). |
| `AirToAirIntercept` | - | `2x wp_aa-6b` (Stn 1, 3) + `2x wp_aa-6a` (Stn 2, 4) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Standard `MiG-25P` supersonic point-intercept fit (`2x R-40T` inner + `2x R-40R` outer); preserves vanilla mission contract `NATO\Action in the Gulf of Sidra 1986.ini` ([Airwar.ru MiG-25P](https://www.airwar.ru/enc/fighter/mig25.html); [Missilery.info R-40](https://en.missilery.info/missile/r40)). |

- **Implicit `Ferry` Disposition:** Intentionally absent; baseline `MiG-25P` lacked ventral `5,280 L` drop-tank plumbing and attachment hardware ([Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)).
- **Vanilla Mission Compatibility:** `original/missions/NATO/Action in the Gulf of Sidra 1986.ini` (`AirToAirIntercept`, `Default`) remains fully satisfied.

## Primary & Accredited Sources

1. U.S. Department of Defense (Gerald R. Ford Presidential Library), [Declassified Exploitation Report on Viktor Belenko's MiG-25P (30 September 1976)](https://www.fordlibrarymuseum.gov/sites/default/files/pdf_documents/library/document/0324/1553704.pdf) (airframe construction, interceptor configuration, absence of internal cannon)
2. Yefim Gordon & Dmitriy Komissarov, [Mikoyan MiG-25 Foxbat: Guardian of the Soviet Borders (Red Star Vol. 34, Internet Archive)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt) (MiG-25P `4x R-40` armament, absence of ventral drop tank and countermeasures)
3. Yefim Gordon, [Soviet/Russian Aircraft Weapons Since World War Two (Internet Archive)](https://ia601401.us.archive.org/29/items/sovi--349928etty/Soviet-Russian%20Aircraft%20Weapons_text.pdf) (`R-40T` inboard-pylon restriction and `APU-84-46` launcher details)
4. Airwar.ru Aviation Encyclopedia, [MiG-25P (Izdeliye 84)](https://www.airwar.ru/enc/fighter/mig25.html) (weights, `Smerch-A` radar, `2x R-40T + 2x R-40R` standard armament)
5. Airwar.ru Weapons Encyclopedia, [R-40 (K-40) Air-to-Air Missile](https://www.airwar.ru/weapon/avv/k40.html) (trials Aug 1968–Feb 1970, formal adoption 12 February 1971)
6. Missilery.info Technical Database, [R-40 Air-to-Air Missile](https://en.missilery.info/missile/r40) (`MiG-25-40` decree 13 April 1972, `R-40R`/`R-40T` masses and seeker roles)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 3 loadouts (`Empty`, `Default`, `AirToAirIntercept`) on 2026-12-30: verified `Source: Historical Aircraft Loadouts`, zero chaff countermeasures, clean empty pylons on `Empty`, flush `2x AA-6B` inboard + `2x AA-6A` outboard on `Default` and `AirToAirIntercept`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
