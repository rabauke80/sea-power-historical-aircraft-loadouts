# Research Dossier: `raf_vulcan` (Vulcan B.2)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `raf_vulcan` (`original/aircraft/raf_vulcan.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/raf_vulcan_squadrons.ini` (5 squadrons: `[Default]` & `Squadron1–3` `Nation=UK` `ServiceDate=1958`, plus `Squadron4` `Nation=NewZealand`)
- **Modeled Variant:** Avro Vulcan B.2 strategic medium bomber (Bristol Siddeley Olympus 201/301 engines, H2S Mk.9A bombing/navigation radar, passive ARI 18228 RWR / ECM tailcone suite, probe-and-drogue aerial refueling receiver, internal 21x 1,000-lb conventional bomb bay, and May 1982 Operation Black Buck underwing hardpoints for `AGM-45` Shrike and ECM pod). Equipped internally with standard RAF countermeasures chaff dispenser (`40x all_air_chaff_heavy`, `WeaponMagazineChaff` — wired to `[WeaponSystem3]` `Type=Chaff` in this mod after vanilla left the magazine orphaned; see `BUG-027`).
- **Mod Override File:** `mod/aircraft/raf_vulcan.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `LoadoutDate_SEAD` | None (ungated across 1958–1982) | `LoadoutDate_SEAD=1982` | `usn_agm-45`: `FOCDate=1965` | RAF Vulcan B.2s had zero underwing weapon pylons or anti-radiation missile capability throughout 1960–1981; emergency underwing pylon modification and `AGM-45A` Shrike integration was performed at RAF Waddington in May 1982 exclusively for Operation Black Buck 4/5/6 (first operational sortie 28 May 1982, first combat firing 31 May 1982). |
| `rn_mk13_1000lb` | Ungated (`StrikeHeavy`, `Default`, `SEAD`) | Ungated (`Default`, `StrikeHeavy`) | `rn_mk13_1000lb`: ungated | British 1,000-lb HE MC conventional bomb racks (three 7-bomb carriers = 21 bombs) were designed into Vulcan B.1/B.2 from service entry (1956–1960) and employed in combat on Black Buck 1 (1 May 1982), Black Buck 2 (4 May 1982), and Black Buck 7 (12 June 1982). |

## Hardpoint Mapping

Per the RAF Museum Avro Vulcan B.2 XM598 technical dossier and RAF Historical Society Journal 30 (*The Falklands Campaign*), the Vulcan B.2 had a maximum takeoff weight of `204,000 lb` (`92,533 kg`, raised to `210,000 lb` / `95,254 kg` with Olympus 301 / Falklands overload), internal fuel of `9,250 Imp gal` (`~33,600 kg` standard; increased by up to three `1,000 Imp gal` internal bomb-bay overload tanks when flying tanked missions without internal bombs), and a single centerline internal weapons bay carrying three 7-bomb carriers (`21x 1,000-lb HE MC` = `21,000 lb` / `9,525 kg` nominal; `21 x 460 kg = 9,660 kg` in Sea Power). In May 1982, two emergency underwing hardpoints (built from Vickers VC10/Buccaneer/Phantom hardware) were fitted beneath the wings for `AGM-45A` Shrike (`2x` on Black Buck 4 & 5; later twin-mounted to `4x` on Black Buck 6) and a single starboard `AN/ALQ-101(V)-10` jamming pod.

- **Vanilla INI Bug Fix (`BUG-027`):** Vanilla `[WeaponSystem1]` `MK83Positions` duplicated coordinate `-0.006,0,0` twice and omitted forward-lower-left `-0.006,0,0.041`, and declared `[WeaponMagazineChaff]` (`40x all_air_chaff_heavy`) without any `[WeaponSystem3]` `Type=Chaff` dispenser. Both defects are fixed in `mod/aircraft/raf_vulcan.ini`, and `SubModelsToHide=Pylon_Left,Pylon_Right` is restored on `Default` and `StrikeHeavy` so emergency 1982 Shrike pylons do not appear on clean bomb-bay loadouts.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/raf_vulcan.ini` |
|---|---|---|---|
| `WS1.Station1` | Internal Bomb Bay (3x 7-bomb carriers) | Centerline Internal (`0,-0.008,-0.021`) | `rn_mk13_1000lb\|MK83` (21x 1,000-lb HE MC; fixed symmetric 21-coordinate `MK83Positions`) |
| `WS2.Station1` | Port Emergency Underwing Pylon (May 1982) | Left Wing (`-0.0917,-0.0228,-0.023`) | `usn_agm-45` (1x AGM-45A Shrike) |
| `WS2.Station2` | Starboard Emergency Underwing Pylon (May 1982) | Right Wing (`0.0917,-0.0228,-0.023`) | `usn_agm-45` (1x AGM-45A Shrike) |
| `WS3` | Internal Chaff Dispenser (wired to `[WeaponMagazineChaff]`) | Aft Ventral (`0,-0.008,-0.055`) | `40x all_air_chaff_heavy` (`Type=Chaff`) |

## Loadout Audit

