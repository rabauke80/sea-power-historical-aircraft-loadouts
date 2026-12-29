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

## Per-Aircraft Bibliographies

To keep every citation tied directly to its exact loadout and station evidence without duplication, full per-aircraft bibliographies live inside each dossier under `docs/research/`:

- **Phase 1 (Complete):**
  - [`usn_f-14a`](research/usn/usn_f-14a.md) — Grumman F-14A Tomcat (USN)
  - [`usn_a-6e`](research/usn/usn_a-6e.md) — Grumman A-6E TRAM Intruder (USN)
  - [`rn_frs1`](research/rn/rn_frs1.md) — BAe Sea Harrier FRS.1 (Royal Navy)
  - [`usn_sh-3h`](research/usn/usn_sh-3h.md) — Sikorsky SH-3H Sea King (USN)
  - [`wp_su-24m`](research/wp/wp_su-24m.md) — Sukhoi Su-24M Fencer-D (VVS / AV-MF)
- **Phases 2–5:** Indexed automatically via [`docs/VERIFICATION_MATRIX.md`](VERIFICATION_MATRIX.md) as each aircraft is completed.
