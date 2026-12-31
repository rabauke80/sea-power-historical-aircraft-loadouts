# Research Dossier: `rn_sea_king_has5` (Sea King HAS.5)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `rn_sea_king_has5` (`original/aircraft/rn_sea_king_has5.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/rn_sea_king_has5_squadrons.ini` (`Default`: `ServiceDate=1970`; Royal Navy Fleet Air Arm ASW squadrons 814, 820, 824, 826 NAS covering the Sea King HAS.1/2/5 era, with HAS.5 entering operational service in June 1981)
- **Modeled Variant:** Westland Sea King HAS.5 autonomous carrier-borne ASW helicopter powered by twin Rolls-Royce Gnome H.1400-1 turboshafts, equipped with Plessey Type 195M dipping sonar, MEL Sea Searcher surface-search radar (modeled via `ARI_5955`), Racal MIR-2 Orange Crop ESM/RWR, GEC Avionics AQS-902 LAPADS acoustic processor for Jezebel passive and active sonobuoys, 30x chaff dispenser (`WeaponSystem2`), and no external drop tanks.
- **Mod Override File:** `mod/aircraft/rn_sea_king_has5.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | `0,usn_mk44_air\|1974,usn_mk46_air` | `0,usn_mk44_air\|1974,usn_mk46_air` | `usn_mk44_air`: `- / 1959`; `usn_mk46_air`: `1967 / 1970` | Royal Navy procured US Mk 46 Mod 2 in 1972 for fleet entry by 1974 (Hansard 17 Feb & 10 Apr 1972) and pursued Marconi Sting Ray rather than US Mk 46 Mod 5 NEARTIP (Hansard 29 Jan 1981). Sting Ray (1982–1983+) is logged in `docs/ASSET_GAPS.md`. |
| `DateBased_Buoy1` | None (hardcoded `usn_ssq-47` / `usn_ssq-41`) | `0,usn_ssq-41\|1981,usn_ssq-53` | `usn_ssq-41`: `- / 1965`; `usn_ssq-53`: `1972 / 1980` | Sea King HAS.5 entered RN service in 1981 with GEC AQS-902 LAPADS processing Jezebel LOFAR (`usn_ssq-41`) and DIFAR (`usn_ssq-53`) passive sonobuoys (Forecast International Sea King & AQS-902 LAPADS reports). |
| `DateBased_Buoy2` | None (hardcoded `usn_ssq-47`) | `0,usn_ssq-47\|1982,usn_ssq-62` | `usn_ssq-47`: `- / 1968`; `usn_ssq-62`: `1980 / 1983` | Active range-only (`usn_ssq-47`) transitioning to active command-activated DICASS/CAMBS localization (`usn_ssq-62`) for 1982+ LAPADS employment. |

## Hardpoint Mapping

Per Forecast International (Oct 1999), Forces News, and Sea Power Centre Australia specifications, Westland Sea King HAS.5 had a basic empty weight of 5,896–6,373 kg (vanilla `EmptyMass=5382`), MTOW of 9,526 kg (21,000 lb), standard internal fuel of 3,636 L (~2,900 kg; vanilla `MaxFuel=1214`, `MaxRange=542` nm), and crew of 4. Unlike the USN SH-3H (where aft fuselage brackets carried AN/ALE-37 chaff pods), Westland Sea King HAS.1/2/5 carried up to **4x lightweight ASW torpedoes** (Mk 44, Mk 46, or Sting Ray) or **4x Mk 11 conventional depth charges** on two forward sponson-brace pylons (`Station1`/`Station2`) and two rear fuselage pylons (`Station4`/`Station5`). The internal cabin sonobuoy chute (`Station3`/`Station8`) held 12 buoys cleanly partitioned across the 12 existing `y=0` floor coordinates into 8 passive (`Sonobuoys`) and 4 active (`SonobuoysActive`), correcting vanilla's ahistorical 12x active-only `usn_ssq-47` allocation. Sea King HAS.5 had no external drop tanks (`Ferry` remains absent).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/rn_sea_king_has5.ini` |
|---|---|---|---|
| `Station1` | Port Forward Weapon Carrier | Stub Wing Left | `DateBased_Torpedo\|MK46`, `rn_dc_mk11\|MK46` |
| `Station2` | Starboard Forward Weapon Carrier | Stub Wing Right | `DateBased_Torpedo\|MK46`, `rn_dc_mk11\|MK46` |
| `Station3` | Internal Cabin Chute (Passive) | Center Fuselage (8 tubes) | `DateBased_Buoy1\|Sonobuoys`, `DateBased_Buoy1\|SonobuoysActive` |
| `Station4` | Port Aft Weapon Carrier | Rear Fuselage Left | `DateBased_Torpedo\|MK46` (`ASWKiller`) |
| `Station5` | Starboard Aft Weapon Carrier | Rear Fuselage Right | `DateBased_Torpedo\|MK46` (`ASWKiller`) |
| `Station6` | Unused (non-historical comment) | Rear Fuselage Left | None |
| `Station7` | Unused (non-historical comment) | Rear Fuselage Right | None |
| `Station8` | Internal Cabin Chute (Active) | Center Fuselage (4 tubes) | `DateBased_Buoy2\|SonobuoysActive` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Clean | `HISTORICAL_VERIFIED` | Clean utility/deck-handling configuration; Sea King HAS.5 had no external drop tanks (`Ferry` absent). |
| `Default` | - | 2x `DateBased_Torpedo` + 12x `usn_ssq-47` | 2x `DateBased_Torpedo` + 8x `DateBased_Buoy1` + 4x `DateBased_Buoy2` | `HISTORICAL_VERIFIED` | Standard autonomous HAS.5 ASW patrol combining dipping sonar, 2x torpedoes (`DateBased_Torpedo` 1974), and 12 mixed passive/active LAPADS sonobuoys (`DateBased_Buoy1` 1981, `DateBased_Buoy2` 1982; Forecast International Sea King; Helicopter Museum). |
| `ASW` | - | 2x `DateBased_Torpedo` + 12x `usn_ssq-47` | 2x `DateBased_Torpedo` + 8x `DateBased_Buoy1` + 4x `DateBased_Buoy2` | `HISTORICAL_VERIFIED` | Matches `Default` autonomous Sea King HAS.5 LAPADS/Jezebel ASW doctrine (corrects vanilla's zero-passive active-only buoy error). |
| `ASWBomb` | - | 2x `rn_dc_mk11` + 12x `usn_ssq-47` | 2x `rn_dc_mk11` + 8x `DateBased_Buoy1` + 4x `DateBased_Buoy2` | `HISTORICAL_VERIFIED` | Conventional depth charge patrol (`2x Mk 11 DC`, 272 kg) paired with 8 passive + 4 active LAPADS buoys (`DateBased_Buoy1` 1981, `DateBased_Buoy2` 1982; Forces News). |
| `ASWKiller` | - | 4x `DateBased_Torpedo` + 12x `usn_ssq-47` | 4x `DateBased_Torpedo` | `HISTORICAL_VERIFIED` | Maximum 4-torpedo (`920 kg` for 4x Mk 46 via `DateBased_Torpedo` 1974) weapon-heavy killer fit confirmed for Westland Sea King; sonobuoys dropped to preserve fuel margin within 9,526 kg MTOW (Forces News). |
| `ASWHunter` | - | 12x `usn_ssq-41` | 8x `DateBased_Buoy1` + 4x `DateBased_Buoy2` | `HISTORICAL_VERIFIED` | Unarmed dedicated LAPADS sonobuoy barrier / dipping-sonar hunter with 8 passive Jezebel/DIFAR + 4 active localization buoys (`DateBased_Buoy1` 1981, `DateBased_Buoy2` 1982; Forecast International AQS-902). |
| `ASWHunterLight` | - | 4x `usn_ssq-41` | 4x `DateBased_Buoy1` | `HISTORICAL_VERIFIED` | Light passive sonobuoy / dipping-sonar endurance patrol upgrading from LOFAR (`usn_ssq-41`) to DIFAR (`usn_ssq-53`) on HAS.5 introduction in 1981 (`DateBased_Buoy1`). |

## Primary & Accredited Sources

1. Forecast International, [Westland Sea King / Commando Report (October 1999)](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=1053) (5,896 kg basic weight, 9,526 kg MTOW, 3,636 L internal fuel, HAS.5 Jezebel passive sonobuoys, GEC Avionics AQS-902 LAPADS, Racal MIR-2 ESM, MEL Sea Searcher radar).
2. Forecast International, [Marconi / GEC Avionics AQS-902 LAPADS Report](https://www.forecastinternational.com/archive/disp_old_pdf.cfm?ARC_ID=389) (Sea King HAS.5 acoustic sonobuoy processor capabilities for passive Jezebel/DIFAR and active localization buoys).
3. The Helicopter Museum, [Westland Sea King HAS Mk 5 / Mk 6](https://www.helimuseum.com/heli.php?ident=seaking) (HAS.5 1981 service entry, MEL Sea Searcher radar, AQS-902 LAPADS, sonobuoy suite).
4. Forces News, [The Sea King: The Anti-Submarine Warfare Helicopter That Gave Nearly 50 Years of Service](https://www.forcesnews.com/explainers/sea-king-anti-submarine-warfare-helicopter-gave-nearly-50-years-service) (up to 4x Mk 44/Mk 46/Sting Ray torpedoes or 4x Mk 11 depth charges).
5. UK Parliament Hansard, [Written Answers — The Sting Ray Anti-Submarine Torpedo (14 November 1979)](https://api.parliament.uk/historic-hansard/written-answers/1979/nov/14/the-sting-ray-anti-submarine-torpedo) (Royal Navy lightweight ASW torpedo transition on Sea King and Lynx from Mk 44/Mk 46 to Sting Ray).
6. UK Parliament Hansard, [Commons — Public Accounts (29 January 1981)](https://api.parliament.uk/historic-hansard/commons/1981/jan/29/public-accounts) & [Written Answers — Torpedoes (17 February 1972)](https://api.parliament.uk/historic-hansard/written-answers/1972/feb/17/torpedoes) (RN Mk 46 Mod 2 procurement and UK Sting Ray choice over US Mk 46 NEARTIP).

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 7 loadouts (`Empty`, `Default`, `ASW`, `ASWKiller`, `ASWHunter`, `ASWHunterLight`, `ASWBomb`) plus all 3 `DateBased_*` tooltips on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, `DateBased_Torpedo` (`Mk-44` / `1974: Mk-46 Mod 2`), `DateBased_Buoy1` (`AN/SSQ-41` / `1981: AN/SSQ-53`), and `DateBased_Buoy2` (`AN/SSQ-47` / `1982: AN/SSQ-62`), 12 aft belly sonobuoy tubes populated on 8+4 loadouts and 4 tubes on `ASWHunterLight`, clean 4x torpedo fit on `ASWKiller`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
