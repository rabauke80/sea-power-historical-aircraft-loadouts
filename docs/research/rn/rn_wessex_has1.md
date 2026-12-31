# Research Dossier: `rn_wessex_has1` (Wessex HAS.1)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `rn_wessex_has1` (`original/aircraft/rn_wessex_has1.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/rn_wessex_has1_squadrons.ini` (`Default`: `ServiceDate=1958|1991`; Royal Navy Fleet Air Arm front-line ASW squadrons 814, 815, 819, 820, 824, 826 NAS, operational July 1961–1979 in ASW and SAR roles)
- **Modeled Variant:** Westland Wessex HAS.1 single-Napier Gazelle NGa.13 turboshaft (1,450 shp) Royal Navy ASW/SAR/utility helicopter equipped with Type 194 dipping sonar (`Sensor2=rn_type194_dipping_sonar`), no search radar, no sonobuoys, no chaff/flare dispenser, and twin fuselage-side weapon crutches or twin 110 Imp gal (500 L / 356.5 kg each) external ferry fuel tanks (`Fueltank_left`, `Fueltank_right`).
- **Mod Override File:** `mod/aircraft/rn_wessex_has1.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | `0,usn_mk44_air\|1974,usn_mk46_air` | `0,usn_mk44_air\|1974,usn_mk46_air` | `usn_mk44_air`: `- / 1959`; `usn_mk46_air`: `1967 / 1970` | Wessex HAS.1 entered Fleet Air Arm ASW service in July 1961 carrying Mk 44 torpedoes (Navy Wings; Dyndal 2009) and remained in RN service through 1979 after US Mk 46 Mod 2 fleet introduction in 1974 (Hansard 17 Feb & 10 Apr 1972). |

## Hardpoint Mapping

Per Royal Navy Fleet Air Arm and Navy Wings documentation, Wessex HAS.1 had an empty weight of ~3,447–3,783 kg (vanilla `EmptyMass=3783`), MTOW of 5,715 kg (12,600 lb), and internal fuel of 300 Imp gal (~1,089 kg; vanilla `MaxFuel=1214`, `MaxRange=340` nm). Because the single Gazelle turboshaft lacked the lift margin to haul both the Type 194 dipping sonar installation and ASW weapons simultaneously, Wessex HAS.1 operated in dedicated **Hunter-Killer** pairs (Dyndal 2009; Navy Wings): an unarmed `ASWHunter` retained the Type 194 dipping sonar, while `ASWKiller` (`2x` torpedoes), `ASWBomb` (`2x Mk 11` depth charges), and `Transport` (`16` troops / SAR) removed the dipping sonar (`*_SensorsToRemove=2`). Vanilla `rn_wessex_has1.ini` shipped with broken blank `Default` and `ASW` weapon sections (`BUG-031`), `TransportCapacity=8` instead of the historical `16` troops (`BUG-033`, also confirmed by `AIRoleOverride=Transport,SAR`), and a `Ferry` loadout whose twin 110 Imp gal external tanks had no `Fuel=` bonus (`BUG-032`). All four defects are corrected in `mod/aircraft/rn_wessex_has1.ini`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/rn_wessex_has1.ini` |
|---|---|---|---|
| `Station1` | Port Fuselage Weapon Crutch | Left Torpedo Pylon | `DateBased_Torpedo`, `rn_dc_mk11\|MK54` |
| `Station2` | Starboard Fuselage Weapon Crutch | Right Torpedo Pylon | `DateBased_Torpedo`, `rn_dc_mk11\|MK54` |
| `Station3` | Unused (HAS.1 had no sonobuoys) | Center Fuselage | None |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=Torpedo_pylons,Fueltank_left,Fueltank_right`) | Clean (`SubModelsToHide=Torpedo_pylons,Fueltank_left,Fueltank_right`) | `HISTORICAL_VERIFIED` | Clean utility/unarmed airframe hiding torpedo pylons and external ferry tanks. |
| `Ferry` | - | Visual twin tanks (`Fuel=` omitted) | Twin external ferry tanks (`Fuel=713`, `SubModelsToHide=Torpedo_pylons`) | `HISTORICAL_VERIFIED` | Restores `Fuel=713` kg for Wessex's twin 110 Imp gal (2x 500 L x 0.713 kg/L = 713 kg) external long-range ferry tanks (`BUG-032`; Air Force Magazine Feb 1972; RAF Historical Society Journal 25). |
| `Default` | - | Blank (zero stores — `BUG-031`) | 2x `DateBased_Torpedo` (`SubModelsToHide=Fueltank_left,Fueltank_right`) | `HISTORICAL_VERIFIED` | Fixes empty vanilla `Default` (`BUG-031`) with standard HAS.1 Killer torpedo fit via `DateBased_Torpedo` (`1974`: 2x Mk 44 -> Mk 46; IWM XS863; Dyndal 2009). |
| `ASWHunter` | - | Not present (replaced blank `ASW`) | Clean sonar hunter (`SubModelsToHide=Torpedo_pylons,Fueltank_left,Fueltank_right`, retains `Sensor2` Type 194 dipping sonar) | `HISTORICAL_VERIFIED` | Historical Royal Navy HAS.1 dedicated dipping-sonar Hunter half of Hunter-Killer pairs (Dyndal 2009; IWM XS863; 0 vanilla missions call `ASW` on `rn_wessex_has1`). |
| `ASWKiller` | - | Not present | 2x `DateBased_Torpedo` (`ASWKiller_SensorsToRemove=2`) | `HISTORICAL_VERIFIED` | Historical Royal Navy HAS.1 dedicated torpedo Killer half of Hunter-Killer pairs via `DateBased_Torpedo` (`1974`) with Type 194 sonar removed for payload margin (Dyndal 2009; IWM XS863). |
| `ASWBomb` | - | Not present | 2x `rn_dc_mk11\|MK54` (`ASWBomb_SensorsToRemove=2`) | `HISTORICAL_VERIFIED` | Confirmed Royal Navy Wessex HAS.1 conventional depth charge fit (`2x Mk 11 DC`, 272 kg total) with sonar removed (Navy Wings; Dyndal 2009). |
| `Transport` | - | Clean (`TransportCapacity=8`, sonar retained) | Clean (`TransportCapacity=16`, `Transport_SensorsToRemove=2`, `AIRoleOverride=Transport,SAR`) | `HISTORICAL_VERIFIED` | Historical 16-troop / commando / SAR utility capacity once Type 194 dipping sonar is removed (`BUG-033`; Navy Wings; RAF Air Historical Branch). |

## Primary & Accredited Sources

1. Imperial War Museums (IWM), [Westland Wessex HAS.1 XS863](https://www.iwm.org.uk/collections/item/object/70000229) (HAS.1 1961 Fleet Air Arm service entry with 815, 706, and 826 NAS and Cold War Royal Navy ASW/SAR career).
2. University of Glasgow PhD Thesis (G.L. Dyndal, 2009), [Maritime Air Power in the Cold War](https://theses.gla.ac.uk/1058/1/2009dyndalphd.pdf) (Wessex HAS.1 single-engine lift constraint forcing dedicated Hunter and Killer pair operations, contrasting with autonomous Wessex HAS.3).
3. Air Force Magazine / Jane's Supplement, [February 1972](https://www.airandspaceforces.com/app/uploads/2024/09/AFmag_1972_02.pdf) (Westland Wessex 16-troop cabin capacity, 300 Imp gal internal fuel, and twin 110 Imp gal external long-range ferry fuel tanks).
4. Royal Air Force Historical Society, [Journal 25 — Seminar: Helicopters in the RAF](https://www.rafmuseum.org.uk/documents/research/RAF-Historical-Society-Journals/Journal-25-Seminar-Helicopters-in-the-RAF.pdf) (Wessex 110 Imp gal external ferry fuel tank specifications and operational transport/SAR employment).
5. UK Parliament Hansard, [Written Answers — Torpedoes (17 February 1972)](https://api.parliament.uk/historic-hansard/written-answers/1972/feb/17/torpedoes) & [Commons — Royal Navy (10 April 1972)](https://api.parliament.uk/historic-hansard/commons/1972/apr/10/royal-navy) (Royal Navy Mk 46 Mod 2 procurement for 1974 fleet helicopter service).

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 7 loadouts (`Empty`, `Ferry`, `Default`, `ASWHunter`, `ASWKiller`, `ASWBomb`, `Transport`) on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, populated `Default` (`2 Mk-46 Mod 2`), clean `ASWHunter` with pylons and tanks hidden, clean `Fueltank_left,Fueltank_right` hiding under `ASWKiller` (`2 Mk-46 Mod 2`) and `ASWBomb` (`2 Mark XI`), clean twin external fuel tanks on `Ferry`, clean `Transport` and `Empty`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
