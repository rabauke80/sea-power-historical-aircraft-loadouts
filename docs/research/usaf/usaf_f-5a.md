# Research Dossier: `usaf_f-5a` (F-5A)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usaf_f-5a` (`original/aircraft/usaf_f-5a.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1962` (`original/aircraft/usaf_f-5a_squadrons.ini`, 26 squadrons across US, Greece, Netherlands, Norway, Philippines, South_Vietnam, Spain, and Turkey)
- **Modeled Variant:** Northrop F-5A Freedom Fighter light tactical fighter-bomber (first production deliveries 1964, MAP/NATO/SEATO service 1964–1990s). Fitted with two nose-mounted `M39` 20 mm revolver cannons (`280` rounds per gun, `560` total), optical gun/bomb sight, `AN/ARW-77` Bullpup command-guidance transmitter, and zero internal chaff/flare dispensers. Upstream vanilla base-asset bugs (`EmptyMass=4392.0` copied from F-5E, liter-valued `MaxFuel=2146.0`, and missing `ammunition_names.ini` localization for `usaf_tank_150_f-5a` and `usn_lau-3a`) are logged in `docs/GAME_BUGS.md`; Norwegian F-5A(G) `AGM-119 Penguin` anti-ship missile is logged as `OMITTED` in `docs/ASSET_GAPS.md`. All 5 vanilla mission contracts (`Intro\02 Narvik Counterattack 1985.ini`, `NATO\Dangerous Straits 1985.ini`, and `PLAN\PLAN 04 Escape from the Sulu Sea.ini`) are preserved.
- **Mod Override File:** `mod/aircraft/usaf_f-5a.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usaf_aim-9e\|1985,usaf_aim-9p` | `0,usn_aim-9b\|1967,usaf_aim-9e\|1974,usaf_aim-9j\|1978,usaf_aim-9p` | `usn_aim-9b`: 1955 / 1958; `usaf_aim-9e`: - / 1967; `usaf_aim-9j`: 1972 / 1975; `usaf_aim-9p`: - / 1978 | Early 1962–1966 F-5As carried `AIM-9B` (`GAR-8`) on wingtip rails rather than `AIM-9E` (`FOCDate=1967`), then upgraded sequentially through `AIM-9E` (`1967`), `AIM-9J` (`1974`), and export-standard `AIM-9P` (`1978`, correcting vanilla's 7-year delay to `1985`) ([DTIC ADA057002](https://archive.org/details/DTIC_ADA057002); [NASA CR-96008](https://jsbsim.sourceforge.net/NASA_CR-96008.pdf); [USAF AIM-9 Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104557/aim-9-sidewinder/)). |
| `LoadoutDate_StrikePrecision` | Un-gated | `1965` | `usn_agm-12b`: - / 1965 | Aligns `StrikePrecision` (`2x usn_agm-12b` Bullpup) with `usn_agm-12b` `FOCDate=1965` and Norwegian/MAP F-5A Bullpup introduction (1965–1966) while preserving the 1980s `PLAN 04 Escape from the Sulu Sea.ini` mission contract ([DTIC ADA057002](https://archive.org/details/DTIC_ADA057002)). |

## Hardpoint Mapping

Per [DTIC ADA057002](https://archive.org/details/DTIC_ADA057002) and [NASA CR-96008](https://jsbsim.sourceforge.net/NASA_CR-96008.pdf), the F-5A has an empty weight of `8,085 lb` (`3,667 kg`), internal usable fuel of `583 US gal` (`3,790 lb` / `1,719 kg` JP-4), and maximum takeoff weight of `20,677 lb` (`9,380 kg`). External carriage spans seven hardpoints: two wingtip stations mounting either `AIM-9` launch rails or non-droppable `50 US gal` wingtip tanks (`2 × 50 US gal = 100 US gal` = `295 kg` JP-4 / `308 kg` JP-5, modeled as `Fuel=310` kg at Sea Power's `3.10 kg/US gal` F-5 drop-tank density matching `usaf_tank_150_f-5a`'s `465 kg / 150 gal`, correcting vanilla's `Fuel=368`), two outboard wing pylons (`W.S. 114.5`, rated `750 lb`), two wet inboard wing pylons (`W.S. 85`, rated `1,000 lb` or `150 US gal` tank), and one wet centerline pylon (`2,000 lb` or `150 US gal` tank).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usaf_f-5a.ini` |
|---|---|---|---|
| `Station1` | Station 1 (Wingtip) | Left Wingtip | `DateBased_Sidewinder` (or `50 US gal` wingtip tank via `Tip_Tanks` + `Fuel=310`) |
| `Station2` | Station 7 (Wingtip) | Right Wingtip | `DateBased_Sidewinder` (or `50 US gal` wingtip tank via `Tip_Tanks` + `Fuel=310`) |
| `Station3` | Station 2 (W.S. 114.5) | Left Outer Wing | `usn_mk-82`, `usn_agm-12b`, `usn_lau-3a\|LAU-3` |
| `Station4` | Station 6 (W.S. 114.5) | Right Outer Wing | `usn_mk-82`, `usn_agm-12b`, `usn_lau-3a\|LAU-3` |
| `Station5` | Station 3 (W.S. 85, wet) | Left Inner Wing | `usaf_tank_150_f-5\|WingFT`, `usn_mk-82` |
| `Station6` | Station 5 (W.S. 85, wet) | Right Inner Wing | `usaf_tank_150_f-5\|WingFT`, `usn_mk-82` |
| `Station7` | Station 4 (Centerline, wet) | Centerline | `usaf_tank_150_f-5a\|CenterFT` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Unchanged (Clean) | `HISTORICAL_VERIFIED` | Clean airframe hiding `Tip_Tanks,IRM_Rails,Outer_Pylons,Inner_Pylons,Centerline_Pylon` with internal `2x M39` (`560` rds) ([DTIC ADA057002](https://archive.org/details/DTIC_ADA057002)). |
| `Ferry` | - | 2x `usaf_tank_150_f-5\|WingFT` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=368` | 2x `usaf_tank_150_f-5\|WingFT` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=310` | `HISTORICAL_VERIFIED` | Maximum 5-tank ferry configuration (`3x 150 US gal` pylon tanks + `2x 50 US gal` wingtip tanks = `550 US gal` external fuel; corrected tip-tank fuel from `368` to `310` kg) per [DTIC ADA057002](https://archive.org/details/DTIC_ADA057002) and [NASA CR-96008](https://jsbsim.sourceforge.net/NASA_CR-96008.pdf). |
| `Default` | - | 2x `DateBased_Sidewinder` + 1x `usaf_tank_150_f-5a\|CenterFT` | 2x `DateBased_Sidewinder` + 1x `usaf_tank_150_f-5a\|CenterFT` (reconciled chain) | `HISTORICAL_VERIFIED` | Standard tactical CAP/intercept configuration (`2x AIM-9B/E/J/P` + centerline 150-gal tank) per [DTIC ADA057002](https://archive.org/details/DTIC_ADA057002). |
| `AirToAir` | - | 2x `DateBased_Sidewinder` + 1x `usaf_tank_150_f-5a\|CenterFT` | 2x `DateBased_Sidewinder` + 1x `usaf_tank_150_f-5a\|CenterFT` (reconciled chain) | `HISTORICAL_VERIFIED` | Standard single-tank air-to-air configuration matching `Default` ([DTIC ADA057002](https://archive.org/details/DTIC_ADA057002)). |
| `AirToAirLongRange` | - | 2x `DateBased_Sidewinder` + 2x `usaf_tank_150_f-5\|WingFT` + 1x `usaf_tank_150_f-5a\|CenterFT` | 2x `DateBased_Sidewinder` + 2x `usaf_tank_150_f-5\|WingFT` + 1x `usaf_tank_150_f-5a\|CenterFT` (reconciled chain) | `HISTORICAL_VERIFIED` | Standard 3-tank long-range CAP/escort configuration preserving `NATO\Dangerous Straits 1985.ini` ([DTIC ADA057002](https://archive.org/details/DTIC_ADA057002); [NASA CR-96008](https://jsbsim.sourceforge.net/NASA_CR-96008.pdf)). |
| `Strike` | - | 4x `usn_mk-82` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=368` | 4x `usn_mk-82` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=310` | `HISTORICAL_VERIFIED` | Standard conventional strike load (`4x 500-lb Mk-82` on `750 lb` outer and `1,000 lb` inner pylons + centerline 150-gal + 50-gal tip tanks; preserves `PLAN 04 Escape from the Sulu Sea.ini`) per [NASA CR-96008](https://jsbsim.sourceforge.net/NASA_CR-96008.pdf). |
| `StrikeLongRange` | - | 2x `usn_mk-82` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=368` | 2x `usn_mk-82` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=310` | `HISTORICAL_VERIFIED` | Reduced-drag extended-range strike load (`2x Mk-82` inboard with outer pylons removed + centerline 150-gal + 50-gal tip tanks; preserves `Intro\02 Narvik Counterattack 1985.ini` and `PLAN 04 Escape from the Sulu Sea.ini`) per [NASA CR-96008](https://jsbsim.sourceforge.net/NASA_CR-96008.pdf). |
| `StrikePrecision` | 1965 | 2x `usn_agm-12b` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=368` | 2x `usn_agm-12b` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=310` | `HISTORICAL_VERIFIED` | `2x AGM-12B Bullpup` (`571 lb` each < `750 lb` W.S. 114.5 outboard limit) + centerline 150-gal + 50-gal tip tanks, guided via `AN/ARW-77` transmitter; date-gated to `1965` and preserves `PLAN 04 Escape from the Sulu Sea.ini` ([DTIC ADA057002](https://archive.org/details/DTIC_ADA057002); [NASA CR-96008](https://jsbsim.sourceforge.net/NASA_CR-96008.pdf)). |
| `CAS` | - | 2x `usn_lau-3a\|LAU-3` + 2x `usn_mk-82` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=368` | 2x `usn_lau-3a\|LAU-3` + 2x `usn_mk-82` + 1x `usaf_tank_150_f-5a\|CenterFT` + `Fuel=310` | `HISTORICAL_VERIFIED` | Mixed CAS load (`2x LAU-3/A` 19-tube 2.75-in FFAR pods outboard + `2x Mk-82` inboard with `SalvoFireAmount=usn_mk-82,2` + centerline 150-gal + 50-gal tip tanks) per [DTIC ADA057002](https://archive.org/details/DTIC_ADA057002), [DTIC ADC003627](https://archive.org/details/DTIC_ADC003627), and [DTIC ADA354427](https://archive.org/details/DTIC_ADA354427). |

## Primary & Accredited Sources

1. Office of Air Force History, [DTIC ADA057002: Encyclopedia of US Air Force Aircraft and Missile Systems, Vol. 1 — Post-World War II Fighters 1945–1973](https://archive.org/details/DTIC_ADA057002) (F-5A empty weight `8,085 lb`, internal fuel `583 US gal`, `20,677 lb` MTOW, `50-gal` wingtip tanks, `2x M39` 280 rpg, `AIM-9B`, `AGM-12B`, `LAU-3/A`, and `Mk-82` ordnance)
2. NASA / Northrop Corp., [NASA CR-96008: F-5A Stability and Control Data](https://jsbsim.sourceforge.net/NASA_CR-96008.pdf) (station structural limits: CL `2,000 lb`, W.S. 85 inboard `1,000 lb` / 150-gal tank, W.S. 114.5 outboard `750 lb`, wingtip `GAR-8`/`AIM-9B` or 50-gal tip tanks)
3. U.S. Air Force, [AIM-9 Sidewinder Fact Sheet](https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104557/aim-9-sidewinder/) (`AIM-9B/E/J/P` operational timeline)
4. Air Land Sea Application Center, [DTIC ADA354427: J-Fire Multiservice Procedures (FM 90-20 / AFTTP 3-2.6)](https://archive.org/details/DTIC_ADA354427) (`LAU-3/A` 19-tube 2.75-inch FFAR rocket launcher specifications)
5. Naval Air Systems Command / USAF, [DTIC ADC003627: Air-to-Air Encounters in Southeast Asia Vol. I](https://archive.org/details/DTIC_ADC003627) (1960s operational `LAU-3` 19-tube 2.75-inch rocket pod employment)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across loadouts (`Default`, `AirToAir`, `AirToAirLongRange`, `Strike`, `StrikeLongRange`, `StrikePrecision` `(1965)`, `CAS`, `Ferry`; unchanged vanilla `Empty`) plus `DateBased_Sidewinder` (`AIM-9B / 1967: AIM-9E / 1974: AIM-9J / 1978: AIM-9P`) tooltip on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, `560` 20mm rounds, `50-gal` wingtip tanks on `StrikeLongRange`/`Ferry`, `LAU-3/A` rocket pods on `CAS`, and clean pylon alignment with zero clipping, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
