# Research Dossier: `usn_ea-6b` (Grumman EA-6B Prowler)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usn_ea-6b` (`original/aircraft/usn_ea-6b.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1976|1990` (`original/aircraft/usn_ea-6b_squadrons.ini`, 10 USN carrier squadrons: VAQ-130 through VAQ-139)
- **Modeled Variant:** Grumman EA-6B Prowler carrier-based four-seat electronic warfare aircraft spanning ICAP (1976–1977) through ICAP II Block 82/86 (1984–1990), equipped with the `AN/ALQ-99` Tactical Jamming System (tail-fin receiver fairing plus underwing/centerline integrally powered jamming pods), no internal gun, and `AN/ALE-29A` upgraded to `AN/ALE-39` internal countermeasures dispensers (twin 30-round dispensers = 60 chaff/flare cartridges; modeled in Sea Power via the uniform USN tactical `US_AIR_CHAFF_DISP` abstraction with `25x all_air_chaff_standard`).
- **Mod Override File:** None (vanilla loadouts verified accurate)

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `LoadoutDate_SEADAdvanced` | `1986` | **Unchanged (`1986`)** | `usn_agm-88a`: 1983 / 1986 | First EA-6B ICAP II (BuNo 161776) delivered 26 April 1984; VAQ-131 performed the first fleet launch of an `AGM-88A` HARM from a fleet EA-6B at NWC China Lake on 5 August 1986 (NHHC Naval Aviation 1910–1995 Part 11). CRS Report RL30639 dates EA-6B ICAP II Interim HARM to 1986 (first operational carrier deployment August 1986; Block 86 production HARM followed in 1988). Prior to 1986, EA-6B carried only `AN/ALQ-99` jamming pods, Aero 1D 300-gallon drop tanks, and chaff pods — never `AGM-45` Shrike operationally (DTIC ADA194605). |

## Hardpoint Mapping

Per NAVAIR 00-110AA6-3 Standard Aircraft Characteristics (December 1971, pp. 2–4 & 7) and CRS Report RL30639, the EA-6B Prowler has a basic empty weight of **31,629 lb (14,347 kg)** (vanilla `EmptyMass=14134.0 kg`; later ICAP II empty weight rose to 32,162 lb), internal JP-5 fuel capacity of **2,268 US gal / 15,422 lb (6,995.3 kg)** across 3 fuselage and 3 wing tanks (exact match to vanilla `MaxFuel=6995.0 kg`), maximum catapulting overload takeoff weight of **65,000 lb (29,484 kg)** (normal 5-tank MTOW **60,059 lb**; later fleet operational limit **61,500 lb**), and basic landing design gross weight of **44,250 lb (20,071 kg)**. All 5 external store stations are structurally rated to **3,600 lb (1,633 kg)** each, fitted with Aero 7A-1 wing ejector racks (Stations 1, 2, 4, 5) and Aero 7B-1 centerline rack (Station 3), and plumbed wet for Aero 1D 300-gallon drop tanks (`295 gal` / `2,005 lb` / `909.5 kg` usable JP-5 each; vanilla `usn_tank_300_a-6.ini` `Fuel=908 kg`). Each `AN/ALQ-99` jamming pod weighs **~957–963 lb (434–437 kg)** (vanilla `AdditionalMass=435 kg` per pod; `1,305 kg` for 3 pods). `AGM-88A` HARM (`797 lb`) mounts via `LAU-118/A` (`103 lb`) on wing Stations 1, 2, 4, and 5 only (NAVEDTRA 12309; DoD Gulf War Final Report Appendix T, DTIC ADA249391).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `original/aircraft/usn_ea-6b.ini` |
|---|---|---|---|
| `Station1` | Station 1 | Left Wing Outboard | `ALQ-99_Pod_L` (`SensorSystem6`), `usn_agm-88a\|AGM88`, `usn_tank_300_a-6\|FT` |
| `Station2` | Station 2 | Left Wing Inboard | `usn_tank_300_a-6\|FT` |
| `Station3` | Station 3 | Fuselage Centerline | `ALQ-99_Pod_C` (`SensorSystem5`), `usn_tank_300_a-6_c\|FT_Center` |
| `Station4` | Station 4 | Right Wing Inboard | `usn_tank_300_a-6\|FT` |
| `Station5` | Station 5 | Right Wing Outboard | `ALQ-99_Pod_R` (`SensorSystem7`), `usn_agm-88a\|AGM88`, `usn_tank_300_a-6\|FT` |

