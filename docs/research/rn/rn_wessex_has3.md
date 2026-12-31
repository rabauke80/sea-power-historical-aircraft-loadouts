# Research Dossier: `rn_wessex_has3` (Wessex HAS.3)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `rn_wessex_has3` (`original/aircraft/rn_wessex_has3.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/rn_wessex_has3_squadrons.ini` (`Default`: `ServiceDate=1958|1991`; Royal Navy County-class guided-missile destroyer flights and 737/814/829 NAS, operational June 1967–1983 including HMS Antrim's "Humphrey" in the 1982 Falklands War)
- **Modeled Variant:** Westland Wessex HAS.3 ("Camel") upgraded single-Napier Gazelle NGa.22 (1,600 shp) autonomous ASW helicopter fitted with dorsal radome housing AW.391 / ARI 5955 surface-search radar (`Sensor1=rn_ari_5955`), Type 194 dipping sonar (`Sensor2=rn_type194_dipping_sonar`), automatic flight control and Doppler navigation allowing simultaneous Hunter-Killer operations, no sonobuoy launcher/processor, and fuselage-side crutches for torpedoes, depth charges, or 110 Imp gal external drop tanks.
- **Mod Override File:** `mod/aircraft/rn_wessex_has3.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | `0,usn_mk44_air\|1974,usn_mk46_air` | `0,usn_mk44_air\|1974,usn_mk46_air` | `usn_mk44_air`: `- / 1959`; `usn_mk46_air`: `1967 / 1970` | Wessex HAS.3 entered RN service in June 1967 with Mk 44 torpedoes (The Helicopter Museum XM328; Dyndal 2009), upgrading to Mk 46 Mod 2 from 1974 (Hansard 17 Feb & 10 Apr 1972). Applied uniformly across `Default`, `ASW`, and `ASWLongRange` (fixing vanilla `ASWLongRange`'s hardcoded `usn_mk44_air`). |

## Hardpoint Mapping

Per The Helicopter Museum (Wessex HAS.3 XM328), GOV.UK HMS Antrim Flight Report of Proceedings (17 July 1982), and Dyndal (2009), Wessex HAS.3's uprated 1,600 shp Gazelle NGa.22 and dorsal AW.391 radar enabled autonomous single-aircraft Hunter-Killer operations carrying both Type 194 dipping sonar and weapons (2x torpedoes, 2x Mk 11 conventional depth charges, or an asymmetric 1x torpedo + 1x 110 Imp gal external drop tank long-range patrol fit). Wessex HAS.3 **did not carry sonobuoys or an acoustic sonobuoy processor** — vanilla `rn_wessex_has3.ini` erroneously gave `Default`, `ASW`, `ASWLongRange`, `ASWBomb`, and even `Ferry` 12x/4x `usn_ssq-47` active sonobuoys (`BUG-032`), and omitted `Fuel=` on both `ASWLongRange` (`1x 110 Imp gal` = `356 kg`) and `Ferry` (`2x 110 Imp gal` = `713 kg`). All ahistorical sonobuoys have been removed and exact external tank fuel masses restored.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/rn_wessex_has3.ini` |
|---|---|---|---|
| `Station1` | Port Fuselage Weapon / Tank Crutch | Left Torpedo Pylon | `DateBased_Torpedo`, `rn_dc_mk11\|MK54`, `Fueltank_left` (`ASWLongRange`, `Ferry`) |
| `Station2` | Starboard Fuselage Weapon / Tank Crutch | Right Torpedo Pylon | `DateBased_Torpedo`, `rn_dc_mk11\|MK54`, `Fueltank_right` (`Ferry`) |
| `Station3` | Unused (HAS.3 had no sonobuoys) | Center Fuselage | None (removed ahistorical `usn_ssq-47`) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=Torpedo_pylons,Fueltank_left,Fueltank_right`) | Clean (`SubModelsToHide=Torpedo_pylons,Fueltank_left,Fueltank_right`) | `HISTORICAL_VERIFIED` | Clean utility/deck-handling configuration with pylons and external drop tanks removed. |
| `Ferry` | - | Twin tanks + 6x `usn_ssq-47` (`Fuel=` omitted) | Twin external ferry tanks (`Fuel=713`, zero sonobuoys) | `HISTORICAL_VERIFIED` | Removed ahistorical `usn_ssq-47` sonobuoys and restored `Fuel=713` kg for 2x 98 Imp gal (445 L) external ferry tanks (`BUG-032`; Air Force Magazine Feb 1972). |
| `Default` | - | 2x `DateBased_Torpedo` + 12x `usn_ssq-47` | 2x `DateBased_Torpedo` (zero sonobuoys) | `HISTORICAL_VERIFIED` | Autonomous single-aircraft Hunter-Killer torpedo fit (`DateBased_Torpedo` 1974) retaining Type 195M dipping sonar + dorsal radar without ahistorical sonobuoys (Helicopter Museum XM328; Dyndal 2009). |
| `ASW` | - | 2x `DateBased_Torpedo` + 12x `usn_ssq-47` | 2x `DateBased_Torpedo` (zero sonobuoys) | `HISTORICAL_VERIFIED` | Standard County-class destroyer autonomous ASW torpedo loadout (`DateBased_Torpedo` 1974: Mk 44 -> Mk 46; Helicopter Museum XM328; Dyndal 2009). |
| `ASWLongRange` | - | 1x `usn_mk44_air` + 12x `usn_ssq-47` + left tank (`Fuel=` omitted) | 1x `DateBased_Torpedo` + left 98 Imp gal tank (`Fuel=356`, zero sonobuoys) | `HISTORICAL_VERIFIED` | Upgraded hardcoded `usn_mk44_air` to `DateBased_Torpedo` (`1974`), stripped ahistorical `usn_ssq-47`, and restored `Fuel=356` kg for the single port 98 Imp gal (445 L) drop tank (`BUG-032`). |
| `ASWBomb` | - | 2x `rn_dc_mk11\|MK54` + 12x `usn_ssq-47` | 2x `rn_dc_mk11\|MK54` (zero sonobuoys) | `HISTORICAL_VERIFIED` | Confirmed combat loadout: HMS Antrim's Wessex HAS.3 XP142 ("Humphrey") dropped 2x Mk 11 Mod 3 depth charges to cripple ARA Santa Fe on 25 April 1982 (HMS Antrim Flight ROP 1982). |
| `Transport` | - | Clean (`TransportCapacity=8`, `Transport_SensorsToRemove=2`, `AIRoleOverride=Transport,SAR`) | Clean (`TransportCapacity=8`, `Transport_SensorsToRemove=2`, `AIRoleOverride=Transport,SAR`) | `HISTORICAL_VERIFIED` | Confirmed operational 8-troop / SAR utility fit with dipping sonar removed while retaining dorsal search radar (HMS Antrim Flight ROP Annex G para 1). |

## Primary & Accredited Sources

1. GOV.UK Official Archive, [HMS Antrim Flight Report of Proceedings (17 July 1982)](https://assets.publishing.service.gov.uk/media/5a7498c340f0b61938c7ebd7/hms_antrim_enc2.pdf) (primary operational account confirming HMS Antrim's Wessex HAS.3 XP142 attacking ARA Santa Fe with 2x Mk 11 Mod 3 depth charges on 25 April 1982 and operating autonomously with radar and dipping sonar).
2. The Helicopter Museum, [Westland Wessex HAS.3 XM328](https://helimuseum.com/arrivals/wessex3xm328.html) (June 1967 RN service entry, 1,600 shp Gazelle NGa.22, dorsal AW.391 radar, Type 194 dipping sonar, autonomous Hunter-Killer capability, torpedoes and Mk 11 depth charges).
3. University of Glasgow PhD Thesis (G.L. Dyndal, 2009), [Maritime Air Power in the Cold War](https://theses.gla.ac.uk/1058/1/2009dyndalphd.pdf) (confirms Wessex HAS.3 autonomous radar + dipping sonar + torpedo/depth charge operations without sonobuoys).
4. Air Force Magazine / Jane's Supplement, [February 1972](https://www.airandspaceforces.com/app/uploads/2024/09/AFmag_1972_02.pdf) (Wessex twin 110 Imp gal external long-range ferry tank specifications).
5. UK Parliament Hansard, [Written Answers — Torpedoes (17 February 1972)](https://api.parliament.uk/historic-hansard/written-answers/1972/feb/17/torpedoes) & [Commons — Royal Navy (10 April 1972)](https://api.parliament.uk/historic-hansard/commons/1972/apr/10/royal-navy) (Royal Navy Mk 46 Mod 2 fleet introduction by 1974).

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 7 loadouts (`Empty`, `Ferry`, `Default`, `ASW`, `ASWLongRange`, `ASWBomb`, `Transport`) on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, zero ahistorical sonobuoys across every loadout, clean asymmetric `1 Mk-46 Mod 2` + single drop tank on `ASWLongRange`, clean twin external fuel tanks on `Ferry`, clean `Transport` and `Empty`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
