# Research Dossier: `usn_s-2e` (S-2E)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usn_s-2e` (`original/aircraft/usn_s-2e.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1962|1990` (`original/aircraft/usn_s-2e_squadrons.ini`, Default US `1962|1978` and 2 Argentine Navy squadrons `1978|1990`)
- **Modeled Variant:** Grumman S-2E (pre-1962 S2F-3S) carrier-borne twin-piston anti-submarine warfare aircraft (two Wright R-1820-82WA radials, `AN/APS-88A` retractable surface-search radar, `AN/ASQ-10` retractable MAD boom, `AN/ARR-52` receiver with `AN/AQA-4` Jezebel/Julie acoustics — no DIFAR, which was introduced only on `S-2G` per `DoD 4120.15-L` — `AN/ALD-2B` ESM, 32 nacelle sonobuoy chutes, internal bomb bay, 6 underwing pylons, no internal gun or chaff/flare dispensers).
- **Mod Override File:** `mod/aircraft/usn_s-2e.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | `0,usn_mk44_air` | **`0,usn_mk44_air\|1970,usn_mk46_air`** | `usn_mk44_air`: - / 1959; `usn_mk46_air`: 1967 / 1970 | `NAVAIR 00-110AAS2-3` p. 8 (`NAVWEPS 01-85SAD-1` IC 26) explicitly authorizes `2x Mk 46 Mod-0/Mod-1` in the bomb bay (and `4x` underwing); aligned to `usn_mk46_air` `FOCDate=1970`. |
| `DateBased_Torpedo_Argentina` | `0,usn_mk44_air\|1978,it_a-244s_air` | **`0,usn_mk44_air\|1984,it_a-244s_air`** | `usn_mk44_air`: - / 1959; `it_a-244s_air`: - / 1984 | Reconciles with `it_a-244s_air` `FOCDate=1984` (`SIPRI Trade Register App. 13C`) and fixes the 1982 Falklands War anachronism — official Argentine Navy combat records confirm ARA S-2E Trackers dropped `Mk 44` torpedoes on 5 May 1982 (`argentina.gob.ar`). |
| `DateBased_Buoy1` | `0,usn_ssq-41` | **Unchanged** | `usn_ssq-41`: - / 1965 | Matches S-2E `AN/AQA-4` Jezebel passive LOFAR acoustics (no DIFAR `AN/SSQ-53`, which was exclusive to `S-2G` per `DoD 4120.15-L`). |
| `DateBased_Buoy2` | `0,usn_ssq-47` | **Unchanged** | `usn_ssq-47`: - / 1968 | Matches S-2E active range-only sonobuoy capability across USN (`1962–1978`) and ARA (`1978–1990`) service. |

## Hardpoint Mapping

Per `NAVAIR 00-110AAS2-3` (`S-2D/E` Standard Aircraft Characteristics, store matrix from `NAVWEPS 01-85SAD-1` Interim Change No. 26), empty weight is `18,820 lb` (`8,537 kg`), MTOW (field and catapult) is `29,150 lb` (`13,222 kg`), Max Arrested Landing Weight is `24,150 lb`, and internal fuel is `728 US gal` (`4,368 lb` / `1,981 kg`) in two wing tanks with **no external drop tanks or USN ferry tank** (vanilla `EmptyMass=18234.0` kg and `MaxFuel=5700.0` kg are copy-pasted from `usn_p-2h.ini`; logged as `BUG-034`). The internal bomb bay holds `2x Mk 44/46` torpedoes (`NAVAIR 00-110AAS2-3` p. 8) or `4x` conventional depth charges (`Nepean Naval Museum`; `CWHM`). On the 6 underwing pylons, `NAVWEPS 01-85SAD-1` IC 26 restricts `Mk 54` depth bombs and `Mk 44/46` torpedoes to **4 stations (`Inner + Outer`: Sea Power `Stn 1, 2, 5, 6`)** leaving Mid `Stn 3, 4` blank for clearance, restricts `LAU-10/A` Zuni pods to **Outboard `Stn 5, 6`**, and `Nepean Naval Museum` confirms underwing carriage of `250-lb` bombs (`Mk 81`). Rear engine nacelles house **32 sonobuoys** (`16` per nacelle); consolidating the 22 + 4 disjoint passive nacelle coordinates into `SonobuoysPositions` (`26` positions) eliminates vanilla's `DUP_DATEBASED` anomaly while preserving all 32 physical chutes. Missing historical stores (`5-in HVAR`, `LAU-32A/A`, `Mk 43`, `BASA` depth charges, nuclear depth bombs) are logged in `docs/ASSET_GAPS.md`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usn_s-2e.ini` |
|---|---|---|---|
| `WS1.Station1` | Bomb Bay Port Rack | Internal Fuselage Bomb Bay | `DateBased_Torpedo`, `DateBased_Torpedo_Argentina`, `usn_mk54_dc\|MK54` (2x) |
| `WS1.Station2` | Bomb Bay Starboard Rack | Internal Fuselage Bomb Bay | `DateBased_Torpedo`, `DateBased_Torpedo_Argentina`, `usn_mk54_dc\|MK54` (2x) |
| `WS2.Station1` | Wing Station 3 (Port Inboard) | Left Wing Inner | `usn_mk54_dc`, `usn_mk-81` |
| `WS2.Station2` | Wing Station 4 (Starboard Inboard) | Right Wing Inner | `usn_mk54_dc`, `usn_mk-81` |
| `WS2.Station3` | Wing Station 2 (Port Mid) | Left Wing Mid | `usn_mk-81` |
| `WS2.Station4` | Wing Station 5 (Starboard Mid) | Right Wing Mid | `usn_mk-81` |
| `WS2.Station5` | Wing Station 1 (Port Outboard) | Left Wing Outer | `usn_mk54_dc`, `usn_lau-10a` |
| `WS2.Station6` | Wing Station 6 (Starboard Outboard) | Right Wing Outer | `usn_mk54_dc`, `usn_lau-10a` |
| `WS2.Station7` | Rear Nacelle Passive Chutes (Full) | Port & Starboard Engine Nacelles (26 positions) | `DateBased_Buoy1\|Sonobuoys` |
| `WS2.Station8` | Rear Nacelle Passive Chutes (Light) | Port & Starboard Engine Nacelles (4 positions) | `DateBased_Buoy1\|SonobuoysLight` |
| `WS2.Station9` | Rear Nacelle Active Chutes | Port & Starboard Engine Nacelles (6 positions) | `DateBased_Buoy2\|SonobuoysActive` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean, hides `Left_Pylon,Right_Pylon` | **Unchanged** | `HISTORICAL_VERIFIED` | Clean airframe with wing pylons hidden and zero external fuel, matching `loadout_names.ini`. |
| `Ferry` | - | Missing | **Clean, hides `Left_Pylon,Right_Pylon`** | `HISTORICAL_VERIFIED` | `NAVAIR 00-110AAS2-3` Condition 9 (`Ferry`) is a clean aircraft using `728 gal` internal fuel (`1,130 nmi` range) with no external drop tanks; hides bare wing pylons in Unit Reference. |
| `Default` | - | `2x DateBased_Torpedo` + `6x usn_mk54_dc` (`salvo 3`) + `22+4` passive & `6` active buoys (`DUP_DATEBASED`) | **`2x DateBased_Torpedo` (bay) + `4x usn_mk54_dc` (`Stn 1, 2, 5, 6`, `salvo 2`) + `26x Buoy1` + `6x Buoy2`** | `HISTORICAL_VERIFIED` | Matches `NAVAIR 00-110AAS2-3` IC 26 (`2x Mk 44/46` bay, `4x Mk 54` on inner/outer wing pylons only, `32` nacelle buoys) and resolves `DUP_DATEBASED`. |
| `ASW` | - | `2x DateBased_Torpedo` + `6x usn_mk54_dc` (`salvo 3`) + `22+4` passive & `6` active buoys (`DUP_DATEBASED`) | **`2x DateBased_Torpedo` (bay) + `4x usn_mk54_dc` (`Stn 1, 2, 5, 6`, `salvo 2`) + `26x Buoy1` + `6x Buoy2`** | `HISTORICAL_VERIFIED` | Vanilla mission contracts (`Carriers At War - Argentina (1982).ini`, `Carriers At War - Britain (1982).ini`) preserved. Enforces SAC 4-station wing clearance for `Mk 54`, symmetric pair release, post-1970 `Mk 46`, and 32 non-duplicated buoys. |
| `Default_Argentina` | - | `2x DateBased_Torpedo_Argentina` (`1978` `A.244/S`) + `6x rn_dc_mk11` + `22+4` passive & `6` active buoys | **`2x DateBased_Torpedo_Argentina` (`1984` `A.244/S`) + `4x usn_mk54_dc` (`Stn 1, 2, 5, 6`, `salvo 2`) + `26x Buoy1` + `6x Buoy2`** | `HISTORICAL_VERIFIED` | Replaces ahistorical British `rn_dc_mk11` with US `usn_mk54_dc` (`Yahoo News / Business Insider Falklands 1982`), aligns `A.244/S` to `1984` FOC so 1982 ARA Trackers carry `Mk 44` (`argentina.gob.ar`), and enforces SAC 4-station wing clearance. |
| `ASW_Argentina` | - | `2x DateBased_Torpedo_Argentina` (`1978` `A.244/S`) + `6x rn_dc_mk11` + `22+4` passive & `6` active buoys | **`2x DateBased_Torpedo_Argentina` (`1984` `A.244/S`) + `4x usn_mk54_dc` (`Stn 1, 2, 5, 6`, `salvo 2`) + `26x Buoy1` + `6x Buoy2`** | `HISTORICAL_VERIFIED` | Vanilla mission contract (`Carriers At War - Argentina (1982).ini`) preserved. Corrects 1982 ARA Falklands torpedo (`Mk 44` until `1984` `A.244/S`) and depth bomb (`usn_mk54_dc`). |
| `ASWBomb` | - | `4x usn_mk54_dc\|MK54` (bay) + `6x usn_mk54_dc` (wing, `salvo 3`) + `32` buoys (`DUP_DATEBASED`) | **`4x usn_mk54_dc\|MK54` (bay, `salvo 2`) + `4x usn_mk54_dc` (`Stn 1, 2, 5, 6`, `salvo 2`) + `26x Buoy1` + `6x Buoy2`** | `HISTORICAL_VERIFIED` | Combines `4x Mk 54` bay capacity (`Nepean Naval Museum`; `CWHM`) with SAC IC 26 4-station wing carriage (`8x Mk 54 = 2,800 lb`) and 32 buoys. |
| `ASWBomb_Argentina` | - | `4x rn_dc_mk11\|MK54` (bay) + `6x rn_dc_mk11` (wing) + `32` buoys | `REMOVED` | `HISTORICAL_VERIFIED` | Redundant once ahistorical British `rn_dc_mk11` is replaced with US `usn_mk54_dc`; Argentine squadrons inherit base `ASWBomb` cleanly. |
| `ASWHunter` | - | `22+4` passive + `6` active buoys (`DUP_DATEBASED`), pylons unhidden | **`26x Buoy1` + `6x Buoy2`, hides `Left_Pylon,Right_Pylon`** | `HISTORICAL_VERIFIED` | Vanilla mission contract (`Breaking Contact 1982.ini`) preserved. Resolves `DUP_DATEBASED` and restores wing-clean pylon hide parity matching vanilla `Empty` and `ASWLongRange`. |
| `ASWHunterLight` | - | `4x Buoy1\|SonobuoysLight`, pylons unhidden | **`4x Buoy1\|SonobuoysLight`, hides `Left_Pylon,Right_Pylon`** | `HISTORICAL_VERIFIED` | Preserves lightweight acoustic scout profile and restores wing-clean pylon hide parity matching vanilla `Empty` and `ASWLongRange`. |
| `ASWLongRange` | - | `4x usn_mk54_dc\|MK54` (bay) + `4x Buoy1`, hides `Left_Pylon,Right_Pylon` | **`2x DateBased_Torpedo` (bay) + `26x Buoy1` + `6x Buoy2`, hides `Left_Pylon,Right_Pylon`** | `HISTORICAL_VERIFIED` | Matches `NAVAIR 00-110AAS2-3` Condition 3 (Antisubmarine Search max-endurance clean-wing patrol: `2x` internal bay torpedoes + `32` internal nacelle buoys, zero external wing drag). |
| `ASWLongRange_Argentina` | - | `4x rn_dc_mk11\|MK54` (bay) + inherited `4x Buoy1` | **`2x DateBased_Torpedo_Argentina` (bay) + inherited `26x Buoy1` + `6x Buoy2`, hides `Left_Pylon,Right_Pylon`** | `HISTORICAL_VERIFIED` | Eliminates British `rn_dc_mk11` and aligns ARA long-range ASW search patrols to SAC Condition 3 with era-gated `Mk 44` / `1984` `A.244/S`. |
| `CAS` | - | `4x usn_mk-81\|MK54` (bay) + `6x usn_lau-10a` (wing, `salvo usn_zuni,4`) | **Clean bay + `4x usn_mk-81` (`Stn 1–4`) + `2x usn_lau-10a` (`Stn 5–6`, `salvo usn_zuni,4`)** | `HISTORICAL_VERIFIED` | Aligns every store to verified stations: `NAVAIR 00-110AAS2-3` IC 26 does not authorize `Mk 81` in the bomb bay and clears `LAU-10/A` on outboard `Stn 5–6`, while `Nepean Naval Museum` confirms `250-lb` bombs on underwing pylons (`~1,840 lb` total). |

