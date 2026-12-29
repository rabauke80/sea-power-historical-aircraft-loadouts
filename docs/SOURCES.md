# Master Source Hierarchy and Bibliography

All aircraft loadout entries in this mod adhere to the project's strict non-inference policy: every claim must trace back to a verifiable external source or direct inspection of Sea Power v0.9.3 game files.

## Source Tier Hierarchy (Strict Order of Precedence)

| Tier | Source Class | Examples | Permissible Use |
|---|---|---|---|
| **Tier 1 (Primary Official)** | Operator flight, weapons, and tactical manuals; official government/military archives | USN NATOPS (`NAVAIR 01-*`), SAC (`NAVAIR 00-110*`), USAF `-1` / `-34-1-1` Tactical Manuals, RN/RAF Air Publications (`AP 101B-*`), Soviet RLE/armament manuals, declassified DoD/MoD/GAO/DTIC reports, official parliamentary records | Authoritative proof for `HISTORICAL_VERIFIED` |
| **Tier 2 (Primary Visual & Documentary)** | Dated operational/combat photography, official service historical commands, and squadron histories | NHHC, NNAM, NARA, IWM, RAF Museum, DVIDS, official unit histories and cruise books | Confirms operational carriage, dates, and station symmetry; pairs with Tier 1 for `HISTORICAL_VERIFIED` |
| **Tier 3 (Authoritative Secondary)** | Defense-historian monographs citing primary archives and contemporaneous technical reference works | Friedman, Polmar, Fomin, Markovskiy & Perov, Gordon & Komissarov, Osprey Combat Aircraft / Duel (where citing primary logs), Forecast International, Jane's All the World's Aircraft, SIPRI Yearbook | Acceptable for `HISTORICAL_VERIFIED` when corroborated by >=2 independent Tier 3 sources or a Tier 1/2 source; single-source Tier 3 claims without primary citation are flagged `AUTHENTIC_FLAGGED` |
| **Tier 4 (Disallowed as Sole Evidence)** | Wikipedia, forums, other video game wikis (DCS, War Thunder, CMO), AI summaries, unattributed blogs | Wikipedia articles, Reddit threads, modeling forums | **Never cited in dossiers or `docs/ASSET_GAPS.md`.** May only be used as a discovery index to locate Tier 1–3 references. |

## Platform & Modding Baseline References

