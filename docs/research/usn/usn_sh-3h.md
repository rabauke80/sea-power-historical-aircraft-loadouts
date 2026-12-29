# Research Dossier: `usn_sh-3h` (Sikorsky SH-3H Sea King)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usn_sh-3h` (`original/aircraft/usn_sh-3h.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1975|2006` (`original/aircraft/usn_sh-3h_squadrons.ini`; design contract July 1971, first flight April 1972 per NAVAIR 00-110AH3-3, fleet entry 1973 with HS-7 aboard USS Saratoga, last active carrier ASW deployments ~1995, ceremonial reserve SH-3H retirement 27 January 2006)
- **Modeled Variant:** Sikorsky SH-3H Sea King carrier inner-zone ASW helicopter (`AN/AQS-13E` dipping sonar, `AN/ASQ-81(V)2` towed MAD, RWR/ESM, internal chaff dispenser, 12 integral aft-fuselage Size A sonobuoy launch tubes)
- **Mod Override File:** `mod/aircraft/usn_sh-3h.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | `0,usn_mk44_air\|1970,usn_mk46_air\|1980,usn_mk46_mod5_air` | **`0,usn_mk44_air\|1970,usn_mk46_air\|1979,usn_mk46_mod5_air`** | `usn_mk44_air`: - / 1959; `usn_mk46_air` (Mod 2): 1967 / 1970; `usn_mk46_mod5_air` (NEARTIP): **1979 / 1984** | NAVAIR 00-110AH3-3 (Apr 1972) designates `2 MK-46` as the primary SH-3H ASW load; Mk 46 had fully replaced Mk 44 in U.S. Navy service by 1978 (USNI Proceedings, Nov 1978). Mk 46 Mod 5 NEARTIP met major performance goals and received approval for service use by early 1979 (GAO PSAD-79-64, 25 Apr 1979; USNI Proceedings Nov 1978 FY 1979 operational schedule), aligning directly with Sea Power's `IOCDate=1979`. |
| `DateBased_Buoy1` | `0,usn_ssq-41\|1980,usn_ssq-53` | **Unchanged** | `usn_ssq-41`: - / 1965; `usn_ssq-53` (DIFAR): 1972 / **1980** | Early SH-3H (1972 SAC) carried `AN/ARR-52A(V)` receiver; autonomous onboard DIFAR/DICASS processing arrived with `AN/ARR-75` and `AN/AQS-13E` Sonar Data Computer (VX-1 OPEVAL Apr 1979 per DTIC ADA075840; `AQS-13E` service entry 1981 per Forecast International), matching `FOCDate=1980`. |
| `DateBased_Buoy2` | `0,usn_ssq-47\|1982,usn_ssq-62` | **Unchanged** | `usn_ssq-47`: - / 1968; `usn_ssq-62` (DICASS): 1980 / 1983 | `AN/SSQ-62` DICASS received Navy Approval for Service Use in June 1980 (DTIC ADA597432); `1982` sits inside `1980–1983` IOC–FOC immediately after `AQS-13E` 1981 service entry. |
| `DateBased_Buoy3` | `0,usn_ssq-41\|1972,usn_ssq-53\|1983,usn_ssq-77` | **Unchanged** | `usn_ssq-53`: 1972 / 1980; `usn_ssq-77` (VLAD): 1980 / 1986 | Pre-1980 SH-3H relayed DIFAR buoys to carrier ASWOC via `AN/AKT-22` data link (NAVAIR 00-110AH3-3 p. 3); `AN/SSQ-77A` VLAD received ASU June 1980 and entered production in 1981 (DTIC ADA597432), matching `1983` within `1980–1986` IOC–FOC. |

## Hardpoint Mapping

Per the official April 1972 NAVAIR SH-3H Standard Aircraft Characteristics (`NAVAIR 00-110AH3-3`, pp. 2–6) and `NAVEDTRA 14030` (Ch. 7, pp. 7-16 & 7-18), the SH-3H has empty weight `13,892 lb`, basic ASW operating weight `14,809 lb`, maximum takeoff/landing weight **`21,000 lb`** (`0 fpm` OGE hover ceiling at MTOW with `1,576 lb` payload), **4 fixed external launching points** (forward pair for primary ASW ordnance or auxiliary tanks; aft pair for `AN/ALE-37` chaff pods), and **12 integral Size A free-fall sonobuoy launcher tubes** in the aft fuselage floor (2 rows of 6 at `y = 0`).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usn_sh-3h.ini` |
|---|---|---|---|
| `Station1` | Forward Port Launching Point | Left Stub Wing / Sponson | `DateBased_Torpedo\|MK46`, `usn_mk54_dc\|MK46` |
| `Station2` | Forward Starboard Launching Point | Right Stub Wing / Sponson | `DateBased_Torpedo\|MK46`, `usn_mk54_dc\|MK46` |
| `Station3` | Integral Sonobuoy Launcher (Row 1, 6 Size A tubes) | Aft Fuselage Floor (`y=0, z=-0.0478`) | `DateBased_Buoy1\|Sonobuoys` |
| `Station4` | Aft Port Launching Point | Rear Fuselage Left | Unused in mod (real SH-3H mounted `AN/ALE-37` chaff pod per `NAVAIR 00-110AH3-3`, not torpedoes/depth bombs) |
| `Station5` | Aft Starboard Launching Point | Rear Fuselage Right | Unused in mod (real SH-3H mounted `AN/ALE-37` chaff pod per `NAVAIR 00-110AH3-3`, not torpedoes/depth bombs) |
| `Station6`–`Station7` | *(None — vanilla IRINA what-if B-8M1 mounts)* | Forward Sponson (alternate) | Unused in mod |
| `Station8` | Integral Sonobuoy Launcher (Row 2 inner, 4 Size A tubes) | Aft Fuselage Floor (`y=0, z=-0.0452`) | `DateBased_Buoy2\|SonobuoysActive` |
| `Station9` | Integral Sonobuoy Launcher (Row 2 outer, 2 Size A tubes) | Aft Fuselage Floor (`y=0, z=-0.0452`) | `DateBased_Buoy3\|SonobuoysVLAD`, `DateBased_Buoy2\|SonobuoysVLAD` |

