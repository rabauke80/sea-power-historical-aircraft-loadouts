# Research Dossier: `usn_p-2h` (P-2H)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usn_p-2h` (`original/aircraft/usn_p-2h.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1954|1982` (`original/aircraft/usn_p-2h_squadrons.ini`, 14 squadrons across US, Japan, France, Canada, Portugal, Australia, Netherlands, and Argentina)
- **Modeled Variant:** Lockheed P-2H / SP-2H (pre-1962 P2V-7 / P2V-7S) land-based maritime patrol and anti-submarine warfare aircraft (two Wright R-3350-32W piston radials plus two underwing Westinghouse J34-WE-36 turbojet pods, `AN/APS-20E` search radar, `AN/ASQ-8`/`AN/ASQ-10` MAD tail stinger, `AN/ARR-52` sonobuoy receiver with `AN/AQA-3`/`4`/`5` Jezebel/Julie acoustics — no DIFAR `AN/SSQ-53` capability — `AN/ALR-3`/`AN/APA-74` ESM, unarmed airframe with no gun turrets or chaff/flare dispensers).
- **Mod Override File:** `mod/aircraft/usn_p-2h.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | None (hardcoded `usn_mk44_air` across `1954–1982`) | **`0,usn_mk44_air\|1970,usn_mk46_air`** | `usn_mk44_air`: - / 1959; `usn_mk46_air`: 1967 / 1970 | Aligns US, RAAF, RCAF, RNLAF, and Portuguese SP-2H squadrons with `usn_mk46_air` `FOCDate=1970` (matching `usn_p-3c`), reflecting operational SP-2H transition from Mk 44 to Mk 46 torpedoes (`Canadian Warplane Heritage Museum`). Nation overrides preserve `usn_mk44_air` for Argentina (SP-2H retired 15 May 1982), Japan (Mk 46 license production approved only in July 1982), and France (operated Mk 44 / French L4). |
| Sonobuoys (`usn_ssq-41`, `usn_ssq-47`) | Hardcoded `usn_ssq-41` (30) + `usn_ssq-47` (10) | **Unchanged** | `usn_ssq-41`: - / 1965; `usn_ssq-47`: - / 1968 | SP-2H operated `AN/AQA-3/4/5` Jezebel/Julie passive/active acoustics and never received `AN/AQA-7` DIFAR (`NNAM SP-2H`; `VP-64 1970 Comparison`). |

## Hardpoint Mapping

Per `NAVAIR 00-110AP2-3` (`P-2H` / `P2V-7` Standard Aircraft Characteristics, 30 April 1963), empty weight is `49,256 lb` (`22,342 kg`), MTOW is `80,000 lb` (`36,287 kg`), Design Landing Weight is `59,000 lb`, standard internal + wingtip fuel is `3,380 US gal` (`20,280 lb` / `9,199 kg`: `2,980 gal` wing + `400 gal` tip tanks), and the Ferry Mission adds `2x 350 gal` (`700 gal` / `4,200 lb` = `1,905 kg`) droppable bomb-bay ferry tanks (`4,080 gal` total, `3,221 nmi` range). The internal center-fuselage bomb bay (`HideWeaponsInsideSystem=True`) is rated to `8,000 lb` (`3,629 kg`: `4x 2,000-lb`, `8x 1,000-lb`, `16x 500-lb`, up to `12x Mk 54` depth bombs, or `4x` lightweight ASW stores). Note that vanilla `[WeaponSystem1]` declares `NumberOfStations=4` while defining only `Station1` and `Station2` (`BUG-036`). Missing historical stores (`5-in HVAR` rockets, `Mk 43` torpedo, aerial naval mines, French `L4`, Japanese `Type 73`, nuclear depth bombs) are logged in `docs/ASSET_GAPS.md`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usn_p-2h.ini` |
|---|---|---|---|
| `WS1.Station1` | Port Bomb Bay Half | Internal Center Fuselage (`HideWeaponsInsideSystem=True`) | `DateBased_Torpedo\|MK46` (2x), `usn_mk44_air\|MK46` (2x), `usn_mk54_dc\|MK82` (4x), `usn_mk-82\|MK82` (4x), `usn_mk-84\|MK84` (2x) |
| `WS1.Station2` | Starboard Bomb Bay Half | Internal Center Fuselage (`HideWeaponsInsideSystem=True`) | `DateBased_Torpedo\|MK46` (2x), `usn_mk44_air\|MK46` (2x), `usn_mk54_dc\|MK82` (4x), `usn_mk-82\|MK82` (4x), `usn_mk-84\|MK84` (2x) |
| `WS2.Station1` | Aft Fuselage Sonobuoy Chute (Passive) | Lower Aft Fuselage (30 positions) | `usn_ssq-41\|Sonobuoys` |
| `WS2.Station2` | Aft Fuselage Sonobuoy Chute (Active) | Lower Aft Fuselage (10 positions) | `usn_ssq-47\|SonobuoysActive` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | **Unchanged** | `HISTORICAL_VERIFIED` | Clean airframe with zero external fuel or weapons, matching `loadout_names.ini` clean `Empty` contract. |
| `Ferry` | - | Missing | **Clean stations + `Fuel=1905` (`WS1`)** | `HISTORICAL_VERIFIED` | Models the `2x 350 US gal` (`700 gal` / `4,200 lb` = `1,905 kg`) droppable internal bomb-bay ferry tanks explicitly specified for the Ferry Mission (`4,080 gal` total, `3,221 nmi` range) in `NAVAIR 00-110AP2-3`. |
| `Default` | - | `4x usn_mk44_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47` | **`4x DateBased_Torpedo\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Transitions US and NATO/Commonwealth SP-2Hs from `Mk 44` to `Mk 46` at `1970` FOC (`2,032 lb` torpedoes + `40` Jezebel/Julie buoys, well within `8,000 lb` bay limit and `80,000 lb` MTOW; `NAVAIR 00-110AP2-3`; `CWHM`). |
| `ASW` | - | `4x usn_mk44_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47` | **`4x DateBased_Torpedo\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Vanilla mission contract (`Hunt for Belgrano 1982.ini` via `_Argentina`) preserved. Matches standard USN/RAAF/RCAF/RNLAF SP-2H ASW patrol fit with post-1970 `Mk 46` adoption. |
| `Default_Argentina` | - | `4x it_a-244s_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47` | **`4x usn_mk44_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Fixes anachronistic `it_a-244s_air` (`FOCDate=1984`). ARA retired both operational SP-2Hs (`2-P-111`, `2-P-112`) on 15 May 1982 armed with older-generation homing torpedoes (`Mk 44`; Capt. Pérez Roca, `Boletín del Centro Naval No. 829`). |
| `ASW_Argentina` | - | `4x it_a-244s_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47` | **`4x usn_mk44_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Vanilla mission contract (`Hunt for Belgrano 1982.ini`) preserved. Replaces anachronistic 1984 `A.244/S` with historically fielded `Mk 44` (`BCN 829`). |
| `Default_Japan` | - | Missing (inherited `Default`) | **`4x usn_mk44_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Prevents post-1970 `Mk 46` assignment on JMSDF P2V-7s (`Squadron5/6`), which retired before Japan's post-1982 Mk 46 service entry (`Christian Science Monitor 28 Jul 1982`; domestic `Type 73` logged in `docs/ASSET_GAPS.md`). |
| `ASW_Japan` | - | Missing (inherited `ASW`) | **`4x usn_mk44_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Keeps JMSDF P2V-7 ASW sorties on `Mk 44` across `1954–1982`, matching Japan's pre-1984 lightweight torpedo inventory (`Christian Science Monitor 28 Jul 1982`). |
| `Default_France` | - | Missing (inherited `Default`) | **`4x usn_mk44_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Keeps Aéronavale P2V-7s (`Squadron7`) on `Mk 44` rather than USN `Mk 46` (French `L4` torpedo logged in `docs/ASSET_GAPS.md`). |
| `ASW_France` | - | Missing (inherited `ASW`) | **`4x usn_mk44_air\|MK46` + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Matches Aéronavale P2V-7 ASW operations with `Mk 44` and `40` passive/active sonobuoys. |
| `ASWBomb` | - | Missing | **`8x usn_mk54_dc\|MK82` (`SalvoFireAmount=usn_mk54_dc,2`) + `30x usn_ssq-41` + `10x usn_ssq-47`** | `HISTORICAL_VERIFIED` | Adds conventional depth-bomb ASW profile (`8x 350 lb = 2,800 lb`, within the `8,000 lb` internal bay rating documented by `NAVAIR 00-110AP2-3` and `CWHM`). |
| `Strike` | - | `8x usn_mk-82\|MK82` + `30x usn_ssq-41` + `10x usn_ssq-47` | **`8x usn_mk-82\|MK82` (clean `WS2`)** | `HISTORICAL_VERIFIED` | `8x 500-lb Mk 82` (`4,000 lb`, well within the `16x 500-lb` / `8,000 lb` internal bay limit in `NAVAIR 00-110AP2-3`); removes ASW sonobuoys on dedicated bombing sorties to match SAC Mine Layer/Bombing profile and `usn_p-3c` `Strike`. |
| `StrikeHeavy` | - | `4x usn_mk-84\|MK84` + `30x usn_ssq-41` + `10x usn_ssq-47` | **`4x usn_mk-84\|MK84` (clean `WS2`)** | `HISTORICAL_VERIFIED` | `4x 2,000-lb Mk 84` (`8,000 lb`), matching the exact maximum internal bay weight limit in `NAVAIR 00-110AP2-3`; removes ASW sonobuoys on dedicated heavy strike sorties. |
| `Recon` | - | `30x usn_ssq-41` + `10x usn_ssq-47` | **Unchanged** | `HISTORICAL_VERIFIED` | Vanilla mission contracts (`The High North 1968.ini`, `PLAN 03 Operation Silent Spear.ini`) preserved. Unarmed maritime reconnaissance and acoustic barrier patrol with `40` Jezebel/Julie buoys. |

## Primary & Accredited Sources

1. U.S. Navy / NAVAIR, [NAVAIR 00-110AP2-3 Standard Aircraft Characteristics: P-2H (P2V-7) Neptune (30 April 1963)](https://www.aahs-online.org/images/Navy_SAC/P-2H.pdf) (empty/gross weights, `3,380 gal` standard + `700 gal` bomb-bay ferry fuel, `8,000 lb` internal bomb-bay limits, and electronics suite)
2. National Naval Aviation Museum (NHHC), [SP-2H Neptune Collection Profile](https://www.history.navy.mil/content/history/museums/nnam/explore/collections/aircraft/s/sp-2h-neptune.html) (SP-2H Jezebel/Julie ASW avionics and service history)
3. Patrol Squadron 64 (USN Reserve), [SP-2H vs. P-3A/B/C Technical Comparison (1970)](https://www.vpnavy.com/vp64_1970.html) (confirms SP-2H lacked Directional LOFAR / DIFAR capability)
4. Canadian Warplane Heritage Museum, [Lockheed Neptune EP-2H / P2V-7 Specifications](https://caspir.warplane.com/aircraft/serial-search/aircraft-no/200001261) (confirms internal `Mk 44` and `Mk 46` torpedoes, `350 lb Mk 54` depth bombs, and `AN/AQA-5`/`AN/AQA-3` acoustics)
5. Capt. Julio H. Pérez Roca (ARA), [Boletín del Centro Naval No. 829: Los SP-2H Neptune en Malvinas (Jan–Apr 2011)](https://centronaval.org.ar/web-cn/boletin/BCN829/829PEREZ-ROCA.pdf) (confirms ARA SP-2H `2-P-111`/`2-P-112` retirement on 15 May 1982 and older-generation homing torpedoes)
6. The Christian Science Monitor, [US Letting Japan Build an Advanced Torpedo (28 July 1982)](https://www.csmonitor.com/1982/0728/072823.html) & U.S. Naval Institute, [Proceedings (March 1984): The Japanese Navy and Sea-Lanes Defense](https://www.usni.org/magazines/proceedings/1984/march/japanese-navy-and-sea-lanes-defense) (confirms Japan was awarded license production of Mk 46 Mod 5 only in July 1982 under the FY 1983–1987 `56 Chugyo` defense program)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 8 loadouts (`Empty`, `Ferry`, `Default`, `ASW`, `ASWBomb`, `Strike`, `StrikeHeavy`, `Recon`) plus the `DateBased_Torpedo` tooltip (`Mk-44` / `1970: Mk-46 Mod 2`) on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, clean front-quarter and underside geometry, zero sonobuoys on `Strike`/`StrikeHeavy`, `8x Mk-54` on `ASWBomb`, clean `Empty`/`Ferry`, live Mission Editor spawns on `1985-06-26` confirming `4x Mk-44` + `40` sonobuoys for `_Argentina` (`P-2H EA2E`), `_Japan` (`P-2H 2nd Kokutai`), and `_France` (`P-2H ADA`) on `Default` and `ASW`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
