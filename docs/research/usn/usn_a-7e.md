# Research Dossier: `usn_a-7e` (LTV A-7E Corsair II)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usn_a-7e` (`original/aircraft/usn_a-7e.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1969|1991` (`original/aircraft/usn_a-7e_squadrons.ini`)
- **Modeled Variant:** LTV A-7E Corsair II (`AN/APQ-126` radar, `AN/ASN-91` tactical computer / NWDS, internal `M61A1` 20mm Vulcan cannon with 1,000 rounds, 25 chaff), covering fleet service from 1969 introduction through U.S. Navy retirement in May 1991 after Operation Desert Storm.
- **Mod Override File:** `mod/aircraft/usn_a-7e.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usn_aim-9d\|1971,usn_aim-9g\|1974,usn_aim-9h\|1980,usn_aim-9l\|1986,usn_aim-9m` | **Unchanged** | `usn_aim-9d`: 1965 / 1969; `usn_aim-9g`: 1969 / 1972; `usn_aim-9h`: 1972 / 1974; `usn_aim-9l`: 1978 / 1982; `usn_aim-9m`: 1981 / 1986 | Every transition year falls inside vanilla `IOCDate`–`FOCDate` windows and reflects light attack (VA) squadron fielding behind front-line VF fighters: `AIM-9D` active at 1969 entry, `AIM-9G` (1970–1972 production) by 1971, `AIM-9H` (1972–1974 production; service 1973) by 1974 FOC, `AIM-9L` by 1980, and `AIM-9M` (Navy deliveries from 1983, with VA-72 A-7Es still carrying `AIM-9L` off Libya in April 1986) by 1986 FOC (NWC China Lake ADA238425; CBO; U.S. Navy AIM-9 Fact File). |
| `LoadoutDate_StrikePrecision` | Unset (available from 1969) | **`1975`** | `usn_walleye2`: - / 1975; `usn_pod_aww-9`: - / - | Unlinked `Mk 5` Walleye II entered Navy fleet service in January 1974 without a datalink pod; the Extended Range Data Link `Mk 23` Walleye II ER/DL paired with the `AN/AWW-9` datalink pod entered initial production and fleet service in 1975 (NAVEDTRA 14313; Designation-Systems AGM-62). |
| `LoadoutDate_SEADAdvanced` | `1988` | **`1984`** | `usn_agm-88a`: 1983 / 1986 | `AGM-88A` HARM achieved IOC on the A-7E with VA-46 in November 1983 (Navy HARM NTSP; VA-46 Command History 1988) and began carrier deployments in early 1984 with VA-146 (USS Kitty Hawk, January 1984) and VA-46 (USS America, April 1984; USNI Proceedings May 1985), followed by first fleet live launch on 24 January 1985 (VA-83) and combat debut off Libya in March–April 1986 (NHHC Part 11; NHHC DANAS Vol. 1). Vanilla `1988` was 4 years late and conflicted with vanilla scenario `Action in the Gulf of Sidra 1986.ini`. |

## Hardpoint Mapping