Note on first-order payload & sonobuoy check: Vanilla `usn_sh-3h.ini` stacked a second phantom layer of 12 buoys inside the cabin (`y = 0.01`) for 24 total. Partitioning the 12 exact `y = 0` floor tubes cleanly (`6 + 4 + 2`) with `2x Mk 46` (`~1,016 lb`) + `12x Size A sonobuoys` (`~240–300 lb`) + markers/launchers (`~250 lb`) yields `~1,506–1,566 lb` total payload, directly matching the `1,576 lb` SAC Basic ASW Mission payload.

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | Unchanged | `HISTORICAL_VERIFIED` | Standard clean configuration. |
| `Default` | - | `2x Torpedo` (Stn 1, 2) + **`2x Mk 54 DC` (Stn 4, 5)** + `24` buoys (`~2,250 lb`) | **`2x DateBased_Torpedo` (Stn 1, 2)** + **`12` buoys** (`6 B1` + `4 B2` + `2 B3`) | `HISTORICAL_VERIFIED` | Hidden fallback. Removes overweight unauthorized simultaneous `2x Mk 54` on aft chaff stations and phantom cabin buoy stack; matches SAC Basic ASW Mission (`2x Mk 46` and 12 Size A tubes). |
| `ASW` | - | `2x Torpedo` (Stn 1, 2) + **`2x Mk 54 DC` (Stn 4, 5)** + `24` buoys (`~2,250 lb`) | **`2x DateBased_Torpedo` (Stn 1, 2)** + **`12` buoys** (`6 B1` + `4 B2` + `2 B3`) | `HISTORICAL_VERIFIED` | Exact match to `NAVAIR 00-110AH3-3` Basic ASW Mission (`1,576 lb` payload) and `NAVEDTRA 14030` 12 integral Size A tubes. |
| `ASWKiller` | - | `2x Torpedo` (Stn 1, 2) + **`2x hardcoded Mk 44` (Stn 4, 5)** + `16` buoys | **`2x DateBased_Torpedo` (Stn 1, 2)**, **0 buoys** | `HISTORICAL_VERIFIED` | Eliminates obsolete hardcoded `Mk 44` in 1975–2006 service; matches SAC `2x Mk 46` and vanilla `loadout_names.ini` `"ASW weapons only"`. |
| `ASWHunter` | - | `24` buoys (`12 B1` + `8 B2` + `4 B3`), 0 weapons | **`12` buoys** (`6 B1` + `4 B2` + `2 B3`), 0 weapons | `HISTORICAL_VERIFIED` | Exact 12 integral Size A tubes per `NAVEDTRA 14030`; unarmed for hover and endurance margin. |
| `ASWHunterLight` | - | `12` passive buoys (`8 B1` + `4 B1`, **0 active**) | **`8` buoys** (`6 B1` + `2 B2`), 0 weapons | `HISTORICAL_VERIFIED` | Restores active sonobuoys and makes light hunter strictly lighter than 12-tube `ASWHunter`. |
| `ASWBomb` | - | **`4x Mk 54 DC` (Stn 1, 2, 4, 5)** + `16` buoys | **`2x usn_mk54_dc` (Stn 1, 2)** + **`12` buoys** (`6 B1` + `4 B2` + `2 B3`) | `HISTORICAL_VERIFIED` | Matches `NAVAIR 00-110AH3-3` Alternate Armament (`2 MK-54 (Mod 1) Depth Bombs`) and 12 integral Size A tubes. |

