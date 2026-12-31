# Research Dossier: `raf_victor` (Victor B.2)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `raf_victor` (`original/aircraft/raf_victor.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/raf_victor_squadrons.ini` (2 squadrons: `[Default]` & `Squadron1`, `Nation=UK`, `ServiceDate=1965`)
- **Modeled Variant:** Handley Page Victor B.2 / B.2(BS) strategic medium bomber (Rolls-Royce Conway RCo.11/RCo.17 turbofans, H2S Mk.9A bombing/navigation radar, passive ECM tailcone suite, probe-and-drogue aerial refueling receiver, large centerline internal bomb bay rated for `35x 1,000-lb` conventional bombs, and internal chaff dispenser). Fixes two vanilla INI bugs (`BUG-028`): `[AI] Role=Airliner` corrected to `Role=Bomber` and malformed `#Placeholder` 21-bomb `MK83Positions` replaced with the full 35-bomb operational array, plus adds missing implicit `[WeaponSystem1Empty]` and internal chaff dispenser `[WeaponSystem2]` (`40x all_air_chaff_heavy`, matching `raf_vulcan`).
- **Mod Override File:** `mod/aircraft/raf_victor.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| None (single ungated conventional bomb munition) | `rn_mk13_1000lb` ungated | Unchanged (`rn_mk13_1000lb` ungated) | `rn_mk13_1000lb`: ungated | British 1,000-lb HE MC bombs on five 7-bomb carriers (`35x 1,000-lb`) were cleared from Victor B.1/B.2 service entry through conventional Bomber Command deployments in the 1960s (`ServiceDate=1965`). |

## Hardpoint Mapping

Per the RAF Museum Handley Page Victor B.2/K.2 archival dossiers (XM717 and XH672) and Imperial War Museum photographic record `IWM CT 544` (Victor B.1A XH648 releasing a full salvo of 35x 1,000-lb bombs over Pulau Song Song, Malaya, 1962–63), the Victor bomber's internal bomb bay was larger than both the Valiant's and the Vulcan's (`21x 1,000-lb`), carrying **five 7-bomb carriers totaling `35x 1,000-lb` (`35,000 lb` / `15,876 kg`)** conventional HE bombs (in Sea Power, `35 x 460 kg = 16,100 kg`, comfortably within Victor B.2's `205,000–223,000 lb` MTOW).

- **Vanilla INI Bug Fixes (`BUG-028`):**
  1. Vanilla `[AI]` set `Role=Airliner` (causing Bomber AI targeting/routing to treat `raf_victor` as a civilian airliner); corrected to `Role=Bomber`.
  2. Vanilla `[WeaponSystem1]` `#Placeholder` `MK83Positions` held only 21 bombs (copied from Vulcan) and contained 3 malformed leading-comma coordinates missing the X value (`,-0.00542,-0.0405`, `,-0.00542,0`, `,-0.00542,0.0405`). Replaced with 35 unique, well-formed coordinates strictly within vanilla's X (`[-0.009, 0.009]`) and Z (`[-0.0405, 0.0405]`) bay footprint across 4 vertical tiers (`9 + 12 + 9 + 5 = 35`).
- **`#!copy` Child Safety (`raf_victor_k2`):** Vanilla `raf_victor_k2.ini` begins with `#!copy aircraft/raf_victor.ini` and explicitly overrides `[AI] Role=Tanker`, `[WeaponSystems] NumberOfWeaponSystems=1`, `AvailableLoadouts=Tanker`, and `[WeaponSystem1] NumberOfStations=0`. Adding `[WeaponSystem2] #Chaff` and `[WeaponMagazineChaff]` to `raf_victor.ini` leaves `raf_victor_k2` unarmed with `NumberOfWeaponSystems=1` intact.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/raf_victor.ini` |
|---|---|---|---|
| `WS1.Station1` | Internal Bomb Bay (5x 7-bomb carriers) | Centerline Internal (`0,-0.0122,-0.0378`) | `rn_mk13_1000lb\|MK83` (35x 1,000-lb HE MC; 4-tier 35-coordinate `MK83Positions`) |
| `WS2` | Internal Chaff Dispenser | Aft Ventral (`0,-0.01,-0.06`) | `40x all_air_chaff_heavy` (`Type=Chaff`, `[WeaponMagazineChaff]`) |

## Loadout Audit

- **Vanilla Mission Contracts Preserved:** None directly reference `raf_victor`; child airframe `raf_victor_k2` (`#!copy aircraft/raf_victor.ini`) preserves `Operation Blackbuck 1.ini` (`Tanker`).
- **Implicit `Ferry` Note:** Victor B.2 bombers carried permanent streamlined underwing slipper tanks (part of the baseline Victor B.2 airframe and `MaxFuel=57000` model) rather than droppable weapon-station ferry tanks; omitting external-tank `[WeaponSystem1Ferry]` is historically accurate.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Missing implicit section | Clean (`ReadyUpTime=20`, `CoolDownTime=240`, zero stores/fuel) | `HISTORICAL_VERIFIED` | Added explicit clean `[WeaponSystem1Empty]` section matching `raf_vulcan` and `loadout_names.ini` clean-airframe contract. |
| `Default` | - | 21x `rn_mk13_1000lb\|MK83` (3 malformed coords) | 35x `rn_mk13_1000lb\|MK83` | `HISTORICAL_VERIFIED` | Full operational Victor conventional bombing load of `35x 1,000-lb` HE MC bombs (`16,100 kg`) on five 7-bomb internal carriers (RAF Museum XM717 & XH672 dossiers; IWM CT 544). |
| `StrikeHeavy` | - | 21x `rn_mk13_1000lb\|MK83` (3 malformed coords) | 35x `rn_mk13_1000lb\|MK83` | `HISTORICAL_VERIFIED` | Full operational Victor conventional heavy strike load of `35x 1,000-lb` HE MC bombs (`16,100 kg`), with `[AI] Role=Bomber` and internal chaff dispenser (`40x all_air_chaff_heavy`) operational (RAF Museum XM717 & XH672 dossiers; IWM CT 544). |

## Primary & Accredited Sources

1. Royal Air Force Museum, [Handley Page Victor Nose XM717 Individual History & Technical Data](https://www.rafmuseum.org.uk/documents/collections/1996-0166-A_HP_Victor_Nose_XM717.pdf) (Victor B.2 bomber design, Conway engines, ECM tailcone, and `35x 1,000-lb` internal bomb bay capacity)
2. Royal Air Force Museum, [Handley Page Victor K.2 XH672 Individual History & Technical Data](https://www.rafmuseum.org.uk/documents/collections/1995-1001-A-Victor-K2-XH672.pdf) (Victor B.2 service history, weights, permanent underwing slipper tanks, and bomber-to-tanker conversion lineage)
3. Imperial War Museums, [Handley Page Victor B.1A XH648 Dropping 35x 1,000-lb Bombs over Song Song, Malaya (IWM CT 544)](https://www.iwm.org.uk/collections/item/object/70000173) (Primary photographic evidence of operational RAF Victor 35x 1,000-lb full conventional bomb-bay salvo)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 3 loadouts (`Empty`, `Default`, `StrikeHeavy`) on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, `Strategic Bomber` role (`Role=Bomber`), `35 Mk.13 1000lb` and `40` chaff on `Default` and `StrikeHeavy` with clean exterior clearance, clean `40`-chaff `Empty` loadout, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