Note on 3D pod submodels: Vanilla Sea Power defines fixed `AN/ALQ-99` pod submodels only at Stations 1, 3, and 5 (`ALQ-99_Pod_L`, `ALQ-99_Pod_C`, `ALQ-99_Pod_R`), so 5-pod penetration jamming (`5x AN/ALQ-99`, NAVAIR 00-110AA6-3 Col. 3) cannot mount pods on inboard wing Stations 2 and 4; all 5 existing vanilla loadouts are unaffected and historically accurate.

## Loadout Audit

All 5 vanilla mission-file contracts (`Legacy/All Your Guam Belong to Us (Blue Side).ini`, `NATO/Action in the Gulf of Sidra 1986.ini`, `NATO/Dangerous Straits 1985.ini`, `NATO/Showdown off Guam Blue 1985.ini`, and `NATO/Strawberries Can Kill - Blue.ini`) reference `EW` and are preserved unchanged.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`ALQ-99_Pod_L/R/C` hidden; Sensors `5,6,7` removed) | Unchanged | `HISTORICAL_VERIFIED` | Matches clean configuration in NAVAIR 00-110AA6-3 p. 4 Col. 1 (`48,425 lb` takeoff weight). |
| `Ferry` | - | 5x Aero 1D 300-gal tanks (`Stn 1, 2, 4, 5`: `usn_tank_300_a-6\|FT`; `Stn 3`: `usn_tank_300_a-6_c\|FT_Center`; `ALQ-99_Pod_L/R/C` hidden; Sensors `5,6,7` removed) | Unchanged | `HISTORICAL_VERIFIED` | Exact match to NAVAIR 00-110AA6-3 pp. 3–4 (`Maximum Take-Off, normal: 5 300-gal. drop tanks = 60,059 lbs`; ferry range `2,037 nmi` retained). |
| `Default` | - | 2x Aero 1D 300-gal tanks (`Stn 2, 4`) + 3x `AN/ALQ-99` pods (`Stn 1, 3, 5`; `AdditionalMass=1305 kg`) | Unchanged | `HISTORICAL_VERIFIED` | Hidden fallback identical to `EW`; matches NAVAIR 00-110AA6-3 p. 4 Col. 9 (`Stand-Off Jamming`: 3 pods = `2,889 lb` / `1,310 kg`, 2 tanks = `4,010 lb` / `1,819 kg` fuel, `56,338 lb` takeoff). |
| `EW` | - | 2x Aero 1D 300-gal tanks (`Stn 2, 4`) + 3x `AN/ALQ-99` pods (`Stn 1, 3, 5`; `AdditionalMass=1305 kg`) | Unchanged | `HISTORICAL_VERIFIED` | Exact match to NAVAIR 00-110AA6-3 p. 4 Col. 9 (`Stand-Off Jamming: 3 pods + 2x 300-gal tanks`, `575 nmi` / `3.80 hr` combat radius) and USMC MCWP 3-24 App. A (`3 to 4 jamming pods` with `1 to 2` external tanks/HARMs). Preserves all 5 vanilla mission contracts. |
| `SEADAdvanced` | 1986 | 2x `usn_agm-88a\|AGM88` (`Stn 1, 5`) + 2x Aero 1D 300-gal tanks (`Stn 2, 4`) + 1x `AN/ALQ-99` pod (`Stn 3`; `AdditionalMass=435 kg`; `ALQ-99_Pod_L/R` hidden; Sensors `6,7` removed) | Unchanged | `HISTORICAL_VERIFIED` | Wing Stations 1, 2, 4, 5 are cleared for `AGM-88A` on `LAU-118/A` (`900 lb` per station) and Stations 1–5 for `AN/ALQ-99` and 300-gal tanks (DoD Gulf War Final Report App. T, DTIC ADA249391; GWAPS Vol. IV, DTIC ADA279744; NAVEDTRA 12309). Carrying 2x heavy `2,205 lb` tanks inboard (`Stn 2, 4`), 2x `AGM-88A` outboard (`Stn 1, 5`), and centerline `AN/ALQ-99` (`Stn 3`) yields ~`55,600 lb` TOW (well within `61,500–65,000 lb` MTOW) and aligns with August 1986 fleet Interim HARM deployment (NHHC Part 11; CRS RL30639). |

## Primary & Accredited Sources

