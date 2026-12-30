# Research Dossier: `usn_a-6e` (Grumman A-6E TRAM Intruder)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usn_a-6e` (`original/aircraft/usn_a-6e.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1979|1997` (`original/aircraft/usn_a-6e_squadrons.ini`)
- **Modeled Variant:** Grumman A-6E TRAM (`AN/APQ-156` radar, `AN/AAS-33` TRAM FLIR turret, `AN/AVQ-26` laser designator), covering WCSI (1981+) and SWIP (1988–1997) upgrades through U.S. Navy retirement on 28 February 1997.
- **Mod Override File:** `mod/aircraft/usn_a-6e.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Harpoon` | `0,usn_agm-84a\|1983,usn_agm-84c\|1988,usn_agm-84d` | **Unchanged** | `usn_agm-84a`: 1977 / 1982; `usn_agm-84c`: 1982 / 1985; `usn_agm-84d`: 1985 / 1988 | DoD 4120.15-L confirms Navy `AGM-84A/C/D`; Block 1B (`AGM-84C`) deliveries began June 1982, Block 1C (`AGM-84D`) introduced 1985 (FOC 1988); VA-34/VA-85 still fired `AGM-84A` in Operation Prairie Fire (March 1986). |
| `LoadoutDate_AntiShip*` | `1981` (`AntiShip`, `AntiShipLongRange`, `AntiShipHeavy`) | **Unchanged (`1981`)** | `usn_agm-84a`: 1977 / 1982 | First carrier deployment of Harpoon-capable A-6E TRAM by VA-65 aboard USS Constellation in October 1981 (NHHC Part 11). |
| `LoadoutDate_AntiShipPrecision` | `1985` | **Unchanged (`1985`)** | `usn_agm-123`: - / 1985 | First production AGM-123A Skipper II deliveries August 1985 / late-1985 IOC (USNI Proceedings May 1986; NAWCWPNS Arming the Fleet); combat debut 18 April 1988 with VA-95 (NHHC DANAS Vol. 1). |
| `DateBased_AdvancedARM` + `LoadoutDate_SEADAdvanced` | `DateBased_AdvancedARM=0,usn_agm-78\|1988,usn_agm-88a` (no loadout date gate) | **Removed `DateBased_AdvancedARM`; added `LoadoutDate_SEADAdvanced=1988` with `usn_agm-88a`** | `usn_agm-88a`: 1983 / 1986 | Standard A-6E never carried AGM-78 Standard ARM; only the 19 specialized Vietnam-era A-6B Iron Hand conversions (1968–1977) did (NHHC DANAS Vol. 1 Appendix 1.1). First VX-5 A-6E HARM test firing 30 June 1987; first fleet A-6E SWIP HARM launch by VA-75 on 14 June 1988 (NHHC Part 11). |
| `DateBased_GBU` + `LoadoutDate_StrikePrecision` | `0,usaf_gbu-2\|1978,usn_gbu-10\|1983,usn_gbu-24`; `LoadoutDate_StrikePrecision=1972` | **`0,usaf_gbu-2\|1977,usn_gbu-10\|1994,usn_gbu-24`**; `LoadoutDate_StrikePrecision=1972` | `usaf_gbu-2`: - / 1968; `usn_gbu-10`: - / 1977; `usn_gbu-24`: 1983 / 1986 | Vanilla switched to `GBU-24` in 1983 — two years before USAF `GBU-24A/B` service (May 1985) and over a decade before Navy `GBU-24B/B` fleet integration. U.S. Navy/USMC A-6Es dropped Paveway II (`GBU-10`/`12`/`16`) throughout Operation Desert Storm in 1991 (GWAPS Vol. IV). ASN(RDA) authorized Navy `GBU-24B/B` in 1991; A-6E/F/A-18 flight-test certification & OT-III completed Oct–Dec 1993 (NAWCAD SA-74R-93; Bouchard 1994); fleet initial training began in 1994 (Navy GBU-24 NTSP). |

## Hardpoint Mapping

