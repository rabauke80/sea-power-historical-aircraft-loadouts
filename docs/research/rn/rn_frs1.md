# Research Dossier: `rn_frs1` (British Aerospace Sea Harrier FRS.1)

![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)

- **Sea Power Aircraft ID:** `rn_frs1` (`original/aircraft/rn_frs1.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `1980|1981` (high-viz) and `1982|2006` (low-viz) in `original/aircraft/rn_frs1_squadrons.ini`; historical Royal Navy service: delivered 18 June 1979 (700A IFTU Sept 1979; 800 NAS formed 31 March 1980; 801 NAS formed 28 January 1981) through retirement of the final FRS.1 on 17 March 1995 as FA.2 replaced it.
- **Modeled Variant:** Royal Navy British Aerospace Sea Harrier FRS.1 (`Blue_Fox` radar, `AircraftRWR`, 2x 30mm ADEN Mk.4 ventral gun pods with 130 rounds each = 260 rounds total, 5 external hardpoints).
- **Status Notes:** 100% historically flown Royal Navy FRS.1 weapons/loadouts; five missing vanilla assets logged in `docs/ASSET_GAPS.md` under the vanilla-munitions-only policy (notably post-1982 190 Imp gal drop tanks and twin Sidewinder rail adapters).
- **Mod Override File:** `mod/aircraft/rn_frs1.ini`
- **Vanilla Mission References:** `0` matches across `original/missions/`.

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usn_aim-9d\|1977,usn_aim-9g\|1982,usn_aim-9l` | **`0,usn_aim-9g\|1982,usn_aim-9l\|1993,usn_aim-9m`** | `usn_aim-9g`: 1969 / 1972; `usn_aim-9l`: 1978 / 1982; `usn_aim-9m`: 1981 / 1986 | FRS.1 entered RN service in 1979/1980 armed with `AIM-9G` (never `AIM-9D`, which belonged to earlier RN Phantom FG.1s). Emergency USN supply of `AIM-9L` entered combat on 1 May 1982 during Operation Corporate (Falklands War). From January 1993 through 1995, 801 NAS and 800 NAS FRS.1s flew Operation Deny Flight CAPs over Bosnia armed with `AIM-9M`. |
| `rn_mk13_1000lb` | Used in `Default`, `Strike` | **Unchanged** | Unset (always available) | Standard British 1,000-lb HE MC Mk.13/18 general-purpose bomb (460 kg), operationally dropped by 800/801 NAS in 1982 (e.g., Port Stanley, Goose Green, and anti-shipping strike on Narwal 9 May 1982) and Bosnia 1993–1995. |
| `raf_bl755` | Used in `SEAD` (2x, missing `SubModelsToHide=IRM_Rails`) | **Moved to `CAS` (3x + `SubModelsToHide=IRM_Rails`)** | - / 1972 | Hunting Engineering BL755 600-lb anti-armour/anti-soft-target cluster bomb (264 kg), operationally dropped in 3-bomb fits by 800 NAS on 1 May 1982 Port Stanley and Goose Green raids (e.g., Flt Lt David Morgan's 3x BL755 sortie). |
| `usn_mk-82_snakeye` | Used in `StrikeLowAlt` (3x) | **Removed (`StrikeLowAlt` omitted)** | - / 1960 | Ahistorical US Navy 500-lb bomb never carried by Royal Navy Sea Harrier FRS.1s. Royal Navy used British 1,000-lb Mk.13/18 bombs with No. 117 parachute-retarded tails, which do not exist in vanilla Sea Power v0.9.3. |
| `rn_tank_230_frs` | Used in `Ferry`, `AirToAir`, `Strike`, `StrikeLowAlt`, `SEAD` | **Retained in `Ferry`, `AirToAir`, `Strike`, `CAS` (`AUTHENTIC_FLAGGED` post-1982)** | Unset (`Fuel=368 kg`) | Despite the vanilla filename `230`, `rn_tank_230_frs.ini` carries `#120 gallon / 454 liters fuel tank` and `Fuel=368 kg`, accurately representing the original 100 Imp gal (120 US gal / 454 L) combat drop tank used through the 1982 Falklands War. Post-Falklands 190 Imp gal (864 L / ~700 kg) tanks introduced from August 1982 do not exist in vanilla v0.9.3. |

## Hardpoint Mapping

The Sea Harrier FRS.1 has 5 external store pylons (4 underwing, 1 fuselage centerline) plus 2 ventral strake/gunpod mounts (fitted with twin 30mm ADEN gun pods in vanilla). Maximum external stores: 5,000 lb (2,268 kg) vertical takeoff / 8,000 lb (3,630 kg) short takeoff; inboard wing pylons only are plumbed for drop tanks (100, 190, or 330 Imp gal); outboard wing pylons are wired for AIM-9 Sidewinder rails.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/rn_frs1.ini` |
|---|---|---|---|
| `Station1` | Port Outer | Left Wing Outer | `DateBased_Sidewinder\|AIM-9` (`IRM_Rails` visible), `rn_mk13_1000lb`, `raf_bl755` |
| `Station2` | Port Inner (plumbed) | Left Wing Inner | `rn_tank_230_frs\|Fueltank` (100 Imp gal combat drop tank) |
| `Station3` | Fuselage Centerline | Centerline | `rn_mk13_1000lb`, `raf_bl755` |
| `Station4` | Starboard Inner (plumbed) | Right Wing Inner | `rn_tank_230_frs\|Fueltank` (100 Imp gal combat drop tank) |
| `Station5` | Starboard Outer | Right Wing Outer | `DateBased_Sidewinder\|AIM-9` (`IRM_Rails` visible), `rn_mk13_1000lb`, `raf_bl755` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`IRM_Rails` hidden) | Unchanged | `HISTORICAL_VERIFIED` | Standard clean configuration with Sidewinder rails removed. |
| `Ferry` | - | 2x `rn_tank_230_frs` (Stn 2, 4; `IRM_Rails` hidden) | Unchanged | `AUTHENTIC_FLAGGED` | 100 Imp gal combat tanks retained; 330 Imp gal ferry tanks tested on ski-jump caused trim/stability issues (RAF Museum) and both 330 Imp gal and post-1982 190 Imp gal tanks are absent in vanilla. |
| `Default` | - | 3x `rn_mk13_1000lb` (Stn 1, 3, 5; `IRM_Rails` hidden) | Unchanged | `HISTORICAL_VERIFIED` | Hidden fallback. Standard three-bomb 1,000-lb HE MC Mk.13/18 fit. |
| `AirToAir` | - | 2x `DateBased_Sidewinder` (Stn 1, 5: `AIM-9D/G/L`) + 2x `rn_tank_230_frs` (Stn 2, 4) | **2x `DateBased_Sidewinder` (Stn 1, 5: `AIM-9G` -> `1982 AIM-9L` -> `1993 AIM-9M`)** + 2x `rn_tank_230_frs` (Stn 2, 4) | `AUTHENTIC_FLAGGED` | 100% historical for 1979–1982 Falklands CAP; post-1982 4x AIM-9 twin-rail adapter and 190 Imp gal combat drop tanks are absent in vanilla (logged in `docs/ASSET_GAPS.md`). |
| `Strike` | - | 3x `rn_mk13_1000lb` (Stn 1, 3, 5) + 2x `rn_tank_230_frs` (Stn 2, 4; `IRM_Rails` hidden) | Unchanged | `HISTORICAL_VERIFIED` | Matches 1 May 1982 800 NAS Port Stanley/Goose Green 3x 1,000-lb strike fit and 801 NAS high-level VT-fused 1,000-lb bombing sorties. |
| `StrikeLowAlt` | - | **3x `usn_mk-82_snakeye` (Stn 1, 3, 5)** + 2x `rn_tank_230_frs` (Stn 2, 4) | **Removed** | `REMOVED` | Ahistorical US Navy bomb never carried by Royal Navy FRS.1; British No. 117 parachute-retarded 1,000-lb bomb is absent from vanilla and logged in `docs/ASSET_GAPS.md`. |
| `SEAD` | - | **2x `raf_bl755` (Stn 1, 5)** + 2x `rn_tank_230_frs` (Stn 2, 4; missing `SubModelsToHide=IRM_Rails`) | **Removed (replaced by `CAS`)** | `REMOVED` | FRS.1 never had an operational SEAD/ARM role (Hansard 6 Apr 1978; RAF Air Historical Branch); BL755 cluster bombs belong under `CAS`. |
| `CAS` | - | *(Not in vanilla)* | **3x `raf_bl755` (Stn 1, 3, 5) + 2x `rn_tank_230_frs` (Stn 2, 4) + `SubModelsToHide=IRM_Rails`** | `HISTORICAL_VERIFIED` | Matches 1 May 1982 800 NAS Port Stanley and Goose Green 3x BL755 + 2x 100-gal tank ground/airfield-attack sorties (Hansard 17 May 1982; Osprey Duel 81). |

## Confirmed Historical Weapons Omitted (Vanilla-Only Asset Scope — `docs/ASSET_GAPS.md`)

1. **BAe Sea Eagle anti-ship missile (1985/1986–1995):** Approved for RN Sea Harrier (Hansard 3 Jul 1981; USNI Proceedings Mar 1985; SIPRI Yearbook 1986; 2x on inner pylons + 2x AIM-9L). Absent from vanilla `original/ammunition/`; `AntiShip` omitted.
2. **British 1,000-lb HE MC Mk.13/18 No. 117 Parachute-Retarded Bomb (1979–1995):** Used in low-level laydown attacks during the 1982 Falklands War (Osprey Duel 81). Absent from vanilla `original/ammunition/`; `StrikeLowAlt` omitted.
3. **190 Imperial Gallon (864 L / ~700 kg) Combat Drop Tank (Aug 1982–1995):** Post-Falklands Phase 1 upgrade replacing 100 Imp gal combat tanks (800 NAS history). Absent from vanilla; `rn_tank_230_frs` (368 kg = 100 Imp gal) retained (`AUTHENTIC_FLAGGED`).
4. **Twin Sidewinder Launch Rail Adapter (4x AIM-9L/M, late 1982/1983–1995):** Post-Falklands Phase 1 upgrade deployed aboard HMS Illustrious / Invincible / Ark Royal (Osprey Duel 81; 800 NAS history). Absent 3D submodel mesh (`rn_frs1_irm_rail` is single-rail only); 2x AIM-9 retained (`AUTHENTIC_FLAGGED`).
5. **Royal Navy 2-inch (50.8 mm) 36-round RP Rocket Pod (1979–1995):** Carrier RADHAZ-safe rocket pod replacing Matra 155 68mm SNEB on Royal Navy carriers (Osprey Duel 81; SNEB RADHAZ history). Absent from vanilla; `fr_type155_sneb` intentionally not substituted.

Note on anti-radiation missiles & Paveway II:
- **No operational ARM/SEAD capability:** UK Parliamentary records explicitly distinguished Buccaneers carrying Martel from Sea Harriers armed with bombs, rockets, or P3T/Sea Eagle (Hansard 6 Apr 1978), while BAe ALARM was procured for the RAF Tornado GR.1/GR.4 (RAF Air Historical Branch) and never fielded operationally on the Sea Harrier FRS.1.
- **Paveway II (`rn_cp123`):** Parliament's Defence Committee confirmed that Sea Harriers could not self-designate laser-guided bombs and required another aircraft or ground FAC to lase targets (House of Commons Defence Committee 14th Report, 1999–2000). Buddy-lased `StrikePrecision` is omitted.

## Primary & Accredited Sources

1. UK Parliament Hansard, [24 October 1975: Research and Development Contracts](https://api.parliament.uk/historic-hansard/written-answers/1975/oct/24/research-and-development-contracts) (Active-radar Martel / Maritime Harrier anti-ship missile proposal -> P3T Sea Eagle)
2. UK Parliament Hansard, [6 April 1978: Helicopters / Fleet Air Arm Weapon Fits](https://api.parliament.uk/historic-hansard/written-answers/1978/apr/06/helicopters) (Buccaneer Martel vs. Sea Harrier bombs, rockets, P3T)
3. UK Parliament Hansard, [3 July 1981: Sea Eagle](https://api.parliament.uk/historic-hansard/written-answers/1981/jul/03/sea-eagle) (Sea Eagle approved for Royal Navy Sea Harrier)
4. UK Parliament Hansard, [17 May 1982: Falkland Islands](https://api.parliament.uk/historic-hansard/written-answers/1982/may/17/falkland-islands-1) (800 NAS Sea Harrier 1 May 1982 cluster bomb raid)
5. House of Commons Defence Committee, [Fourteenth Report (1999–2000)](https://publications.parliament.uk/pa/cm199900/cmselect/cmdfence/347/34714.htm) (Sea Harrier air-defence optimization and inability to self-designate LGBs)
6. RAF Air Historical Branch, [British Defence Policy and the Royal Air Force, May 1979–April 1988](https://www.raf.mod.uk/what-we-do/our-history/air-historical-branch/regional-studies-post-coldwar-narratives/british-defence-policy-and-the-royal-air-force-may1979-april1988/) (ALARM procurement for RAF Tornado GR.1)
7. Imperial War Museum, [BAe Sea Harrier FRS.1 ZA175 Operational Record](https://www.iwm.org.uk/collections/item/object/70000328) (801 NAS Falklands 1982: 1,000-lb bombs, AIM-9L, Lepus flares)
8. RAF Museum, [Air-to-Air Refuelling in the Falklands War](https://cms.rafmuseum.org.uk/blog/air-to-air-refuelling-in-the-falklands-war/) (809 NAS ski-jump trials rejecting 330-gal ferry tanks in favour of 100-gal combat tanks)
9. USNI Proceedings, [March 1985: Western European and NATO Navies](https://www.usni.org/magazines/proceedings/1985/march/western-european-and-nato-navies) and [March 1986: Western European and NATO Navies](https://www.usni.org/magazines/proceedings/1986/march/western-european-and-nato-navies) (Sea Harrier FRS.1 fleet orders and Sea Eagle clearance timeline)
10. Stockholm International Peace Research Institute (SIPRI), [SIPRI Yearbook 1986](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201986.pdf) (Sea Eagle deliveries for Royal Navy Sea Harriers)
11. Osprey Publishing, [Duel 81: Sea Harrier FRS 1 vs Mirage III/Dagger](https://ia801401.us.archive.org/20/items/od-081-sea-harrier-vs-mirage-iii/OD081_Sea_Harrier_vs_Mirage_III.pdf) (April 1982 dual AIM-9 rail trials on XZ440, 1 May 1982 800 NAS Port Stanley BL755 and 1,000-lb retarded/delay raids, RN 2-inch RP pods)
12. Bojan Dimitrijevic, [Operation Deliberate Force: Air War Over Bosnia and Herzegovina 1992–1995](https://ia601004.us.archive.org/19/items/dimitrijevic-bojan-operation-deliberate-force-air-war-over-bosnia-and-herzegovina-1992-1995.-no-08/Dimitrijevi%C4%87,%20Bojan%20-%20Operation%20Deliberate%20%20-%20Force%20Air%20War%20Over%20Bosnia%20and%20Herzegovina%201992-1995.%20no%2008.pdf) (801 NAS FRS.1 aboard HMS Ark Royal 1993–1995 armed with AIM-9M and centerline 1,000-lb bomb)
13. Forecast International, [BAe Harrier I Technical Profile](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=980) (5 pylons, 8,000-lb external stores, 4x AIM-9 or 2x Sea Eagle)
14. Naval-History.net, [Fleet Air Arm Falklands War 1982](https://www.naval-history.net/F20faa.htm)

## In-Game Verification

- **2026-12-28 (2026-12-28_session_8.html):** Visually verified in Sea Power Encyclopedia Unit Reference (Source: Historical Aircraft Loadouts, scene date 1985-05-09 07:30:42Z, 0 mod errors in log):
  - Default, Air to Air, Strike, Close Air Support (CAS), Empty, and Ferry all render cleanly with zero store clipping (3x `raf_bl755` mounted flush on Stn 1, 3, 5 with centerline BL755 nestled cleanly between ventral ADEN pods, `IRM_Rails` hidden on `CAS`, `usn_mk-82_snakeye` absent).
  - `DateBased_Sidewinder` verified via `AIM-9L*` hover tooltip displaying all three tiers: `AIM-9G`, `1982: AIM-9L`, `1993: AIM-9M`.