## Vanilla Asset Gaps Logged

See `docs/ASSET_GAPS.md` for full entries:
- `B57` / `Mk 101` nuclear depth bombs (`1x`, certified through September 1991 PNI withdrawal) — `OMITTED` (no nuclear depth bombs in vanilla `ammunition/`).
- `2x 110 US gal` SH-3H droppable auxiliary external fuel tanks (forward stations, NAVAIR 00-110AH3-3 pp. 2–3) — `OMITTED` (no SH-3H external tank in vanilla `ammunition/`; prevents `Ferry` / `ASWLongRange`).
- `Mk 50` Barracuda lightweight torpedo (late-service overlap ~1991–1995) — `OMITTED`.
- `2x AN/ALE-37` aft chaff dispenser pods (ASMD mission, NAVAIR 00-110AH3-3 pp. 3–4) — `OMITTED` as external pod store (chaff modeled internally via `WeaponSystem2`, 30 rounds).
- `AN/SSQ-50` CASS active sonobuoy (DTIC ADA075840 Table 2) — `OMITTED` (`usn_ssq-47` represents pre-DICASS active buoys).

## Primary & Accredited Sources

1. Naval Air Systems Command (NAVAIR), [NAVAIR 00-110AH3-3: Standard Aircraft Characteristics — Navy Model SH-3H Aircraft (April 1972)](https://www.aahs-online.org/images/Navy_SAC/SH-3H.pdf) (indexed on [HyperWar USN SAC Index](https://www.ibiblio.org/hyperwar/USN/SAC/))
2. U.S. Navy, [NAVEDTRA 14030: Aviation Electronics Technician 1 (Organizational), Chapter 7](https://legacy.maritime.org/doc/pdf/aviationET.pdf) — [SH-3 Series Helicopter Sonobuoy Launcher (p. 7-16)](https://navyaviation.tpub.com/14030/css/Sh-3-Series-Helicopter-Sonobuoy-Launcher-180.htm) and [Helicopter Kill Store System (p. 7-18)](https://navyaviation.tpub.com/14030/css/Helicopter-Kill-Store-System-182.htm)
3. Norman Polmar, [Ships and Aircraft of the U.S. Fleet: Torpedoes (USNI Proceedings, November 1978)](https://www.usni.org/magazines/proceedings/1978/november/ships-and-aircraft-us-fleet-torpedoes) (Mk 46 full replacement of Mk 44; Mk 46 Mod 5 NEARTIP FY 1979 schedule)
4. U.S. General Accounting Office (GAO), [PSAD-79-64 (25 April 1979)](https://www.gao.gov/assets/psad-79-64.pdf) (Mk 46 NEARTIP approval for service use)
5. Naval Ocean Systems Center (NOSC), [Fifty Years of Research and Development (DTIC ADA297575)](https://apps.dtic.mil/sti/pdfs/ADA297575.pdf) (Mk 44 and Mk 46 / NEARTIP history)
6. U.S. Naval War College, [Offshore Rig SH-3H ASW Study (DTIC ADA075840, 9 April 1979)](https://apps.dtic.mil/sti/tr/pdf/ADA075840.pdf) (SH-3H `AQS-13E` / Sonar Data Computer VX-1 OPEVAL and Table 2 sonobuoy processing)
7. DTIC, [The Evolution of the Sonobuoy from World War II to the Cold War (ADA597432)](https://apps.dtic.mil/sti/tr/pdf/ADA597432.pdf) (`SSQ-53` DIFAR, `SSQ-62` DICASS, `SSQ-77A` VLAD timelines)
8. Forecast International, [Airborne Electronics Forecast — AN/AQS-13(V)](https://www.forecastinternational.com/archive/disp_pdf.cfm?DACH_RECNO=1631) (`AQS-13E` 1981 SH-3H introduction and sonobuoy compatibility)
9. Secretary of the Navy FOIA Reading Room, [USS Thresher Interim Release 5 Pt. 2 — Cold War ASW Helicopter History](https://www.secnav.navy.mil/foia/readingroom/HotTopics/THRESHER%20RELEASE/USS%20Thresher%20Interim%20Release%205%20pt%202(RS)_Part1.pdf) (`SH-3H` overweight/endurance limitation, `Mk 46` / `Mk 54` context)
10. Stockholm International Peace Research Institute (SIPRI), [SIPRI Yearbook 1991](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201991.pdf) and [SIPRI Yearbook 1992](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201992.pdf) (SH-3D/H B57 nuclear depth bomb certification and September 1991 withdrawal)
11. Naval History and Heritage Command (NHHC), [United States Naval Aviation 1910–1995, Part 11](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/pdf/part11.pdf) and [Part 12](https://www.history.navy.mil/content/dam/nhhc/research/histories/naval-aviation/pdf/PART12.PDF) (SH-60F replacement timeline for SH-3H)
12. NAVAIR News Release, [Last Navy UH-3H Retirement (December 2009)](https://www.navair.navy.mil/node/10246)

## In-Game Verification

- **Automated validation:** Passed `scripts/validate_mod.ps1` (0 errors, 4 aircraft overrides checked) and synced via `scripts/sync_to_game.ps1` on 2026-12-28.
- **Visual / Unit Reference check:** Verified in-game on 2026-12-28 (`2026-12-28_session_10.html`, 0 errors/warnings for `usn_sh-3h` or `rubbeldiekatz`) across all 7 Unit Reference views (`Default`, `ASW`, `ASWKiller`, `ASWHunter`, `ASWHunterLight`, `ASWBomb`, `Empty`) at mission date `1985-05-09`: `Source: Historical Aircraft Loadouts` active; `Default` & `ASW` mount `2x Mk-46 Mod 5*` on forward Stn 1, 2 with clean aft stations and all 12 integral `y = 0` floor sonobuoy tubes visibly filled (`6 AN/SSQ-53*`, `4 AN/SSQ-62*`, `2 AN/SSQ-77*`); `ASWKiller` mounts `2x Mk-46 Mod 5*` only with all 12 floor tubes visibly empty and no hardcoded `Mk-44`; `ASWHunter` fills all 12 floor tubes cleanly unarmed; `ASWHunterLight` fills 8 symmetric floor tubes (`6 AN/SSQ-53*` + `2 AN/SSQ-62*`) with the 4 inner Row-2 tubes visibly empty; `ASWBomb` mounts `2x Mk-54` depth bombs cleanly on forward Stn 1, 2 + 12 filled floor tubes; `Empty` is clean. All four `DateBased_*` hover tooltips verified in-game: `Mk-46 Mod 5*` (`Mk-44`, `1970: Mk-46 Mod 2`, `1979: Mk-46 Mod 5`), `AN/SSQ-53*` (`AN/SSQ-41`, `1980: AN/SSQ-53`), `AN/SSQ-62*` (`AN/SSQ-47`, `1982: AN/SSQ-62`), and `AN/SSQ-77*` (`AN/SSQ-41`, `1972: AN/SSQ-53`, `1983: AN/SSQ-77`).