- **Vanilla Mission Contracts Preserved:** `Campaign Scenarios\South Atlantic 1982\Operation Blackbuck 1.ini` (`FlightDeck_ReadyUpTask` -> `StrikeHeavy`).
- **Implicit `Ferry` Note:** The Vulcan B.2 carried no external drop tanks (ferry/overload fuel was carried internally inside the bomb bay via three removable `1,000 Imp gal` tanks), so omitting external-tank `[WeaponSystem*Ferry]` is historically accurate.
- **Asset Gaps Logged (`docs/ASSET_GAPS.md`):** Starboard `AN/ALQ-101(V)-10` ECM pod (Black Buck 1/2/7 & 4/5) and twin-Shrike underwing pylon adapter (`4x AGM-45A` on Black Buck 6) do not exist in vanilla v0.9.3 and are documented as `OMITTED`.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=Pylon_Left,Pylon_Right`) | Unchanged (`Clean`; `SubModelsToHide=Pylon_Left,Pylon_Right`) | `HISTORICAL_VERIFIED` | Strictly clean airframe with emergency 1982 underwing pylons hidden and zero external fuel. |
| `Default` | - | 21x `rn_mk13_1000lb\|MK83` + 2x `usn_agm-45` | 21x `rn_mk13_1000lb\|MK83` (`WS2` clean; `SubModelsToHide=Pylon_Left,Pylon_Right`) | `HISTORICAL_VERIFIED` | Standard conventional Vulcan B.2 bombing configuration across 1960–1982 (RAF Museum XM598 dossier; RAFHS Journal 30). Vanilla's combined 21x 1,000-lb + 2x Shrike fit never flew operationally because Black Buck SEAD aircraft carried internal overload fuel tanks in the bomb bay rather than 21,000 lb of bombs. |
| `StrikeHeavy` | - | 21x `rn_mk13_1000lb\|MK83` (pylons unhidden) | 21x `rn_mk13_1000lb\|MK83` (`SubModelsToHide=Pylon_Left,Pylon_Right`) | `HISTORICAL_VERIFIED` | Exact conventional bomb load of Operation Black Buck 1 (XM607, 1 May 1982), Black Buck 2 (XM607, 4 May 1982), and Black Buck 7 (XM607, 12 June 1982): 21x 1,000-lb HE MC bombs (`9,660 kg`) with three 7-bomb carriers and no underwing weapon pylons (RAF Museum Part 3; RAFHS Journal 30). Preserves `Operation Blackbuck 1.ini`. |
| `SEAD` | 1982 | 21x `rn_mk13_1000lb\|MK83` + 2x `usn_agm-45` | 2x `usn_agm-45` (`WS1` bomb bay clear; underwing pylons visible) | `HISTORICAL_VERIFIED` | Exact weapon fit of Operation Black Buck 4 (XM597, 28 May 1982) and Black Buck 5 (XM597, 31 May 1982, attacking the Port Stanley AN/TPS-43 radar): 2x `AGM-45A` Shrike on underwing pylons with the bomb bay occupied by internal auxiliary overload fuel tanks instead of 1,000-lb bombs (RAF Museum Part 4; RAFHS Journal 30). Date-gated to `1982`. |

## Primary & Accredited Sources

1. Royal Air Force Museum, [Avro Vulcan B.2 XM598 Individual History & Technical Data](https://www.rafmuseum.org.uk/documents/collections/84-A-1172_Avro_Vulcan_B2_XM598.pdf) (Vulcan B.2 service history, 21x 1,000-lb bomb bay capacity, weights, and Falklands preparation)
2. Royal Air Force Historical Society, [Journal 30 — Seminar: The Falklands Campaign](https://www.rafmuseum.org.uk/documents/Research/RAF-Historical-Society-Journals/Journal-30-Seminar-The-Falklands-Campaign.pdf) (Black Buck 1–7 operational loads, 21x 1,000-lb carriers, internal bomb-bay auxiliary fuel tanks on Shrike missions, May 1982 Shrike pylon retrofit, and `AN/ALQ-101` ECM pod)
3. Royal Air Force Museum, [The Avro Vulcan, Part 3 — Operation Black Buck](https://www.rafmuseum.org.uk/blog/the-avro-vulcan-part-3/) (Black Buck 1 & 2 21x 1,000-lb bombing configuration and AAR profile)
4. Royal Air Force Museum, [The Avro Vulcan, Part 4 — The Final Black Buck Raids](https://www.rafmuseum.org.uk/blog/avro-vulcan-part-4-the-final-black-buck-raids/) (Black Buck 4 & 5 2x `AGM-45` Shrike missions, Black Buck 6 4x Shrike twin-adapter modification, and Black Buck 7 21x 1,000-lb raid)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 4 loadouts (`Empty`, `Default`, `StrikeHeavy`, `SEAD`) plus `LoadoutDate_SEAD=1982` dropdown tag on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, `40` chaff across all loadouts, `21 Mk.13 1000lb` with `Pylon_Left,Pylon_Right` cleanly hidden on `Default` and `StrikeHeavy`, `2 AGM-45B` on flush underwing pylons with empty bomb bay on `SEAD(1982)`, clean `Empty` airframe, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
