# Research Dossier: `rn_wessex_hu5` (Wessex HU.5)

![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)

- **Sea Power Aircraft ID:** `rn_wessex_hu5` (`original/aircraft/rn_wessex_hu5.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/rn_wessex_hu5_squadrons.ini` (`Default`: `ServiceDate=1958|1991`; Royal Navy Commando Squadrons 845, 846, 847, 848 NAS and 707/771/772 NAS, operational 1964–1988)
- **Modeled Variant:** Westland Wessex HU.5 twin-Rolls-Royce Gnome coupled turboshaft (1,550 shp combined) Royal Navy amphibious commando assault, utility, and armed support helicopter (16 fully equipped Royal Marines, no radar, no dipping sonar, no sonobuoys), equipped with removable tubular side weapon carriers for 4x Nord SS.11 anti-tank missiles, twin rocket pods, twin forward-firing machine guns, or twin 98 Imp gal (445 L) external ferry fuel tanks.
- **Mod Override File:** `mod/aircraft/rn_wessex_hu5.ini`
- **Status Notes:** Royal Navy Wessex HU.5 armed commando configurations historically mounted fixed twin `.303` Browning / `7.62 mm` L8A1 GPMG gun packs and British Royal Navy `2-inch (50.8 mm)` rocket pods, neither of which exists in Sea Power v0.9.3 (logged in `docs/ASSET_GAPS.md`). Vanilla substitutes **`rn_wessex_2xM2HB`** (dedicated twin `.50 cal` M2HB gun container) and **`2x usn_lau-68`** (7-tube 2.75 in Hydra pods) on `Default`, `Gun`, `AntiArmor`, and `AntiShip` are retained as the closest available authentic proxies.

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `fr_as11` (`Default`, `AntiArmor`, `AntiShip`) | Ungated | Ungated | `fr_as11`: `- / 1956` | Operational on Royal Navy Wessex HU.5 from 1964 service entry (Helicopter Museum XS486; RAF Air Historical Branch; RAFHS Journal 25). |
| `rn_wessex_2xM2HB` / `usn_lau-68` (`Default`, `Gun`, `AntiArmor`, `AntiShip`) | Ungated | Ungated (`AUTHENTIC_FLAGGED`) | `- / -` | Vanilla dedicated gun container and rocket pod substitutes for absent UK `.303`/`7.62 mm` fixed gun packs and British 2-inch RN rocket pods (`docs/ASSET_GAPS.md`). |

## Hardpoint Mapping

Per The Helicopter Museum (XS486), Air Force Magazine (Feb 1972), and RAF Air Historical Branch records, Wessex HU.5 had an empty weight of ~3,926 kg (vanilla `EmptyMass=3783`), MTOW of 6,123 kg (13,500 lb), internal fuel of 300 Imp gal (~1,089 kg; vanilla `MaxFuel=1214`, `MaxRange=415` nm), troop capacity of 16 Royal Marines (`TransportCapacity=16`), and twin fuselage-side weapon booms supporting the twin forward-firing gun pack (`Station1`), 2x or 4x Nord SS.11 (`Station3–6`), twin rocket pods (`Station7`/`Station8`), or twin 98 Imp gal (445 L / 356.5 kg each = `713 kg` at 0.80 kg/L AVTUR) external ferry fuel tanks (`Fueltank_left`, `Fueltank_right`). Vanilla `rn_wessex_hu5.ini` omitted `Fuel=713` on `Ferry` (`BUG-032`) and left stray `AS11_Outer_Pylons` visible on `Default`/`AntiShip` and stray `Rocketpods_Pylons` visible on `AntiArmor` (`HIDE_MISMATCH`); all submodel visibility mismatches and the missing `Ferry` fuel mass have been fixed.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/rn_wessex_hu5.ini` |
|---|---|---|---|
| `Station1` | Twin Forward Gun Mounts | Nose / Side Gun Platforms | `rn_wessex_2xM2HB` (`AUTHENTIC_FLAGGED` proxy) |
| `Station2` | Unused | Centerline | None |
| `Station3` | Port Inner Weapon Beam | Left Inner Stub Wing | `fr_as11` |
| `Station4` | Starboard Inner Weapon Beam | Right Inner Stub Wing | `fr_as11` |
| `Station5` | Port Outer Weapon Beam | Left Outer Stub Wing | `fr_as11` |
| `Station6` | Starboard Outer Weapon Beam | Right Outer Stub Wing | `fr_as11` |
| `Station7` | Port Rocket Pod Bracket | Left Outer Rocket Pylon | `usn_lau-68` (`AUTHENTIC_FLAGGED` proxy) |
| `Station8` | Starboard Rocket Pod Bracket | Right Outer Rocket Pylon | `usn_lau-68` (`AUTHENTIC_FLAGGED` proxy) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=Guns,GunsPlatforms,AS11_Inner_Pylons,AS11_Outer_Pylons,Rocketpods_Pylons,Torpedo_pylons,Fueltank_left,Fueltank_right`) | Clean (`SubModelsToHide=Guns,GunsPlatforms,AS11_Inner_Pylons,AS11_Outer_Pylons,Rocketpods_Pylons,Torpedo_pylons,Fueltank_left,Fueltank_right`) | `HISTORICAL_VERIFIED` | Clean utility/unarmed transport configuration hiding all weapon pylons, gun platforms, and external ferry tanks. |
| `Ferry` | - | Twin tanks (`Fuel=` omitted) | Twin external ferry tanks (`Fuel=713`) | `HISTORICAL_VERIFIED` | Restores `Fuel=713` kg for Wessex's twin 98 Imp gal (2x 445 L) external long-range ferry tanks (`BUG-032`; Air Force Magazine Feb 1972). |
| `Default` | - | `rn_wessex_2xM2HB` + 2x `fr_as11` + 2x `usn_lau-68` (missing `AS11_Outer_Pylons` in `SubModelsToHide`) | `rn_wessex_2xM2HB` + 2x `fr_as11` + 2x `usn_lau-68` (`SubModelsToHide=Guns,AS11_Outer_Pylons,Torpedo_pylons,Fueltank_left,Fueltank_right`) | `AUTHENTIC_FLAGGED` | Fixed stray `AS11_Outer_Pylons` submodel (`HIDE_MISMATCH`); retains vanilla gun/rocket pod substitutes (`docs/ASSET_GAPS.md`; RAF AHB; RAFHS Journal 25). |
| `Gun` | - | `rn_wessex_2xM2HB` (`SubModelsToHide=Guns,AS11_Inner_Pylons,AS11_Outer_Pylons,Rocketpods_Pylons,Torpedo_pylons,Fueltank_left,Fueltank_right`) | `rn_wessex_2xM2HB` | `AUTHENTIC_FLAGGED` | Authentic vanilla proxy for Wessex HU.5's historical fixed forward-firing `.303` / `7.62 mm` gun packs (`docs/ASSET_GAPS.md`; RAF AHB; RAFHS Journal 25). |
| `AntiArmor` | - | `rn_wessex_2xM2HB` + 4x `fr_as11` (missing `Rocketpods_Pylons` in `SubModelsToHide`) | `rn_wessex_2xM2HB` + 4x `fr_as11` (`SubModelsToHide=Guns,Rocketpods_Pylons,Torpedo_pylons,Fueltank_left,Fueltank_right`) | `AUTHENTIC_FLAGGED` | Verified 4x Nord SS.11 anti-tank/bunker-buster fit paired with flagged vanilla gun container proxy; fixed stray `Rocketpods_Pylons` submodel (`HIDE_MISMATCH`). |
| `AntiShip` | - | `rn_wessex_2xM2HB` + 2x `fr_as11` + 2x `usn_lau-68` (missing `AS11_Outer_Pylons` in `SubModelsToHide`) | `rn_wessex_2xM2HB` + 2x `fr_as11` + 2x `usn_lau-68` (`SubModelsToHide=Guns,AS11_Outer_Pylons,Torpedo_pylons,Fueltank_left,Fueltank_right`) | `AUTHENTIC_FLAGGED` | Fixed stray `AS11_Outer_Pylons` submodel (`HIDE_MISMATCH`); retains verified SS.11 missiles with flagged vanilla gun/rocket pod substitutes (`docs/ASSET_GAPS.md`). |
| `Transport` | - | Clean (`TransportCapacity=16`, `AIRoleOverride=Transport,SAR`) | Clean (`TransportCapacity=16`, `AIRoleOverride=Transport,SAR`) | `HISTORICAL_VERIFIED` | Primary Royal Navy Commando Squadron 16-troop assault transport and SAR configuration (Helicopter Museum XS486; Air Force Magazine Feb 1972). |

