# Research Dossier: `rn_canberra` (Canberra)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `rn_canberra` (`original/aircraft/rn_canberra.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/rn_canberra_squadrons.ini` (12 squadrons across 3 nations: `[Default]` & `Squadron1,3–9` `Nation=UK` `1951|2006`; `Squadron10` `Nation=Australia` RAAF No. 2 Squadron; `Squadron2` & `Squadron11` `Nation=Argentina` FAA Grupo 2 de Bombardeo `1970|2000`)
- **Modeled Variant:** English Electric Canberra B.2 / B.6 / B.20 / B.62 tactical jet bomber (two Rolls-Royce Avon turbojets, glazed bomb-aimer nose, internal bomb bay rated for `6x 1,000-lb` British MC or `4x 750-lb` US M117 bombs, plus two underwing `1,000-lb` pylons — standard on RAF B.6/B(I).6/B.15/B.16, RAAF Mk.20, and FAA B.62). Removes ahistorical vanilla `[AerialRefueling] ReceiverSystems=ProbeAndDrogue` (`BUG-029`) and adds nation-specific `[WeaponSystem1Strike_Australia]` / `[WeaponSystem2Strike_Australia]` mounting the historical RAAF No. 2 Squadron Vietnam combat load (`6x usaf_m117`: 4 internal + 2 external).
- **Mod Override File:** `mod/aircraft/rn_canberra.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `rn_mk13_1000lb` | Ungated (`Default`, `Strike`) | Unchanged (`Default`, `Strike` for UK & Argentina) | `rn_mk13_1000lb`: ungated | Standard British 1,000-lb HE MC bomb carried across RAF Canberra B.2/B.6/B.15/B.16 service (1951–1970s) and by Argentine Fuerza Aerea Argentina Canberra B.62s of Grupo 2 de Bombardeo during the 1982 Falklands/Malvinas conflict (up to 6x internal + 2x external). |
| `usaf_m117` (`Strike_Australia`) | Not used in vanilla | `[WeaponSystem*Strike_Australia]` (ungated; RAAF Mk.20) | `usaf_m117`: ungated | Following US bomb supply integration in Vietnam (June 1968), RAAF No. 2 Squadron Canberra B.20s flying from Phan Rang AB converted from British 1,000-lb bombs to standard US `750-lb M117` bombs: 4 internal in the bomb bay + 2 on underwing pylons (`6x M117` = `4,500 lb` / `2,041 kg`), verified by Australian War Memorial archival records (`AWM C111040`). |

## Hardpoint Mapping

Per the RAF Museum Canberra B.2 WH725 collection record, RAF Historical Society Journals 43a (*The Canberra in the RAF*) and 45 (*Conventional Weapons*), Australian War Memorial record `C111040`, and Argentine Air Force (*La Fuerza Aerea en Malvinas*) official histories:
- **Empty / Fuel / Payload Baseline:** Canberra B.2/B.6/B.20/B.62 empty weight `~21,650–23,173 lb` (`9,820–10,511 kg`; vanilla `EmptyMass=10070`), internal fuel `~1,377–1,960 Imp gal` (`~5,000–7,100 kg` with wing/tip tanks; vanilla `MaxFuel=6800`), maximum takeoff weight `46,000–55,000 lb` (`20,865–24,948 kg`), and operational conventional payload up to `8,000 lb` (`6x 1,000-lb` internal + `2x 1,000-lb` underwing pylons; in Sea Power `8 x 460 kg = 3,680 kg`).
- **RAAF M117 Bay Geometry (`M117_4Positions`):** Because the longer US 750-lb M117 bomb (`~2.16 m` with conical tail fin) could not fit three-deep tandem inside the Canberra Mk.20's bomb bay, RAAF No. 2 Squadron carried **4x M117 internally** (two forward, two aft) plus **2x M117 externally** on the underwing pylons (`6x usaf_m117` total). `M117_4Positions` uses the exact forward and aft vanilla bay coordinate pairs (`z = +0.0308` and `z = -0.0342`, omitting the middle `z = -0.0015` pair).
- **Vanilla INI Bug Fix (`BUG-029`):** Removed ahistorical `[AerialRefueling] ReceiverSystems=ProbeAndDrogue`. Production RAF, RAAF, and FAA Canberra bombers were never fitted with operational air-to-air refueling probes (probe trials were limited to non-operational testbeds).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/rn_canberra.ini` |
|---|---|---|---|
| `WS1.Station1` | Internal Bomb Bay | Centerline Internal (`0,0,0`) | `rn_mk13_1000lb\|M117` (6x 1,000-lb HE MC for UK/Argentina); `usaf_m117\|M117_4` (4x 750-lb M117 for Australia) |
| `WS2.Station1` | Left Underwing Pylon (`1,000-lb` rated) | Left Wing (`0.1387,-0.0010,-0.0032`) | `rn_mk13_1000lb` (UK/Argentina); `usaf_m117` (Australia) |
| `WS2.Station2` | Right Underwing Pylon (`1,000-lb` rated) | Right Wing (`-0.1387,-0.0010,-0.0032`) | `rn_mk13_1000lb` (UK/Argentina); `usaf_m117` (Australia) |

## Loadout Audit

