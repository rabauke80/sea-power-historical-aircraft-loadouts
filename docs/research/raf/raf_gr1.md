# Research Dossier: `raf_gr1` (GR.1)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `raf_gr1` (`original/aircraft/raf_gr1.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1969|1987` (`original/aircraft/raf_gr1_squadrons.ini`, 9 squadrons: Nos. 1, 3, 4, and 20 Squadrons RAF, plus generic camouflages; historically all surviving GR.1/GR.1As were converted to GR.3 standard by early 1975)
- **Modeled Variant:** Royal Air Force Hawker Siddeley Harrier GR.1 / GR.1A V/STOL close air support and tactical reconnaissance aircraft (entered RAF service 1 April 1969 with Harrier Conversion Unit / No. 233 OCU and No. 1 Squadron at RAF Wittering, followed by Nos. 4, 20, and 3 Squadrons at RAF Wildenrath, Germany). Baseline matches real early GR.1 configuration: twin ventral 30 mm ADEN Mk.4 gun pods (`130` rounds each = `260` total `rn_cal_30mm`), Ferranti FE541 INAS nav/attack system, **no** RWR, **no** chaff/flare dispensers, and **no** AIM-9 Sidewinder capability.
- **Mod Override File:** `mod/aircraft/raf_gr1.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `LoadoutDate_CAS` | None (ungated from 1969) | `1972` | `raf_bl755`: - / 1972; `fr_type155_sneb`: - / - | RAF Historical Society Journal 45 confirms Hunting BL755 entered RAF service in 1972–1973 (matching vanilla `raf_bl755` `FOCDate=1972`). Gating `CAS` (`2x SNEB + 1x BL755 + 2x tank`) to `1972` prevents anachronistic BL755 carriage during 1969–1971, while new ungated `CASLight` (`2x SNEB + 2x tank`) provides the historical 1969–1971 RAF Germany CAS configuration. |

## Hardpoint Mapping

The Harrier GR.1 carried five external stores stations (two wing pylons per side plus centerline) alongside twin ventral 30 mm ADEN gun pods (130 rounds per pod, verified across the shared Harrier I airframe in NAVAIR 01-AV8A-75). Inboard Stations 2 and 4 were plumbed for 100 Imp gal (120 US gal / `368 kg`) combat drop tanks (`usaf_tank_230_av-8a`) or 330 Imp gal ferry tanks (absent in vanilla). In Short Take-Off (STO) mode, RAF Harrier GR.1s were cleared to carry up to five 1,000-lb HE MC bombs across all five pylons (USNI Naval History Dec 2009). Vanilla `raf_gr1.ini` contained a copy-paste defect (`BUG-018`) defining `LAU-10Positions=0,-0.0015,0.0009` instead of `SNEBPositions=0,-0.0015,0.0009`, leaving `fr_type155_sneb|SNEB` referencing an undefined rack tag; fixed in `mod/aircraft/raf_gr1.ini` to match `raf_gr3.ini`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/raf_gr1.ini` |
|---|---|---|---|
| `Station1` | Port Outboard Pylon | Left Wing Station Outer | `rn_mk13_1000lb\|MK83`, `fr_type155_sneb\|SNEB` |
| `Station2` | Port Inboard Pylon (wet) | Left Wing Station Inner | `usaf_tank_230_av-8a\|Fueltank`, `rn_mk13_1000lb\|MK83` |
| `Station3` | Centerline Pylon | Centerline Station | `rn_mk13_1000lb\|MK83`, `raf_bl755\|Rockeye` |
| `Station4` | Starboard Inboard Pylon (wet) | Right Wing Station Inner | `usaf_tank_230_av-8a\|Fueltank`, `rn_mk13_1000lb\|MK83` |
| `Station5` | Starboard Outboard Pylon | Right Wing Station Outer | `rn_mk13_1000lb\|MK83`, `fr_type155_sneb\|SNEB` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Clean airframe with twin 30 mm ADEN gun pods (130 rpg each); meets Sea Power clean `Empty` contract. |
| `Ferry` | - | 2x `usaf_tank_230_av-8a\|Fueltank` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Twin 100 Imp gal (`368 kg`) combat drop tanks on wet inboard Stations 2 and 4. Larger 330 Imp gal RAF ferry tanks are absent in vanilla v0.9.3 and logged in `docs/ASSET_GAPS.md`. |
| `Default` | - | 3x `rn_mk13_1000lb\|MK83` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Standard British 1,000-lb HE MC Mk.13/18 free-fall bomb load on Stations 1, 3, and 5 per RAF Historical Society Journal 35A. |
| `AntiShip` | - | 2x `fr_type155_sneb\|SNEB` + 2x `rn_mk13_1000lb\|MK83` (`SubModelsToHide=IRM_Rails`) | Unchanged stores; fixed `[WeaponSystem1]` `SNEBPositions=0,-0.0015,0.0009` | `HISTORICAL_VERIFIED` | Fixed vanilla `BUG-018` (`LAU-10Positions` -> `SNEBPositions`). Mixed 1,000-lb inboard + Matra 155 68 mm SNEB outboard was an operational RAF Harrier wing fit, and RAF Historical Society Journal 45 (p. 106) explicitly documents RAF SNEB and 1,000-lb employment against Soviet Komar FPBs. |
| `Strike` | - | 3x `rn_mk13_1000lb\|MK83` + 2x `usaf_tank_230_av-8a\|Fueltank` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Standard range-extended RAF Harrier strike fit: 3x 1,000-lb HE MC bombs (Stn 1, 3, 5) + 2x 100 Imp gal drop tanks (Stn 2, 4). |
| `StrikeLowAlt` | - | 3x `usn_mk-82_snakeye` + 2x `usaf_tank_230_av-8a\|Fueltank` | **Removed** | `HISTORICAL_VERIFIED` | Removed ahistorical US Navy 500-lb Mk-82 Snakeye bomb never operated by RAF Harriers. RAF low-level retarded bombing used British 1,000-lb HE MC bombs with No. 117 parachute-retarded tails, which are absent in vanilla v0.9.3 and logged in `docs/ASSET_GAPS.md` (matching `rn_frs1`). Zero mission contracts broken. |
| `StrikeHeavy` | - | 5x `rn_mk13_1000lb\|MK83` (`SubModelsToHide=IRM_Rails`) | Unchanged | `HISTORICAL_VERIFIED` | Maximum 5x 1,000-lb STO bomb load across Stations 1–5 verified by USNI Naval History (Dec 2009). |
| `SEAD` | - | 2x `raf_bl755\|Rockeye` + 2x `usaf_tank_230_av-8a\|Fueltank` *(missing `SubModelsToHide=IRM_Rails`)* | **Removed** | `HISTORICAL_VERIFIED` | Removed ahistorical SEAD loadout (which also carried vanilla `BUG-017` missing `IRM_Rails` hide). RAF Harrier GR.1 had no operational ARM/SEAD mission; BL755 anti-armour employment belongs under `CAS` (consistent with `rn_frs1`). Zero mission contracts broken. |
| `CAS` | 1972 | 2x `fr_type155_sneb\|SNEB` + 2x `usaf_tank_230_av-8a\|Fueltank` + 1x `raf_bl755\|Rockeye` (`SubModelsToHide=IRM_Rails`) | Added `LoadoutDate_CAS=1972`; fixed `[WeaponSystem1]` `SNEBPositions=0,-0.0015,0.0009` | `HISTORICAL_VERIFIED` | Verified 1972–1975 RAF Germany close air support weapons (Matra 155 68 mm SNEB pods + Hunting BL755 cluster bomb + 100 Imp gal tanks) per RAF Historical Society Journals 35A and 45, date-gated to `raf_bl755` `FOCDate=1972`. |
| `CASLight` | - | *(Not in vanilla)* | **Added:** 2x `fr_type155_sneb\|SNEB` (Stn 1, 5) + 2x `usaf_tank_230_av-8a\|Fueltank` (Stn 2, 4); `SubModelsToHide=IRM_Rails` | `HISTORICAL_VERIFIED` | Provides the historical 1969–1971 pre-BL755 RAF Germany Harrier GR.1 CAS configuration using Matra Type 155 68 mm SNEB rocket pods (the GR.1's primary anti-armour store prior to BL755 per RAF Historical Society Journals 35A and 45) plus twin 100 Imp gal tanks. |

## Primary & Accredited Sources

1. Royal Air Force Historical Society, [Journal 35A: The RAF Harrier Story](https://www.rafmuseum.org.uk/documents/Research/RAF-Historical-Society-Journals/Journal-35A-Seminar-the-RAF-Harrier-Story.pdf) (1969 RAF GR.1 entry with No. 1 Sqn and RAF Germany Nos. 4, 20, and 3 Sqns; conversion of all surviving GR.1/GR.1As to GR.3 standard by early 1975; SNEB 68 mm, BL755, and 1,000-lb bomb CAS/strike employment)
2. Royal Air Force Historical Society, [Journal 45: Conventional Weapons](https://www.rafmuseum.org.uk/documents/Research/RAF-Historical-Society-Journals/Journal_45_Seminar_conventional_weapons.pdf) (Matra 155 68 mm SNEB rockets as pre-BL755 anti-armour weapon, BL755 RAF entry 1972–1973, and p. 106 Cold War RAF SNEB/BL755/1,000-lb effectiveness table including Soviet Komar FPBs)
3. U.S. Naval Institute, [Naval History Magazine (December 2009): Historic Aircraft — Harrier](https://www.usni.org/magazines/naval-history-magazine/2009/december/historic-aircraft) (RAF Harrier GR.1 5x 1,000-lb STO payload and early operational profile)
4. Naval Air Systems Command, [NAVAIR 01-AV8A-75: Airborne Weapons/Stores Loading Manual — AV-8A (1972/1973)](https://archive.org/details/NAVAIR01AV8A75) (shared Harrier I twin 30 mm ADEN 130-round gun pods and 100 Imp gal / 120 US gal inboard combat drop tanks)
5. Forecast International, [BAe Harrier I Archived Market Intelligence Report](https://www.forecastinternational.com/archive/disp_pdf.cfm?ARC_ID=980) (Harrier GR.1/GR.1A/GR.3 production, conversion timeline, and weapon clearances)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 8 loadouts (`Empty`, `Ferry`, `Default`, `AntiShip`, `Strike`, `StrikeHeavy`, `CAS`, `CASLight`) plus `LoadoutDate_CAS=1972` tooltip on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, `260` 30 mm rounds, zero countermeasures, flush `SNEBPositions` pylon fit across `AntiShip`/`CAS`/`CASLight` (`BUG-018` fixed) with `IRM_Rails` cleanly hidden on every loadout, verified `BUG-019` (`871 l. Droptank` label on `Ferry`), and confirmed zero mod or aircraft errors/warnings in `Player.log`.