## Primary & Accredited Sources

1. Imperial War Museum (IWM), [Westland Wessex / Fleet Air Arm Ordnance Record](https://www.iwm.org.uk/collections/item/object/30019693) (Royal Navy Fleet Air Arm helicopter armament context).
2. The Helicopter Museum, [Westland Wessex HU.5 XS486](https://www.helimuseum.com/rheli.php?ident=wessexhu5R1) (March 1964 Royal Navy Fleet Air Arm Commando Assault delivery to 707 and 846 NAS).
3. Royal Air Force Air Historical Branch, [RAF Helicopters: The First Twenty Years, Part 2](https://www.raf.mod.uk/what-we-do/our-history/air-historical-branch/regional-studies-post-coldwar-narratives/raf-helicopters-the-first-twenty-years-pt-2-by-wg-cdr-j-r-dowling/) (Wessex twin-Gnome commando transport and armed trials context including SS.11, machine guns, and rocket pods).
4. Royal Air Force Historical Society, [Journal 25 — Seminar: Helicopters in the RAF](https://www.rafmuseum.org.uk/documents/research/RAF-Historical-Society-Journals/Journal-25-Seminar-Helicopters-in-the-RAF.pdf) (Wessex HU.5 twin-Gnome commando assault employment, 16-troop capacity, and armed support configurations).
5. Air Force Magazine / Jane's Supplement, [February 1972](https://www.airandspaceforces.com/app/uploads/2024/09/AFmag_1972_02.pdf) (Wessex HU.5 weights, 16-troop cabin, and twin external ferry fuel tanks).

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 7 loadouts (`Empty`, `Ferry`, `Default`, `Gun`, `AntiArmor`, `AntiShip`, `Transport`) on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, `360` 0.50-inch gun rounds and `20 Chaff`, clean `AS11_Outer_Pylons` hiding under outboard `LAU-68` pods on `Default` and `AntiShip`, clean `Rocketpods_Pylons` hiding under outboard `AS.11` rails on `AntiArmor`, clean twin external fuel tanks on `Ferry`, clean `Gun`/`Transport`/`Empty`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
