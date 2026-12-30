# Research Dossier: `jasdf_f-4ej` (F-4EJ)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `jasdf_f-4ej` (`original/aircraft/jasdf_f-4ej.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1972` (`original/aircraft/jasdf_f-4ej_squadrons.ini`, 6 squadrons: 301st, 302nd, 303rd, 304th, 305th, 306th TFS)
- **Modeled Variant:** Japan Air Self-Defense Force (JASDF) Mitsubishi-license-built McDonnell Douglas F-4EJ Phantom II baseline air-defense interceptor (`AN/APQ-120` fire-control radar, internal nose-mounted M61A1 20 mm Vulcan cannon with **639 rounds** confirmed verbatim on p. A10-1 of T.O. 1F-4E-1, `20x all_air_chaff_standard` chaff dispenser abstraction, boom aerial refueling capability deleted on real JASDF baseline airframes; strictly pure air-to-air role with air-to-ground computer/racks deleted per Diet policy, Japan MOD JDF No. 110 & 131). First two U.S.-built F-4EJs arrived in 1971 and MHI delivered 138 license-built aircraft from 1972 to May 1981 (J-STAGE MHI Chronology 2025). Subsequent `F-4EJ Kai` (`AN/APG-66J` radar, `AIM-9L`, `AIM-7F/M`, `ASM-1`) entered service only in November 1989 and is a distinct variant outside this baseline `AN/APQ-120` airframe.
- **Mod Override File:** `mod/aircraft/jasdf_f-4ej.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usaf_aim-9e\|1972,usaf_aim-9j\|1978,usaf_aim-9p\|1984,usn_aim-9l` | `0,usaf_aim-9e\|1978,usaf_aim-9p` | `usaf_aim-9e`: - / 1967; `usaf_aim-9p`: - / 1978 | Removed ahistorical `usaf_aim-9j` and `usn_aim-9l` from the baseline `F-4EJ`: JASDF operated `AIM-9E` from 1972 entry and transitioned directly to `AIM-9P` (`AIM-9P-1/2/3`, ordered 1977–1978; SIPRI Yearbook 1978/1981/1991), never procuring `AIM-9J`. All-aspect `AIM-9L` was reserved for `F-15J` (1981+) and later `F-4EJ Kai` (Nov 1989+, Japan MOD JDF No. 131). |
| `DateBased_Sparrow` | `0,usn_aim-7e\|1975,usn_aim-7e4\|1984,usn_aim-7f\|1990,usn_aim-7m` | `0,usn_aim-7e` | `usn_aim-7e`: - / 1963 | Removed three ahistorical Sparrow steps: `usn_aim-7e4` was an F-14A `AN/AWG-9` pulse-Doppler missile never exported to Japan (CBO 1982), while `AIM-7F` and `AIM-7M` were deployed on JASDF `F-15J` and `F-4EJ Kai` (`AN/APG-66J`, Nov 1989+) rather than baseline `AN/APQ-120` `F-4EJ` interceptors (SIPRI Yearbook 1979/1981/1991; J-STAGE MHI Chronology 2025). Mitsubishi Electric license-built `AIM-7E` served as the baseline `F-4EJ` BVR missile throughout its service life. |

## Hardpoint Mapping