## Primary & Accredited Sources

1. U.S. Navy / NAVAIR, [NAVAIR 00-110AAS2-3 Standard Aircraft Characteristics: S-2D / S-2E Tracker (`NAVWEPS 01-85SAD-1` IC 26)](https://www.aahs-online.org/images/Navy_SAC/S-2D_E.pdf) (weights, `728 gal` internal fuel, no drop tanks, 32 nacelle sonobuoys, exact bay/wing station matrix for Mk 44/46, Mk 54, and LAU-10/A, Condition 3 ASW Search and Condition 9 Ferry)
2. Nepean Naval Museum, [Fleet Air Arm: Grumman S-2E/G Tracker](https://www.nepeannavalmuseum.org/post/fleet-air-arm-grumman-s2e-g-tracker) & Canadian Warplane Heritage Museum, [Grumman Tracker Specifications](https://caspir.warplane.com/aircraft/serial-search/aircraft-no/200000450) (confirm `2x` torpedoes or `4x` `350 lb` `Mk 54` depth charges in bomb bay, `6x` underwing racks for rockets, torpedoes, or `250 lb` bombs, and 32 sonobuoys)
3. U.S. Department of Defense, [DoD 4120.15-L Model Designation of Military Aerospace Vehicles](https://www.esd.whs.mil/Portals/54/Documents/DD/issuances/dodm/412015l.pdf) (confirms `S-2G` introduced `AN/AQA-7` DIFAR upgrade over `S-2E`)
4. Armada Argentina (Official Government Portal), [Acciones Bélicas de la Aviación Naval (Malvinas 1982)](https://www.argentina.gob.ar/armada/acciones-belicas-de-la-aviacion-naval) (confirms ARA S-2E Trackers from *ARA Veinticinco de Mayo* launched `Mk 44` torpedoes in May 1982)
5. Stockholm International Peace Research Institute (SIPRI), [SIPRI Yearbook Appendix 13C Arms Transfers](https://www.sipri.org/sites/default/files/476-534%20App.13C.pdf) (confirms Argentine `A.244/S` fielding timeline matching vanilla `FOCDate=1984`)
6. Business Insider / Yahoo News, [High-Seas Chase in the South Atlantic (Falklands 1982)](https://news.yahoo.com/high-seas-chase-south-atlantic-223100517.html) (confirms Argentine S-2E Trackers embarked on *ARA Veinticinco de Mayo* attacked submarine contacts with `Mk 44` torpedoes and US `Mk 54` depth charges)
7. Naval Weapons Center, [NWC TP 6979 Vol. 1: History of the Mk 80 Series Low-Drag Bombs](https://www.bulletpicker.com/pdf/NWC-TP-6979-Vol1.pdf), [NAVWEPS OP 2216 Vol. 1 (1966)](https://bulletpicker.com/pdf/OP-2216-1966.pdf), & [DTIC AD0160389 (NPG Report 1600, 1958)](https://archive.org/details/DTIC_AD0160389) (`usn_mk-81` 250-lb LDGP development, characteristics, and USN release testing)

## In-Game Verification

- **Automated Validation:** Pending `scripts/run_pipeline.ps1 -Stage verify -AircraftId usn_s-2e`.
- **Visual & Session Log Check:** Pending in-game Unit Reference inspection across all loadouts (`Empty`, `Ferry`, `Default`, `ASW`, `ASWBomb`, `ASWHunter`, `ASWHunterLight`, `ASWLongRange`, `CAS`) and `DateBased_*` tooltips, live Mission Editor spawns for `_Argentina` overrides (`BUG-001`), plus `Player.log` check (2026-12-31).