A-6E has 5 external store stations, each rated to **3,600 lb (1,633 kg)**, maximum external stores **18,000 lb (8,165 kg)**, maximum carrier catapult takeoff weight **58,600 lb**, and maximum carrier trap weight **36,000–38,000 lb** (NAWCADPAX/TR-2002/71; NHHC).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usn_a-6e.ini` |
|---|---|---|---|
| `Station1` | Station 1 | Left Wing Outboard | `MER6`, `MER3`, `AGM84`, `AGM123`, `GBU10`, `GBU12`, `FT` |
| `Station2` | Station 2 | Left Wing Inboard | `MER4L`, `MER3L`, `MER2L`, `AGM84`, `AGM123`, `GBU10`, `GBU12`, `FT` |
| `Station3` | Station 3 | Fuselage Centerline | `FT_Center` (300-gal tank or `usn_d-704` buddy pod) |
| `Station4` | Station 4 | Right Wing Inboard | `MER4R`, `MER3R`, `MER2R`, `AGM84`, `AGM123`, `GBU10`, `GBU12`, `FT` |
| `Station5` | Station 5 | Right Wing Outboard | `MER6`, `MER3`, `AGM84`, `AGM123`, `GBU10`, `GBU12`, `FT` |

Note on `[Submodels]` line 570 (`43=MER_Outer_Left` -> `SubModel43=MER_Outer_Left`): IL inspection of `Seapower-Scripts.dll` (`ObjectBaseLoader.SubmodelNames` and `UnitAssetPreloader.SubmodelNames`) verified that for modern `[Submodels]` sections Sea Power calls `IniHandler.GetAllValuesOfSection("Submodels")`, reading every value regardless of key name; `mod/aircraft/usn_a-6e.ini` normalizes the vanilla typo to `SubModel43=MER_Outer_Left` for clean INI hygiene alongside `SubModel44`–`SubModel46`.

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Unchanged | `HISTORICAL_VERIFIED` | Standard clean configuration. |
| `Ferry` | - | 5x 300-gal drop tanks (Stn 1–5) | Unchanged | `HISTORICAL_VERIFIED` | Standard five-tank ferry configuration across all wet A-6E stations. |
| `Default` | - | 20x Mk-82 (`6+4+tank+4+6`) + centerline tank (Stn 3) | Unchanged | `HISTORICAL_VERIFIED` | Hidden fallback. Within carrier catapult limit; respects inboard MLG-door clearance (`MER4L`/`MER4R` on Stn 2, 4). |
| `Strike` | - | 10x Mk-83 (`3+2+tank+2+3`) + centerline tank (Stn 3) | Unchanged | `HISTORICAL_VERIFIED` | Standard maximum carrier Mk-83 load with centerline tank. |
| `StrikeLongRange` | - | 12x Mk-82 (Stn 1, 5 MER6) + 3x 300-gal tanks (Stn 2, 3, 4) | Unchanged | `HISTORICAL_VERIFIED` | Standard 3-tank hi-lo-hi interdiction profile. |
| `StrikePrecision` | 1972 | 4x `DateBased_GBU` (Stn 1, 2, 4, 5: `GBU-2` -> `GBU-10` in 1978 -> **`GBU-24` in 1983**) + centerline tank (Stn 3) | 4x `DateBased_GBU` (Stn 1, 2, 4, 5: `GBU-2` -> **`GBU-10` in 1977** -> **`GBU-24` in 1994**) + centerline tank (Stn 3) | `HISTORICAL_VERIFIED` | Fixed premature 1983 `GBU-24` anachronism; aligns `GBU-10` with 1977 FOC and `GBU-24B/B` with 1994 Navy fleet training after Oct–Dec 1993 OT-III certification. |
| `AntiShip` | 1981 | 2x `DateBased_Harpoon` (Stn 1, 5) + 4x Mk-20 Rockeye (Stn 2, 4) + centerline tank (Stn 3) | Unchanged | `HISTORICAL_VERIFIED` | Documented Operation Prairie Fire loadout (March 1986, VA-34/VA-85). |
| `AntiShipLongRange` | 1981 | Asymmetric WASEx: Stn 1 300-gal tank, Stn 2 1x Harpoon, Stn 3 300-gal tank, Stn 4 3x Rockeye MER, Stn 5 1x GBU-12 | Unchanged | `HISTORICAL_VERIFIED` | Station-for-station match to documented USN A-6E `NH 502` SUCAP/WASEx loadout (VA-95, Operation Praying Mantis). |
| `AntiShipHeavy` | 1981 | 4x `DateBased_Harpoon` (Stn 1, 2, 4, 5), clean centerline | Unchanged | `HISTORICAL_VERIFIED` | Matches VX-5 1983 four-Harpoon configuration. |
| `AntiShipPrecision` | 1985 | 2x `AGM-123` Skipper II (Stn 1, 5) + 4x Mk-20 Rockeye (Stn 2, 4) + centerline tank (Stn 3) | Unchanged | `HISTORICAL_VERIFIED` | Matches Operation Praying Mantis combat debut (18 April 1988, VA-95). |
| `SEAD` | - | 2x `AGM-45` Shrike (Stn 1, 5) + 4x Mk-20 Rockeye (Stn 2, 4) + centerline tank (Stn 3) | Unchanged | `HISTORICAL_VERIFIED` | Standard A-6E Shrike + Rockeye suppression fit. |
| `SEADLongRange` | - | 2x `AGM-45` Shrike (Stn 1, 5) + 3x 300-gal tanks (Stn 2, 3, 4) | Unchanged | `HISTORICAL_VERIFIED` | Standard 3-tank long-range Shrike suppression fit. |
| `SEADAdvanced` | 1988 | 2x `DateBased_AdvancedARM` (Stn 1, 5: **`AGM-78` pre-1988** -> `AGM-88A` in 1988) + 3x 300-gal tanks (Stn 2, 3, 4) | **2x `usn_agm-88a` (Stn 1, 5; `LoadoutDate_SEADAdvanced=1988`)** + 3x 300-gal tanks (Stn 2, 3, 4) | `HISTORICAL_VERIFIED` | Removed ahistorical `AGM-78` (A-6B Iron Hand only) from A-6E; locked `AGM-88A` HARM to 1988 A-6E SWIP fleet IOC. |
| `Tanker` | - | 4x 300-gal tanks (Stn 1, 2, 4, 5) + centerline `usn_d-704` buddy pod (Stn 3) | Unchanged | `HISTORICAL_VERIFIED` | Authorized A-6 D-704 buddy tanker configuration per NATOPS and Naval Aviation News Sept–Oct 1997. |

## Primary & Accredited Sources

1. National Naval Aviation Museum (NNAM / NHHC), [A-6E Intruder](https://www.history.navy.mil/content/history/museums/nnam/explore/collections/aircraft/a/a-6e-intruder0.html)
2. NHHC, [United States Naval Aviation 1910–1995, Part 10 (1970–1980)](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/pdf/PART10.PDF) (A-6E TRAM fleet introduction 14 Oct 1979)
3. NHHC, [United States Naval Aviation 1910–1995, Part 11 (1981–1990)](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/pdf/part11.pdf) (Oct 1981 VA-65 Harpoon deployment; 30 Jun 1987 VX-5 HARM; 14 Jun 1988 VA-75 A-6E SWIP HARM)
4. NHHC, [Dictionary of American Naval Aviation Squadrons Vol. 1, Appendix 1.1](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/dictionary-of-american-naval-aviation-squadrons-volume-1/pdfs/app1-1.pdf) (A-6B Iron Hand Standard ARM exclusivity)
5. NHHC, [Dictionary of American Naval Aviation Squadrons Vol. 1, VA-76–104](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/dictionary-of-american-naval-aviation-squadrons-volume-1/pdfs/va-76-104.pdf) (VA-95 Operation Praying Mantis Harpoon / Skipper / Rockeye / LGB)
6. NHHC, [H-Gram 018: Operation Praying Mantis](https://www.history.navy.mil/content/dam/nhhc/about-us/leadership/hgram_pdfs/H-Gram_018.pdf), [Operation Praying Mantis Overview](https://www.history.navy.mil/browse-by-topic/wars-conflicts-and-operations/middle-east/praying-mantis.html), and [1988 Operation Praying Mantis Command History](https://www.history.navy.mil/content/dam/nhhc/browse-by-topic/War%20and%20Conflict/operation-praying-mantis/1988.pdf)
7. NHHC DANFS, [Farragut (DDG-37)](https://www.history.navy.mil/research/histories/ship-histories/danfs/f/farragut-iv.html) (Operation Prairie Fire, 24 March 1986, AGM-84A Harpoon + Rockeye)
8. NHHC DANFS, [Enterprise (CVN-65) VIII (1986–1990)](https://www.history.navy.mil/research/histories/ship-histories/danfs/e/enterprise-cvan-65-viii-1986-1990.html) (Operation Prairie Fire VA-34/VA-85)
9. NHHC, [Naval Aviation News Sept–Oct 1997: Intruder](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/Naval%20Aviation%20News/1990/1997/september-october/intruder.pdf) and [Naval Aviation News July–August 1997: Airscoop](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/Naval%20Aviation%20News/1990/1997/july-august/ascoop.pdf) (A-6E buddy tanker stores and retirement summary)
10. U.S. Department of Defense, [DoD 4120.15-L: Model Designation of Military Aerospace Vehicles](https://www.esd.whs.mil/Portals/54/Documents/DD/issuances/dodm/412015l.pdf) (AGM-84A/C/D)
11. U.S. Department of Defense / FAS Archive, [Gulf War Air Power Survey (GWAPS) Vol. IV (ADA279744)](https://sgp.fas.org/library/gwapsv4.doc) (A-6E Desert Storm loadouts)
12. NAWCAD, [NAWCADPAX/TR-2002/71: Carrier Approach Criteria for Fixed Wing Aircraft](https://rhef.net/docs/HQs/NAVAIR_2002_71.pdf) (A-6E / TRAM weights & IOC)
13. Joseph C. Bouchard (1994), [GBU-24B/B Store Certification Test Program for the F/A-18 and A-6 Airplanes](https://trace.tennessee.edu/entities/publication/590ea72a-d144-4382-9c68-e807f232efe0) (University of Tennessee, citing NAWCAD SA-74R-93, 5 Oct 1993)
14. U.S. Navy, [Navy Training System Plan (NTSP) for the GBU-24 Series Low Level Laser Guided Bomb](https://www.globalsecurity.org/military/library/policy/navy/ntsp/GBU24-D.htm) (1991 authorization, Oct–Dec 1993 OT-III, 1994 fleet initial training)
15. Air Force Magazine (May 2004), [Weapons Almanac](https://www.airandspaceforces.com/PDF/MagazineArchive/Magazine%20Documents/2004/May%202004/0504weapons.pdf) (GBU-24A/B USAF May 1985; GBU-24B/B Navy June 1992)
16. U.S. Naval Institute Proceedings, [May 1985: U.S. Naval Aircraft and Missile Development 1984](https://www.usni.org/magazines/proceedings/1985/may/us-naval-aircraft-and-missile-development-1984) and [May 1986: U.S. Naval Aircraft and Missile Development 1985](https://www.usni.org/magazines/proceedings/1986/may/u-s-naval-aircraft-and-missile-development-1985) (Harpoon Block 1B/1C; Skipper II 1985 production deliveries)
17. NAWCWPNS / GovInfo, [Arming the Fleet (Part 1)](https://www.govinfo.gov/content/pkg/GOVPUB-D202-PURL-gpo39985/pdf/GOVPUB-D202-PURL-gpo39985.pdf) and [Arming the Fleet (Part 2)](https://www.govinfo.gov/content/pkg/GOVPUB-D202-PURL-gpo39984/pdf/GOVPUB-D202-PURL-gpo39984.pdf) (AGM-123 Skipper II 1985; AGM-84E SLAM 1990)
18. U.S. Air Force History and Museums Program / GovInfo, [Seventy-Five Years of Inflight Refueling (pp. 47–48: Douglas D-704 300-gal Buddy Refueling Store)](https://www.govinfo.gov/content/pkg/GOVPUB-D301-PURL-LPS47711/pdf/GOVPUB-D301-PURL-LPS47711.pdf) and DLA ASSIST, [MIL-A-22847: Air Refueling Store System; D-704](https://quicksearch.dla.mil/qsDocDetails.aspx?ident_number=15764)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 14 loadouts and `DateBased_*` / `LoadoutDate_SEADAdvanced` tooltips on 2026-12-28 and re-verified on 2026-12-30 (`1985-05-09`) following `SubModel43=MER_Outer_Left` normalization: `Source: Historical Aircraft Loadouts` active, `Station1` outer-left MER renders cleanly on `Default`, `Strike`, and `StrikeLongRange` and hides cleanly on `Empty`, `Ferry`, `AntiShip`, and `AntiShipLongRange` with zero clipping or stray racks, and confirmed zero mod or aircraft errors/warnings in `Player.log` (`BUG-003` documents the vanilla `loadout_names.ini` trailing tab on `SEADAdvanced`).