Per T.O. 1F-4E-1 (1 Feb 1979) and Japan MOD JDF No. 110 / No. 131, the baseline `F-4EJ` shares the F-4E's 639-round internal M61A1 20 mm cannon (373 lb / 169 kg), 12,941 lb (5,870 kg) internal fuel, and **61,795 lb** (28,030 kg) maximum takeoff gross weight (MTOW), while omitting air-to-ground delivery racks and bombing computer in favor of pure air-defense interception (4x Sparrow + 4x Sidewinder + up to 3 external drop tanks). Sea Power sets `EmptyMass=13,701 kg` (30,206 lb) and `MaxFuel=5,870 kg` (12,941 lb), giving a 43,519 lb clean wet armed baseline. `jasdf_f-4ej.ini` uses light-gull-gray `usn_tank_600_f-4j` and `usn_tank_370_f-4j` tanks for visual paint parity with JASDF light-gray F-4EJ livery; note that vanilla `original/ammunition/usn_tank_600_f-4j.ini` contains an upstream base-asset overfill (`Fuel=2296 kg` instead of `1850 kg` for 600 US gal, +446 kg; logged as `BUG-016` in `docs/GAME_BUGS.md`), which still leaves every loadout safely below 61,795 lb MTOW. Zero vanilla mission contracts reference `jasdf_f-4ej`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/jasdf_f-4ej.ini` |
|---|---|---|---|
| `Station1` | Stn 1 (Left Outer Wing) | Left Wing Station Outer | Unused (outer wing drop tank uses `Station15`) |
| `Station2` | Stn 9 (Right Outer Wing) | Right Wing Station Outer | Unused (outer wing drop tank uses `Station16`) |
| `Station3` | Stn 2 (Left Inboard Wing) | Left Wing Station Inner | Unused (pure air-to-air baseline F-4EJ) |
| `Station4` | Stn 8 (Right Inboard Wing) | Right Wing Station Inner | Unused (pure air-to-air baseline F-4EJ) |
| `Station5` | Stn 5 (Centerline Fuselage) | Centerline Fuselage Station | Unused (centerline drop tank uses `Station14`) |
| `Station6` | Stn 3 (Left Forward Well) | Sparrow Station 1 Left Fw | `DateBased_Sparrow` |
| `Station7` | Stn 7 (Right Forward Well) | Sparrow Station 2 Right Fw | `DateBased_Sparrow` |
| `Station8` | Stn 4 (Left Aft Well) | Sparrow Station 3 Left Back | `DateBased_Sparrow` |
| `Station9` | Stn 6 (Right Aft Well) | Sparrow Station 4 Right Back | `DateBased_Sparrow` |
| `Station10` | Stn 2 (Left Inboard Rail) | Sidewinder Station 1 | `DateBased_Sidewinder` |
| `Station11` | Stn 8 (Right Inboard Rail) | Sidewinder Station 2 | `DateBased_Sidewinder` |
| `Station12` | Stn 2 (Left Inboard Rail) | Sidewinder Station 3 | `DateBased_Sidewinder` |
| `Station13` | Stn 8 (Right Inboard Rail) | Sidewinder Station 4 | `DateBased_Sidewinder` |
| `Station14` | Stn 5 (Centerline Fuselage) | Centerline Drop Tank | `usn_tank_600_f-4j` |
| `Station15` | Stn 1 (Left Outer Wing) | Left Wing Drop Tank | `usn_tank_370_f-4j` |
| `Station16` | Stn 9 (Right Outer Wing) | Right Wing Drop Tank | `usn_tank_370_f-4j` |
| `Station17` | Stn 3 (Left Forward Well) | Pave Spike Pod | Unused (baseline F-4EJ had no air-to-ground pods) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Clean | `HISTORICAL_VERIFIED` | Clean airframe with zero external stores or tanks (30,206 lb empty); hides `MAU-12_LAU-7` rails and matches `loadout_names.ini` contract. |
| `Ferry` | - | 1x `usn_tank_600_f-4j` + 2x `usn_tank_370_f-4j` | 1x `usn_tank_600_f-4j` + 2x `usn_tank_370_f-4j` | `HISTORICAL_VERIFIED` | Standard three-tank F-4EJ ferry fit (53,396 lb real / 54,379 lb with vanilla `BUG-016` `usn_tank_600_f-4j` fuel overfill; 7,416 lb below 61,795 lb MTOW; T.O. 1F-4E-1). |
| `Default` | - | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usn_tank_600_f-4j` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usn_tank_600_f-4j` | `HISTORICAL_VERIFIED` | Standard JASDF QRA air-defense intercept fit: internal 639-rd M61A1 + 4x `AIM-7E` + 4x `AIM-9E/P` + 600-gal centerline tank (50,773 lb real / 51,756 lb with vanilla `BUG-016`; Japan MOD JDF No. 110; T.O. 1F-4E-1). Inherits strictly baseline `F-4EJ` `DateBased_*` chains. |
| `AirToAir` | - | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usn_tank_600_f-4j` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usn_tank_600_f-4j` | `HISTORICAL_VERIFIED` | Identical standard JASDF QRA air-defense fit (4x `AIM-7E` + 4x `AIM-9E/P` + 600-gal centerline tank; 50,773 lb real / 51,756 lb with `BUG-016`; Japan MOD JDF No. 110 & 131). |
| `AirToAirLongRange` | - | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usn_tank_600_f-4j` + 2x `usn_tank_370_f-4j` | 4x `DateBased_Sparrow` + 4x `DateBased_Sidewinder` + 1x `usn_tank_600_f-4j` + 2x `usn_tank_370_f-4j` | `HISTORICAL_VERIFIED` | Standard three-tank long-range JASDF maritime CAP fit compensating for absence of aerial refueling on baseline `F-4EJ` (56,258 lb real / 57,241 lb with `BUG-016`, 4,554 lb below 61,795 lb MTOW; T.O. 1F-4E-1; Japan MOD JDF No. 110). |

## Primary & Accredited Sources

1. U.S. Air Force, [T.O. 1F-4E-1 Flight Manual: USAF Series F-4E Aircraft (1 Feb 1979)](https://www.f4phantom.com/docs/F4Manual-1979-T-O-1F-4E-1-Flight-Manual-USAF-Series-F-4E-Aircraft.pdf) (639 rounds internal M61A1 20 mm = 373 lb on p. A10-1, operating/fuel/tank weights, and 61,795 lb MTOW baseline)
2. Japan Ministry of Defense, [Japan Defense Focus No. 110 — Equipment: F-4EJ Phantom II](https://www.mod.go.jp/en/jdf/no110/equipment.html) (JASDF baseline F-4EJ pure air-defense interceptor role, 1971–1972 service introduction, and 3-tank CAP employment)
3. Japan Ministry of Defense, [Japan Defense Focus No. 131 — Special Feature: Farewell to F-4EJ](https://www.mod.go.jp/en/jdf/no131/specialfeature.html) (distinction between baseline `F-4EJ` and November 1989 `F-4EJ Kai` upgrade with `AN/APG-66J` radar and expanded weapons)
4. J-STAGE / Mitsubishi Heavy Industries, [Historical Overview of Defense Aircraft Production in Japan (2025)](https://www.jstage.jst.go.jp/article/rihgat/2025/1/2025_25/_pdf/-char/en) (138 MHI license-built `F-4EJ` deliveries 1972–May 1981 and Nov 1989 `F-4EJ Kai` delivery)
5. SIPRI, [SIPRI Yearbook 1978](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201978.pdf), [SIPRI Yearbook 1979](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201979.pdf), [SIPRI Yearbook 1981](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201981.pdf), and [SIPRI Yearbook 1991](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201991.pdf) (Japanese `AIM-9E`, `AIM-9P` 1978+ procurement, Mitsubishi Electric license-built `AIM-7E`, and `F-15J`/`F-4EJ Kai` `AIM-9L`/`AIM-7F/M` allocation)
6. Congressional Budget Office, [Past Trends in Procurement of Air Intercept Missiles (1982)](https://www.cbo.gov/sites/default/files/cbofiles/ftpdocs/51xx/doc5103/doc20-entire.pdf) (confirms `AIM-7E-4` was strictly a USN F-14A `AN/AWG-9` Sparrow variant)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 5 loadouts plus `DateBased_*` tooltips on 2026-12-30: confirmed `Source: Historical Aircraft Loadouts`, 639 rounds 20 mm, 20 chaff, `AIM-7E` and `AIM-9E`/`1978: AIM-9P` tooltips, gull-gray `usn_tank_600_f-4j`/`usn_tank_370_f-4j` fit across `Default`/`AirToAir`/`AirToAirLongRange`/`Ferry`, clean `Empty`, and zero clipping across all angles, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
