# Research Dossier: `raf_victor_k2` (Victor K.2)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `raf_victor_k2` (`original/aircraft/raf_victor_k2.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/raf_victor_k2_squadrons.ini` (3 squadrons: `[Default]`, `Squadron1`, `Squadron2`, `Nation=UK`, `ServiceDate=1965`)
- **Modeled Variant:** Handley Page Victor K.2 dedicated three-point strategic aerial refueling tanker (converted from Victor B.2R/SR.2 airframes by Hawker Siddeley at Woodford; first flight March 1972, RAF Marham IOC 1974–1975 with Nos. 55 and 57 Squadrons, serving through the 1982 Falklands Operation Black Buck air bridge and 1991 Gulf War until 1993). Unarmed (`NumberOfStations=0`), fitted with two Flight Refuelling Mk.20B underwing hose-drum pods (`FuelProbe_LR`), one fuselage Mk.17B centerline hose-drum unit (`FuelProbe_Center`), two internal bomb-bay fuel tanks, and two permanent streamlined underwing slipper tanks (`Fueltanks`).
- **Mod Override File:** None (vanilla loadouts verified accurate)

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| None (unarmed tanker) | Unarmed (`NumberOfStations=0`) | Unchanged (vanilla verified) | None (no weapons carried) | Victor K.2 conversions permanently removed all bomb-bay weapon carriers to install two internal fuel tanks and the Mk.17B centerline HDU, leaving the aircraft completely unarmed throughout its operational career (1974–1993). |

## Hardpoint Mapping

Per the RAF Museum Handley Page Victor K.2 XH672 dossier and RAF Museum Falklands Air-to-Air Refuelling monograph, the Victor K.2 had an empty mass of `~114,000 lb` (`51,710 kg`, matching vanilla `EmptyMass=51710`), transferable/internal fuel capacity up to `~124,000 lb` (`56,245 kg`, matching vanilla `MaxFuel=56245` across wing cells, two permanent underwing slipper tanks, and two internal bomb-bay tanks), and three probe-and-drogue refueling points (centerline Mk.17B plus twin underwing Mk.20B pods).

- **Stage 1 `MISSING_FERRY` Flag Disposition:** False positive. The mesh submodel `Fueltanks` represents the Victor K.2's permanently installed streamlined underwing slipper tanks, whose capacity is already baked into `MaxFuel=56245`. The Victor K.2 did not carry jettisonable drop tanks on weapon stations.
- **`#!copy` Parent Isolation Check:** `original/aircraft/raf_victor_k2.ini` uses `#!copy aircraft/raf_victor.ini` and explicitly overrides `[AI] Role=Tanker`, `[WeaponSystems] NumberOfWeaponSystems=1`, `AvailableLoadouts=Tanker`, and `[WeaponSystem1] NumberOfStations=0`, isolating `raf_victor_k2` from the bomber-specific edits in `mod/aircraft/raf_victor.ini`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `original/aircraft/raf_victor_k2.ini` |
|---|---|---|---|
| None | Dedicated 3-Point AAR Tanker (Mk.17B Centerline + 2x Mk.20B Wing Pods) | Internal / Unarmed (`NumberOfStations=0`) | Unarmed; permanent `Fueltanks`, `FuelProbe_Center`, and `FuelProbe_LR` submodels remain fitted across all loadouts |

## Loadout Audit

- **Vanilla Mission Contracts Preserved:** `Campaign Scenarios\South Atlantic 1982\Operation Blackbuck 1.ini` (`FlightDeck_ReadyUpTask` -> `Tanker`, 12x Victor K.2 sorties supporting XM607).

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Default` | - | Clean (unarmed tanker) | Unchanged (vanilla verified) | `HISTORICAL_VERIFIED` | Unarmed dedicated three-point AAR tanker (`56,245 kg` fuel across wing, bomb-bay, and permanent slipper tanks) per RAF Museum XH672 dossier and Falklands AAR history. |
| `Tanker` | - | Clean (unarmed tanker) | Unchanged (vanilla verified) | `HISTORICAL_VERIFIED` | Standard operational three-point probe-and-drogue tanker configuration (used by Nos. 55 & 57 Squadrons on Operation Black Buck 1–7); preserves `Operation Blackbuck 1.ini` contract. |

## Primary & Accredited Sources

1. Royal Air Force Museum, [Handley Page Victor K.2 XH672 Individual History & Technical Data](https://www.rafmuseum.org.uk/documents/collections/1995-1001-A-Victor-K2-XH672.pdf) (Victor K.2 conversion from B.2/SR.2, unarmed bomb-bay fuel tanks, Mk.17B/Mk.20B three-point AAR pods, permanent slipper tanks, and fuel/weight data)
2. Royal Air Force Museum, [Air-to-Air Refuelling in the Falklands War](https://www.rafmuseum.org.uk/blog/air-to-air-refuelling-in-the-falklands-war/) (Operation Black Buck Victor K.2 tanker wave architecture and refueling rates)
3. Royal Air Force Historical Society, [Journal 30 — Seminar: The Falklands Campaign](https://www.rafmuseum.org.uk/documents/Research/RAF-Historical-Society-Journals/Journal-30-Seminar-The-Falklands-Campaign.pdf) (Victor K.2 Ascension Island operations, Nos. 55 & 57 Squadrons, and Black Buck support)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across `Default`, `Tanker`, and `Empty` on 2026-12-31: confirmed unarmed `Tanker` role (`Armament: None`, zero `#!copy` weapon/chaff bleed-through from `mod/aircraft/raf_victor.ini`), permanent underwing slipper tanks and three AAR hose-drum pods intact, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