- **Vanilla Mission Contracts Preserved:** None reference `rn_canberra`.
- **Implicit `Ferry` Note:** The Canberra carried fixed/detachable wingtip tanks (already included in `MaxFuel=6800`) and internal bomb-bay ferry tanks rather than pylon-mounted external drop tanks; no Canberra wingtip tank INI exists in vanilla v0.9.3 (logged in `docs/ASSET_GAPS.md`).
- **Asset Gaps Logged (`docs/ASSET_GAPS.md`):** RAF B.15/B.16 `Microcell 37x 2-inch` rocket pods (vanilla `fr_type155_sneb` 68 mm pods were intentionally not substituted), ventral `4x 20 mm Hispano Mk.V` gun pack (B(I).6/B(I).8), `Nord AS.30` ASM (B.15), and detachable wingtip/bomb-bay ferry tanks are documented as `OMITTED`.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=Pylons`) | Unchanged (`Clean`; `SubModelsToHide=Pylons`) | `HISTORICAL_VERIFIED` | Strictly clean bomber airframe with detachable underwing pylons hidden and zero external fuel. |
| `Default` | - | 6x `rn_mk13_1000lb\|M117` (`SubModelsToHide=Pylons`) | Unchanged (6x `rn_mk13_1000lb\|M117`; `SubModelsToHide=Pylons`) | `HISTORICAL_VERIFIED` | Standard clean-wing internal bomb-bay load of `6x 1,000-lb` HE MC bombs (`2,760 kg`), matching RAF Canberra B.2/B.6, RAAF Mk.20 (early British-bomb operations), and FAA B.62 (e.g., 8 June 1982 maritime strike against VLCC *Hercules* with internal 1,000-lb bombs; RAF Museum WH725; FAA Malvinas history). |
| `Strike` | - | 8x `rn_mk13_1000lb` (6x bay + 2x wing) | Unchanged for `UK` & `Argentina` (8x `rn_mk13_1000lb`: 6x bay + 2x wing) | `HISTORICAL_VERIFIED` | Full conventional heavy bomb load (`8x 1,000-lb` = `3,680 kg`) for RAF B.6/B.15/B.16 and Argentine FAA B.62 (RAFHS Journals 43a & 45; FAA *La Fuerza Aerea en Malvinas*). |
| `Strike_Australia` | - | None (fell back to British 8x `rn_mk13_1000lb`) | 6x `usaf_m117` (4x `usaf_m117\|M117_4` bay + 2x `usaf_m117` wing) | `HISTORICAL_VERIFIED` | Exact operational RAAF No. 2 Squadron Canberra Mk.20 Vietnam combat loadout from June 1968 onward: 4x US 750-lb M117 bombs internally + 2x M117 externally (`4,500 lb` / `2,041 kg`; Australian War Memorial `C111040`). Validate via live **Mission Editor** spawn for `Squadron10` (`Nation=Australia`) per `BUG-001`/`BUG-002`. |

## Primary & Accredited Sources

1. Royal Air Force Museum, [English Electric Canberra B.2 WH725 Collection Record](https://collections.rafmuseum.org.uk/collection/object/object-18944/) (Canberra B.2/B.6 design, internal 6x 1,000-lb bomb bay, weights, and RAF service history)
2. Royal Air Force Historical Society, [Journal 43a — Seminar: The Canberra in the RAF](https://www.rafmuseum.org.uk/documents/Research/RAF-Historical-Society-Journals/Journal_43a_Seminar_The_Canberra_in_the_RAF.pdf) (Canberra B.2/B.6/B(I).6/B.15/B.16 weapons, underwing 1,000-lb pylons, Microcell 2-inch rocket pods, AS.30, and lack of operational AAR probes)
3. Royal Air Force Historical Society, [Journal 45 — Seminar: Conventional Weapons](https://www.rafmuseum.org.uk/documents/Research/RAF-Historical-Society-Journals/Journal_45_Seminar_conventional_weapons.pdf) (RAF 1,000-lb HE MC bomb integration and conventional Canberra delivery doctrine)
4. Australian War Memorial, [RAAF No. 2 Squadron Canberra Mk.20 Loading US 750-lb M117 Bombs at Phan Rang, Vietnam (AWM C111040)](https://www.awm.gov.au/collection/C111040) (Primary archival confirmation of RAAF No. 2 Squadron Canberra B.20 carrying US 750-lb M117 bombs: 4 internal + 2 external)
5. Fuerza Aerea Argentina (Official Ministry of Defense History), [La Fuerza Aerea en Malvinas — Capitulos 0–7](https://www.argentina.gob.ar/sites/default/files/2023/10/la-fuerza-aerea-en-malvinas-cap0-7_.pdf) (Grupo 2 de Bombardeo Canberra B.62 operational organization, 1,000-lb Mk.17/Mk.13 bomb carriage, and 1982 combat sorties)
6. Fuerza Aerea Argentina (Official Historical Monograph), [Ataque al Superpetrolero Hercules (8 June 1982)](https://www.argentina.gob.ar/sites/default/files/ataque_al_superpetrolero_hercules.pdf) (FAA Canberra B.62 maritime strike sorties with British 1,000-lb bombs)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across UK `Empty`, `Default` (`6 Mk.13 1000lb` internal, pylons cleanly hidden), and `Strike` (`8 Mk.13 1000lb`: 6 internal + 2 wingtip pylons flush) plus live Mission Editor spawn for `Squadron10` (`Nation=Australia`) on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, RAAF `Strike` resolving `6 M117` (`4` internal + `2` wingtip flush) and RAAF `Empty` clean with pylons hidden per `BUG-001`/`BUG-002`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