1. U.S. Naval Air Systems Command (NAVAIR) via AAHS Archives, [NAVAIR 00-110AA6-3: Standard Aircraft Characteristics — EA-6B Grumman (December 1971)](https://www.aahs-online.org/images/Navy_SAC/EA-6B.pdf) (weights, internal fuel 15,422 lb, Aero 1D 300-gal tank fuel 2,005 lb each, Aero 7A-1/7B-1 3,600 lb station limits, 3-pod + 2-tank Stand-Off Jamming Col. 9, 5-tank 2,037 nmi Ferry range, ALE-29A dispenser)
2. Naval History and Heritage Command (NHHC), [United States Naval Aviation 1910–1995, Part 11 (1981–1990)](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/pdf/part11.pdf) (26 April 1984 first EA-6B ICAP II delivery; 5 August 1986 VAQ-131 first fleet EA-6B AGM-88A HARM launch; 14 July 1987 VAQ-131 Pacific Fleet HARM deployment)
3. Congressional Research Service (CRS), [CRS Report RL30639: Electronic Warfare — EA-6B Aircraft Modernization and Related Issues for Congress (December 2001)](https://www.everycrsreport.com/files/20011203_RL30639_1642407fe01bfae3fbc14cca40ffaf7d74a90d6c.pdf) (ICAP II Block 82/86 evolution, 1986 Interim HARM, 1988 Production HARM, 61,500 lb max weight, ALQ-99 5-pod architecture)
4. National Naval Aviation Museum (NNAM / NHHC), [EA-6B Prowler](https://www.history.navy.mil/content/history/museums/nnam/explore/collections/aircraft/e/ea-6b-prowler0.html) (EA-6B fleet introduction and VAQ-129 history)
5. U.S. Naval Air Systems Command (NAVAIR), [ALQ-99 Tactical Jamming System](https://www.navair.navy.mil/product/ALQ-99-Tactical-Jamming-System) (ALQ-99 TJS IOC and EA-6B pod architecture)
6. U.S. Department of Defense via Internet Archive, [Conduct of the Persian Gulf War: Final Report to Congress, Appendix T (DTIC ADA249391, p. T-43)](https://archive.org/details/DTIC_ADA249391) (EA-6B 5 external stations: up to 5 ALQ-99 pods, 4 AGM-88 HARM, 5 external fuel tanks, 5 ALE-41 chaff pods; Desert Storm 2-HARM operational sorties)
7. U.S. Department of Defense via Internet Archive, [Gulf War Air Power Survey (GWAPS) Vol. IV (DTIC ADA279744)](https://archive.org/details/DTIC_ADA279744) (EA-6B Desert Storm carrier employment, typical 2-HARM tactical ceiling alongside jamming pods)
8. Defense Technical Information Center (DTIC) via Internet Archive, [EA-6B External Stores History (DTIC ADA194605)](https://archive.org/details/DTIC_ADA194605) (confirms pre-HARM/ALE-41 EA-6B external stores limited to Aero 1D 300-gal tanks and ALQ-99 pods)
9. Defense Technical Information Center (DTIC) via Internet Archive, [EA-6B Aircraft Analysis citing NAVAIR 01-85ADC-1 NATOPS (DTIC ADA516383)](https://archive.org/details/DTIC_ADA516383) (ALQ-99 jamming pod weight ~1,000 lb)
10. Naval Education and Training Command (NETC), [NAVEDTRA 12309: Aviation Ordnanceman 3 & 2 — LAU-118/A Guided Missile Launcher](https://www.bulletpicker.com/pdf/NAVEDTRA-12309.pdf) (`LAU-118/A` HARM launcher on EA-6B Aero 7 inboard and outboard wing pylons)
11. U.S. Marine Corps, [MCWP 3-24 Appendix A: EA-6B ICAP II Aircraft Capabilities Guide](https://www.globalsecurity.org/military/library/policy/usmc/mcwp/3-24/appa.pdf) (`AN/ALE-39`, `AN/ALE-41`/`43` bulk chaff pods, typical `3 to 4` ALQ-99 pods + `1 to 2` AGM-88 or external tanks)
12. U.S. Navy, [Navy Training System Plan (NTSP) for Airborne Expendable Countermeasures (EXPCM-d)](https://www.globalsecurity.org/military/library/policy/navy/ntsp/EXPCM-d.htm) (`AN/ALE-29A` and `AN/ALE-39` 60-cartridge capacity on EA-6B)

## In-Game Verification

- **Automated Validation:** Passed `scripts/run_pipeline.ps1 -Stage verify -AircraftId usn_ea-6b` (0 errors) on 2026-12-29.
- **Visual & Session Log Check:** Passed (vanilla-verified — no `mod/aircraft/usn_ea-6b.ini` override required) on 2026-12-29: vanilla `Empty`, `Ferry`, `Default`, `EW`, and `SEADAdvanced` (`LoadoutDate_SEADAdvanced=1986`) configurations remain unmodified in Sea Power v0.9.3, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