- **Local Sea Power v0.9.3 (Build 261116) files audited (read-only):** `changelog.txt`, `StreamingAssets/original/_info.ini`, `StreamingAssets/original/language_en/loadout_names.ini`, `StreamingAssets/original/language_en/aircraft_names.ini`, `StreamingAssets/original/aircraft/*.ini` (all 143 vanilla aircraft), `StreamingAssets/original/ammunition/*.ini` (all 471 munitions), `StreamingAssets/original/missions/**/*.ini`, and `Sea Power_Data/Managed/Seapower-Scripts.dll`.
- Valve — [Steam Subscriber Agreement (Sections 6.A & 6.B)](https://store.steampowered.com/agreement)
- Valve — [Steam Online Conduct](https://store.steampowered.com/online_conduct/)
- Valve — [Rules and Guidelines For Steam: Discussions, Reviews, and User Generated Content](https://help.steampowered.com/en/faqs/view/6862-8119-C23E-EA7B)
- Valve — [Steamworks Documentation: Steam Workshop](https://partner.steamgames.com/doc/features/workshop)
- Valve — [Steam Support: User-Generated Content Approval](https://help.steampowered.com/en/wizard/HelpWithUGCSubmission/)
- Triassic Games — [Sea Power EA Manual (Mod Manager & Steam Workshop)](https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1286220/manuals/9d1acaf69b93dc4b95044ce5894476713ea1bb0e/SeaPower_Manual_en003.pdf?t=1773348754)
- Triassic Games — [How to Set Game Version Compatibility for Mods (`_info.ini`)](https://steamcommunity.com/app/1286220/discussions/3/592904149587412154/)
- Triassic Games — [Sea Power v0.9.0 Release Notes (File Layers & Weapon Rotation)](https://store.steampowered.com/news/app/1286220/view/671759271402144728)
- Triassic Games — [Sea Power Steam Workshop Policy Update (Dec 21, 2026)](https://steamcommunity.com/app/1286220/eventcomments/358763165797853042) and [Console & PC Gaming Coverage](https://consolepcgaming.com/sea-power-workshop-dll-mods-will-need-public-source-code-starting-jan-1/)
- Community Reference — [Sea Power Kitbashing Guide (INI Meta-Commands and Station Offsets)](https://steamcommunity.com/sharedfiles/filedetails/?id=3369747503)

## Verified Tier 1 Flight Manuals (Vanilla Missing-Ferry External-Tank Cases)

Three tank-capable vanilla aircraft (`usn_s-3a`, `usaf_f-15a`, and `iaf_f-4e_kurnass`) omit `[WeaponSystem*Ferry]` in vanilla Sea Power v0.9.3. The following Tier 1 NATOPS / USAF Flight Manual page citations are directly verified for `usn_s-3a` (implemented) and pre-indexed for the upcoming `usaf_f-15a` and `iaf_f-4e_kurnass` audits:

| Aircraft ID | Tier 1 Publication | Exact Section & Page Citations | Verified External-Tank Configuration |
|---|---|---|---|
| `usn_s-3a` | U.S. Navy, [NAVAIR 01-S3AAB-1: NATOPS Flight Manual, Navy Model S-3B Aircraft (15 Sep 2000; incl. Part XII Ch. 41 S-3A Differences)](https://www.docdroid.net/file/download/XAkWFov/lockheed-s-3b-viking-flight-manual-pdf.pdf) | **p. 1-3** (General Arrangement: `AUXILIARY FUEL TANK (AERO-1D) OR WING STORES`); **Section 2.4, p. 2-26** (`FUEL SYSTEM`); **p. 2-27** (`Figure 2-16. Fuel Quantity Data`); **Section 2.4.3, pp. 2-30–2-31** (`External Fuel System` & transfer); **Section 4.4** (`Aero-1D Fuel Tank Limits`) | Two droppable 300.0 US gal (`1,950–2,040 lb` usable each after in-flight refueling; `265 gal` ground-refueled per 7-deg pylon decline) Aero-1D external tanks on left/right underwing pylons (`W5`/`W6`) inboard of each wing fold. |
| `usaf_f-15a` | U.S. Air Force, [T.O. 1F-15A-1: Flight Manual, USAF Series F-15A/B/C/D Aircraft Block 7 and Up (15 Jan 1984, Change 5, 1 Mar 1986)](https://archive.org/details/f-15-a-b-c-d-block7-flight-manual) | **Section I, p. 1-2** (`GROSS WEIGHT`: full internal + CL tank `45,000 lb`, + 2 wing tanks `54,000 lb`); **Section I, pp. 1-9–1-10** (`AIRCRAFT FUEL SYSTEM` / `TRANSFER`); **Section I, p. 1-13** (`Figure 1-4 (Sheet 1 of 2): FUEL QUANTITIES (F-15A/B)`); **Section I, p. 1-16** (`EXTERNAL TANK JETTISON SYSTEM`: Stations 2, 5, 8) | Three interchangeable 600-gal (nominal 610-gal) external tanks on left inboard wing (`Station 2`), centerline (`Station 5`), and right inboard wing (`Station 8`), yielding `23,350 ± 650 lb` total usable fuel at `6.5 lb/gal` JP-4 (`24,480 ± 650 lb` at `6.8 lb/gal` JP-5). |
| `iaf_f-4e_kurnass` | U.S. Air Force, [T.O. 1F-4E-1: Flight Manual, USAF Series F-4E Aircraft (1 Feb 1979)](https://archive.org/details/f-4e-1-flight-manual) | **Section I, pp. 1-1–1-2** (`GROSS WEIGHT`: full internal + 3 external tanks & Aero-27A rack `53,500–55,000 lb` Blk 35/41/50); **Section I, p. 1-10** (`AIRCRAFT FUEL SYSTEM`); **Section I, p. 1-12** (`Figure 1-4: FUEL QUANTITY DATA TABLE`) | Two 370-gal external wing drop tanks (`740 gal` / `4,810 lb` usable combined) plus one 600-gal fuselage centerline tank (`600 gal` / `3,900 lb` usable), yielding `3,258 gal` / `21,178 lb` usable thru Block 40 and `3,195 gal` / `20,768 lb` usable Block 41 and up (`6.5 lb/gal` JP-4). |

## Per-Aircraft Bibliographies

To keep every citation tied directly to its exact loadout and station evidence without duplication, full per-aircraft bibliographies live inside each dossier under `docs/research/` and are indexed automatically in [`docs/VERIFICATION_MATRIX.md`](VERIFICATION_MATRIX.md).