Per NAVAIR 00-110AA7-4 Standard Aircraft Characteristics (April 1972), the A-7E has 6 wing pylons (4x 3,500 lb outer/center, 2x 2,500 lb inboard; wet pylons on real Stations 1, 3, 6, and 8) plus 2 fuselage cheek LAU-7/A Sidewinder stations (real Stations 4 and 5, 360 lb each). Empty weight is 18,546 lb, internal JP-5 fuel is 1,476 gal (~10,037 lb), maximum normal takeoff weight is 37,279 lb (42,000 lb overload), and maximum carrier landing weight is 25,300 lb.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usn_a-7e.ini` |
|---|---|---|---|
| `Station1` | Station 4 | Left Fuselage Cheek (`LAU-7/A`) | `DateBased_Sidewinder` (`AIM-9D/G/H/L/M`) |
| `Station2` | Station 5 | Right Fuselage Cheek (`LAU-7/A`) | `DateBased_Sidewinder` (`AIM-9D/G/H/L/M`) |
| `Station3` | Station 3 | Left Wing Inboard (Wet, 2,500 lb) | `FT` (300-gal Aero 1D tank), `SingleMK82`, `Rocket` (`Mk-20 Rockeye`) |
| `Station4` | Station 2 | Left Wing Center (Dry, 3,500 lb) | `SingleMK82`, `TER_L`, `LAU-118` (`AGM-45`/`AGM-88A`), `walleye2`, `Rocket` (`Mk-20 Rockeye`) |
| `Station5` | Station 1 | Left Wing Outboard (Wet, 3,500 lb) | `FT` (300-gal Aero 1D tank), `TER`, `TER_L`, `ZuniTER_L`, `Rocket` (`Mk-20 Rockeye`) |
| `Station6` | Station 6 | Right Wing Inboard (Wet, 2,500 lb) | `FT` (300-gal Aero 1D tank), `SingleMK82`, `Rocket` (`Mk-20 Rockeye`) |
| `Station7` | Station 7 | Right Wing Center (Dry, 3,500 lb) | `SingleMK82`, `TER_R`, `LAU-118` (`AGM-45`/`AGM-88A`), `walleye2`, `Rocket` (`Mk-20 Rockeye`) |
| `Station8` | Station 8 | Right Wing Outboard (Wet, 3,500 lb) | `FT` (300-gal Aero 1D tank), `TER`, `TER_R`, `ZuniTER_R`, `AWW_9` (`AN/AWW-9` pod), `Rocket` (`Mk-20 Rockeye`) |

Note on vanilla submodels: Sea Power reuses the `LAU-118` rail submodel for `AGM-45` Shrike (real A-7Es used `LAU-34/A` / `AERO 5A-1` rails; no dedicated Shrike rail mesh exists in vanilla) and `usn_tank_300_a-6` for the standard 300-gal `Aero 1D` external tank shared across USN A-4, A-6, and A-7 aircraft.

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (1,000 rds 20mm M61A1, 25 chaff) | Unchanged | `HISTORICAL_VERIFIED` | Standard clean configuration; matches 1,000-round maximum M61A1 magazine in NAVAIR 00-110AA7-4. |
| `Ferry` | - | 4x 300-gal Aero 1D drop tanks (real Stns 1, 3, 6, 8) | Unchanged | `HISTORICAL_VERIFIED` | Authorized four-tank ferry configuration across all four wet wing stations (NAVAIR 00-110AA7-4). |
| `Default` | - | 2x `DateBased_Sidewinder` (cheeks) + 4x single Mk-82 (Stns 2, 3, 6, 7) + 6x Mk-82 on outer TERs (Stns 1, 8) | Unchanged | `HISTORICAL_VERIFIED` | Hidden fallback mirroring `Strike`; 10x Mk-82 carrier-recoverable strike load within weight limits (NAVAIR 00-110AA7-4). |
| `Strike` | - | 2x `DateBased_Sidewinder` (cheeks) + 10x Mk-82 (4x single on Stns 2, 3, 6, 7 + 2x TER3 on Stns 1, 8) | Unchanged | `HISTORICAL_VERIFIED` | Standard conventional interdiction load pairing 10x Mk-82 with 1,476-gal internal fuel (NAVAIR 00-110AA7-4). |
| `StrikeLongRange` | - | 2x `DateBased_Sidewinder` (cheeks) + 2x 300-gal tanks (Stns 3, 6) + 8x Mk-82 slant-loaded on 4x TER (`TER_L`/`TER_R`, Stns 1, 2, 7, 8) | Unchanged | `HISTORICAL_VERIFIED` | Standard long-range interdiction fit using inboard wet pylons for tanks and 2-per-TER slant-loaded Mk-82s (VA-72 Command History 1991). |
| `StrikePrecision` | 1975 | 2x `DateBased_Sidewinder` (cheeks) + 2x `usn_walleye2` (Stns 2, 7) + 1x `usn_pod_aww-9` (Stn 8); **no date gate** | **Added `LoadoutDate_StrikePrecision=1975`**; stores unchanged | `HISTORICAL_VERIFIED` | Authorized A-7E Walleye II ER/DL + `AN/AWW-9` configuration on 3,500-lb pylons; date gate prevents pre-1975 ER/DL anachronism (NAVEDTRA 14313; Designation-Systems AGM-62). |
| `SEAD` | - | 2x `DateBased_Sidewinder` (cheeks) + 2x `usn_agm-45` (Stns 2, 7) + 6x Mk-20 Rockeye (Stns 3, 6 single + Stns 1, 8 `TER_L`/`TER_R`) | Unchanged | `HISTORICAL_VERIFIED` | Standard Iron Hand Shrike + Rockeye suppression fit on authorized pylons (Air Power History Summer 2019). |
| `SEADLongRange` | - | 2x `DateBased_Sidewinder` (cheeks) + 2x 300-gal tanks (Stns 3, 6) + 2x `usn_agm-45` (Stns 2, 7) + 2x Mk-20 Rockeye (Stns 1, 8) | Unchanged | `HISTORICAL_VERIFIED` | Extended-range Shrike + Rockeye suppression load using inboard wet stations for tanks (NAVAIR 00-110AA7-4). |
| `SEADAdvanced` | 1984 | 2x `DateBased_Sidewinder` (cheeks) + 2x 300-gal tanks (Stns 3, 6) + 2x `usn_agm-88a` (Stns 2, 7) + 2x Mk-20 Rockeye (Stns 1, 8); **`LoadoutDate_SEADAdvanced=1988`** | **Changed `LoadoutDate_SEADAdvanced=1988` to `1984`**; stores unchanged | `HISTORICAL_VERIFIED` | Aligns A-7E HARM availability with first deployed carrier cruises by VA-146 and VA-46 in 1984 following Nov 1983 IOC, enabling 1984–1986 scenarios including Gulf of Sidra 1986 (VA-46 Command History 1988; USNI Proceedings May 1985; NHHC Part 11). |
| `CAS` | - | 2x `DateBased_Sidewinder` (cheeks) + 4x Mk-20 Rockeye (Stns 2, 3, 6, 7) + 4x `usn_lau-10a` Zuni pods (`ZuniTER_L`/`ZuniTER_R`, Stns 1, 8) | Unchanged | `HISTORICAL_VERIFIED` | Authorized anti-armor / close air support load pairing Rockeye clusters with 16x 5-inch Zuni rockets on outer TERs (NAVAIR 00-110AA7-4). |

## Primary & Accredited Sources

1. Naval Air Systems Command, [NAVAIR 00-110AA7-4: Standard Aircraft Characteristics — A-7E Corsair II (April 1972)](https://www.generalstaff.org/CDA/Air/A-7/A-7E_Corsair_II_SAC_APR-1972.pdf) (hardpoint ratings, wet stations 1/3/6/8, M61A1 1,000-round max capacity, weight limits, store combinations)
2. SECNAV FOIA Reading Room, [VA-46 Command History 1988](https://www.secnav.navy.mil/foia/readingroom/CaseFiles/NHHC%20-%20Command%20Operation%20Reports/ATTACK%20SQUADRON%2046/VA_46_CHR_1988.pdf) (November 1983 A-7E AGM-88A HARM IOC, February 1984 USS America embarkation, 1986 Libya HARM combat operations)
3. U.S. Naval Institute Proceedings (May 1985), [U.S. Naval Operations in 1984](https://www.usni.org/magazines/proceedings/1985/may/us-naval-operations-1984) (24 April 1984 VA-46 Sixth Fleet deployment aboard USS America carrying AGM-88 HARM)
4. U.S. Navy, [N88-NTSP-A-50-8101B/D: Navy Training System Plan for the AGM-88 HARM](https://man.fas.org/dod-101/sys/smart/docs/ntsp-Agm-88-harm.pdf) (AGM-88A FY83 / October 1983 IOC on A-7E)
5. Naval History and Heritage Command (NHHC), [United States Naval Aviation 1910–1995, Part 11 (1981–1990)](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/pdf/part11.pdf) (24 January 1985 VA-83 first fleet live HARM launch; March–April 1986 Libya HARM combat debut)
6. NHHC, [Dictionary of American Naval Aviation Squadrons Vol. 1, VA-42–52](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/dictionary-of-american-naval-aviation-squadrons-volume-1/pdfs/va-42-52.pdf) (VA-46 A-7E HARM history and Operation El Dorado Canyon)
7. SECNAV FOIA Reading Room, [VA-72 Command History 1991](https://www.secnav.navy.mil/foia/readingroom/CaseFiles/NHHC%20-%20Command%20Operation%20Reports/ATTACK%20SQUADRON%2072/VA_72_CHR_1991.pdf) (A-7E combat Mk-82, HARM, Walleye, and Rockeye employment)
8. U.S. Navy, [NAVEDTRA 14313: Aviation Ordnanceman, Chapter 3 — Guided Missiles and Walleye](https://www.globalsecurity.org/military/library/policy/navy/nrtc/14313_ch3.pdf) (Walleye II ER/DL Mk 23 and AN/AWW-9 datalink pod)
9. Designation-Systems.net, [Martin Marietta AGM-62 Walleye](https://www.designation-systems.net/dusrm/m-62.html) (1974 Mk 5 fleet service; 1975 Mk 23 Walleye II ER/DL + AN/AWW-9 production and service entry)
10. Naval Weapons Center China Lake (DTIC ADA238425), [China Lake Products in the Fleet, 1944–1989](https://apps.dtic.mil/sti/tr/pdf/ADA238425.pdf) (AIM-9D/G/H/L/M IOC and fleet release milestones)
11. U.S. Navy, [AIM-9X Sidewinder Missile Fact File](https://www.navy.mil/Resources/Fact-Files/Display-FactFiles/Article/2168989/aim-9x-sidewinder-missile/) (AIM-9L and AIM-9M Navy delivery history)
12. Congressional Budget Office, [Air Intercept Missiles](https://www.cbo.gov/sites/default/files/cbofiles/ftpdocs/51xx/doc5103/doc20-entire.pdf) (AIM-9G/H/L/M production timeline)
13. Air Force Historical Foundation (Summer 2019), [Air Power History](https://www.afhistory.org/airpowerhistory/Air_Power_History_2019_summer.pdf) (A-7E Iron Hand AGM-45 Shrike and Mk-20 Rockeye employment)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-29.
- **Visual & Session Log Check:** Verified in Sea Power v0.9.3 Unit Reference on 2026-12-29 (`2026-12-29_session_2.html`, 0 mod or loadout errors/warnings; only pre-existing vanilla base-asset warnings for `usn_a-7e_canopyglass`/`usn_a-7e_crew` mesh names and `[FlightModel]BankAngleCurve`) across all 10 views (`Default`, `Strike`, `StrikeLongRange`, `StrikePrecision`, `SEAD`, `SEADLongRange`, `SEADAdvanced`, `CAS`, `Empty`, `Ferry`) plus the `AIM-9L*` timeline tooltip at mission date `1985-05-09`: `Source: Historical Aircraft Loadouts` active, `Strike Precision(1975)` and `SEAD Advanced(1984)` date gates live in the loadout dropdown, `AIM-9D/G/H/L/M` transitions confirmed (`0`/`1971`/`1974`/`1980`/`1986`), fuselage cheek `AIM-9L` mounts and underwing `LAU-118`/TER/tank fits aligned cleanly, and `Empty` hides all 8 rack submodels.
