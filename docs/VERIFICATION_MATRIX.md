# Verification Matrix (143 Vanilla Sea Power Aircraft)

Generated deterministically by `scripts/update_verification_matrix.ps1` from Sea Power v0.9.3 (Build 261116) `original/aircraft/*.ini`, `mod/aircraft/*.ini`, and `docs/research/*/*.md`.

## Summary Counts

| Phase | Scope | Verified / Flagged | Total |
|---:|---|---:|---:|
| 1 | US Naval, Marine & Air Force | 21 | 37 |
| 2 | South Atlantic 1982 & UK Forces | 14 | 24 |
| 3 | Warsaw Pact / Soviet Aviation | 12 | 27 |
| 4 | Allied, Regional & PLA Forces | 4 | 39 |
| **Total (In Scope)** | **Historical Military Aircraft** | **51** | **127** |
| **Excluded** | **9 Civilian (`civ_*`) + 7 Non-Historical** | **-** | **16** |
| **All Vanilla** | **Complete Vanilla Catalog** | **51** | **143** |

## Status Taxonomy

**In-Scope Audit States (127 historical military aircraft):**
- `HISTORICAL_VERIFIED`: Implemented (or verified clean at vanilla defaults) and backed by Tier 1/2 primary sources with full citations.
- `AUTHENTIC_FLAGGED`: Implemented with explicit disclosure where primary documentation is ambiguous or vanilla munitions require an authentic substitute under the vanilla-munitions-only policy.
- `PENDING`: Not yet researched or implemented.

**Excluded From Audit Scope (16 untouched vanilla aircraft, Phase `-`):**
- `EXCLUDED_CIVILIAN`: Civilian airliners and general aviation (`civ_*`); unarmed and excluded from ordnance changes.
- `NON_HISTORICAL_AIRFRAME`: Cancelled, fictional, or what-if airframes; left untouched at vanilla defaults.

## Master Aircraft Table

| Aircraft ID | Vanilla Name | Prefix | Vanilla Loadouts | Modded Loadouts | Date-Gated | Phase | Status | Dossier |
|---|---|---|---:|---:|---|---:|---|---|
| `ara_a-4p` | A-4P | `ara` | 4 | - | No | 2 | `PENDING` | - |
| `ara_a-4q` | A-4Q | `ara` | 5 | - | No | 2 | `PENDING` | - |
| `ara_b-707` | 707 MPA | `ara` | 1 | - | No | 2 | `PENDING` | - |
| `ara_dagger` | Dagger A | `ara` | 4 | - | No | 2 | `PENDING` | - |
| `ara_p-95` | EMB-111A | `ara` | 3 | - | No | 2 | `PENDING` | - |
| `ara_pucara` | IA-58A Pucará | `ara` | 4 | - | No | 2 | `PENDING` | - |
| `ara_s-61d` | S-61D | `ara` | 5 | - | Yes | 2 | `PENDING` | - |
| `civ_707` | 707 Airliner | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `civ_c340` | Light Twin | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `civ_dc-10` | DC-10 Airliner | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `civ_e100` | E100 | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `civ_h700` | Small Bizjet | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `civ_il-18` | Il-18 Airliner | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `civ_il-62` | Il-62 Airliner | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `civ_tu-154` | Tu-154 Airliner | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `civ_v35` | Light Single | `civ` | 0 | - | No | - | `EXCLUDED_CIVILIAN` | - |
| `fab_c-95` | C-95 | `fab` | 3 | - | No | 4 | `PENDING` | - |
| `fr_alouette_ii` | SA.313 | `fr` | 3 | - | No | 4 | `PENDING` | - |
| `fr_alouette_iii` | SA.316 | `fr` | 5 | - | No | 4 | `PENDING` | - |
| `fr_as-350` | AS.350 | `fr` | 1 | - | No | 4 | `PENDING` | - |
| `fr_f1a` | F1A | `fr` | 6 | - | No | 4 | `PENDING` | - |
| `fr_f1c` | F1C | `fr` | 6 | - | No | 4 | `PENDING` | - |
| `fr_f1e` | F1E | `fr` | 6 | - | No | 4 | `PENDING` | - |
| `fr_h700` | Armed Bizjet | `fr` | 2 | - | No | 4 | `PENDING` | - |
| `fr_mirage_iii` | Mirage III | `fr` | 4 | - | No | 4 | `PENDING` | - |
| `fr_sa-321` | SA.321 | `fr` | 3 | - | No | 4 | `PENDING` | - |
| `fr_super_etendard` | Super Etendard | `fr` | 9 | - | No | 4 | `PENDING` | - |
| `iaf_f-4e_kurnass` | F-4E Kurnass | `iaf` | 7 | 7 | Yes | 4 | `HISTORICAL_VERIFIED` | [iaf_f-4e_kurnass.md](research/iaf/iaf_f-4e_kurnass.md) |
| `iaf_md500` | MD500 Lahatut | `iaf` | 1 | - | No | 4 | `PENDING` | - |
| `iqaf_md500` | MD500 | `iqaf` | 3 | - | No | 4 | `PENDING` | - |
| `iriaf_ah-1j` | AH-1J | `iriaf` | 4 | - | No | 4 | `PENDING` | - |
| `iriaf_f-14a` | F-14A IRIAF | `iriaf` | 3 | - | No | 4 | `PENDING` | - |
| `iriaf_f-4d` | F-4D IRIAF | `iriaf` | 6 | 6 | Yes | 4 | `AUTHENTIC_FLAGGED` | [iriaf_f-4d.md](research/iriaf/iriaf_f-4d.md) |
| `iriaf_f-4e` | F-4E IRIAF | `iriaf` | 8 | 7 | Yes | 4 | `HISTORICAL_VERIFIED` | [iriaf_f-4e.md](research/iriaf/iriaf_f-4e.md) |
| `irina_sh-3d` | ASH-3D IRINA | `irina` | 4 | - | No | 4 | `PENDING` | - |
| `jasdf_f-1` | F-1 | `jasdf` | 7 | - | Yes | 4 | `PENDING` | - |
| `jasdf_f-4ej` | F-4EJ | `jasdf` | 2 | 2 | Yes | 4 | `HISTORICAL_VERIFIED` | [jasdf_f-4ej.md](research/jasdf/jasdf_f-4ej.md) |
| `jasdf_t-2` | T-2 | `jasdf` | 2 | - | Yes | 4 | `PENDING` | - |
| `jmsdf_hss-2` | HSS-2 | `jmsdf` | 4 | - | No | 4 | `PENDING` | - |
| `jmsdf_ps-1` | PS-1 | `jmsdf` | 2 | - | No | 4 | `PENDING` | - |
| `jmsdf_us-1` | US-1A | `jmsdf` | 0 | - | No | 4 | `PENDING` | - |
| `pla_f-5` | F-5 Fresco | `pla` | 5 | - | No | 4 | `PENDING` | - |
| `pla_h-6a` | H-6A | `pla` | 3 | - | No | 4 | `PENDING` | - |
| `pla_h-6d` | H-6D | `pla` | 3 | - | No | 4 | `PENDING` | - |
| `pla_j-5` | J-5 Fresco | `pla` | 5 | - | No | 4 | `PENDING` | - |
| `pla_j-7c` | J-7III Fishcan | `pla` | 8 | - | Yes | 4 | `PENDING` | - |
| `pla_q-5` | Q-5 Fantan | `pla` | 3 | - | No | 4 | `PENDING` | - |
| `pla_q-5a` | Q-5A Fantan | `pla` | 3 | - | No | 4 | `PENDING` | - |
| `pla_z-8` | Z-8 | `pla` | 2 | - | No | 4 | `PENDING` | - |
| `plan_sh-5` | SH-5 | `plan` | 4 | - | No | 4 | `PENDING` | - |
| `raaf_f-111c` | F-111C | `raaf` | 7 | - | No | 4 | `PENDING` | - |
| `raaf_n22` | N22 Nomad | `raaf` | 3 | - | No | 4 | `PENDING` | - |
| `raaf_searchmaster_b` | Searchmaster B | `raaf` | 4 | - | No | 4 | `PENDING` | - |
| `raaf_searchmaster_l` | Searchmaster L | `raaf` | 4 | - | No | 4 | `PENDING` | - |
| `raf_gr1` | GR.1 | `raf` | 6 | 5 | Yes | 2 | `HISTORICAL_VERIFIED` | [raf_gr1.md](research/raf/raf_gr1.md) |
| `raf_gr3` | GR.3 | `raf` | 8 | 6 | Yes | 2 | `HISTORICAL_VERIFIED` | [raf_gr3.md](research/raf/raf_gr3.md) |
| `raf_sc-7` | SC.7 Skyvan | `raf` | 0 | - | No | 2 | `PENDING` | - |
| `raf_scout_ah1` | Scout AH.1 | `raf` | 2 | 1 | Yes | 2 | `HISTORICAL_VERIFIED` | [raf_scout_ah1.md](research/raf/raf_scout_ah1.md) |
| `raf_victor` | Victor B.2 | `raf` | 1 | 1 | No | 2 | `HISTORICAL_VERIFIED` | [raf_victor.md](research/raf/raf_victor.md) |
| `raf_victor_k2` | Victor K.2 | `raf` | 1 | - | No | 2 | `HISTORICAL_VERIFIED` | [raf_victor_k2.md](research/raf/raf_victor_k2.md) |
| `raf_vulcan` | Vulcan B.2 | `raf` | 2 | 2 | Yes | 2 | `HISTORICAL_VERIFIED` | [raf_vulcan.md](research/raf/raf_vulcan.md) |
| `ran_a-4g` | A-4G | `ran` | 7 | - | No | 4 | `PENDING` | - |
| `rn_canberra` | Canberra | `rn` | 1 | 1 | No | 2 | `HISTORICAL_VERIFIED` | [rn_canberra.md](research/rn/rn_canberra.md) |
| `rn_frs1` | FRS.1 | `rn` | 4 | 3 | Yes | 2 | `AUTHENTIC_FLAGGED` | [rn_frs1.md](research/rn/rn_frs1.md) |
| `rn_lynx_has2` | Lynx HAS.2 | `rn` | 3 | 3 | Yes | 2 | `AUTHENTIC_FLAGGED` | [rn_lynx_has2.md](research/rn/rn_lynx_has2.md) |
| `rn_nimrod_mr1` | HS.801 MR1 | `rn` | 2 | - | No | 2 | `PENDING` | - |
| `rn_nimrod_mr2` | HS.801 MR2 | `rn` | 4 | - | No | 2 | `PENDING` | - |
| `rn_sea_king_has5` | Sea King HAS.5 | `rn` | 5 | 5 | Yes | 2 | `HISTORICAL_VERIFIED` | [rn_sea_king_has5.md](research/rn/rn_sea_king_has5.md) |
| `rn_wasp_has1` | Wasp HAS.1 | `rn` | 3 | 5 | Yes | 2 | `HISTORICAL_VERIFIED` | [rn_wasp_has1.md](research/rn/rn_wasp_has1.md) |
| `rn_wessex_has1` | Wessex HAS.1 | `rn` | 3 | 5 | Yes | 2 | `HISTORICAL_VERIFIED` | [rn_wessex_has1.md](research/rn/rn_wessex_has1.md) |
| `rn_wessex_has3` | Wessex HAS.3 | `rn` | 6 | 6 | Yes | 2 | `HISTORICAL_VERIFIED` | [rn_wessex_has3.md](research/rn/rn_wessex_has3.md) |
| `rn_wessex_hu5` | Wessex HU.5 | `rn` | 4 | 4 | No | 2 | `AUTHENTIC_FLAGGED` | [rn_wessex_hu5.md](research/rn/rn_wessex_hu5.md) |
| `usaf_b-52d` | B-52D | `usaf` | 2 | - | No | 1 | `PENDING` | - |
| `usaf_b-52g` | B-52G | `usaf` | 3 | - | Yes | 1 | `PENDING` | - |
| `usaf_c-130` | C-130 | `usaf` | 2 | - | No | 1 | `PENDING` | - |
| `usaf_c-141b` | C-141B | `usaf` | 1 | - | No | 1 | `PENDING` | - |
| `usaf_e-3a` | E-3A | `usaf` | 1 | - | No | 1 | `PENDING` | - |
| `usaf_f-15a` | F-15A | `usaf` | 2 | 2 | Yes | 1 | `HISTORICAL_VERIFIED` | [usaf_f-15a.md](research/usaf/usaf_f-15a.md) |
| `usaf_f-15c` | F-15C | `usaf` | 2 | - | Yes | 1 | `HISTORICAL_VERIFIED` | [usaf_f-15c.md](research/usaf/usaf_f-15c.md) |
| `usaf_f-4d` | F-4D | `usaf` | 6 | 6 | Yes | 1 | `HISTORICAL_VERIFIED` | [usaf_f-4d.md](research/usaf/usaf_f-4d.md) |
| `usaf_f-4e` | F-4E | `usaf` | 9 | 9 | Yes | 1 | `HISTORICAL_VERIFIED` | [usaf_f-4e.md](research/usaf/usaf_f-4e.md) |
| `usaf_f-5a` | F-5A | `usaf` | 6 | 6 | Yes | 1 | `HISTORICAL_VERIFIED` | [usaf_f-5a.md](research/usaf/usaf_f-5a.md) |
| `usaf_f-5e` | F-5E | `usaf` | 5 | 5 | Yes | 1 | `HISTORICAL_VERIFIED` | [usaf_f-5e.md](research/usaf/usaf_f-5e.md) |
| `usaf_hh-3` | HH-3E | `usaf` | 1 | - | No | 1 | `PENDING` | - |
| `usaf_kc-10` | KC-10 | `usaf` | 0 | - | No | 1 | `PENDING` | - |
| `usaf_vc-137c` | VC-137C | `usaf` | 0 | - | No | 1 | `PENDING` | - |
| `usmc_ah-1t` | AH-1T | `usmc` | 4 | - | Yes | 1 | `PENDING` | - |
| `usmc_av-8a` | AV-8C | `usmc` | 7 | 7 | Yes | 1 | `AUTHENTIC_FLAGGED` | [usmc_av-8a.md](research/usmc/usmc_av-8a.md) |
| `usn_a-3b` | A-3B | `usn` | 1 | - | No | 1 | `PENDING` | - |
| `usn_a-6e` | A-6E | `usn` | 11 | 11 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_a-6e.md](research/usn/usn_a-6e.md) |
| `usn_a-7e` | A-7E | `usn` | 7 | 7 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_a-7e.md](research/usn/usn_a-7e.md) |
| `usn_ch-46` | CH-46 | `usn` | 1 | - | No | 1 | `PENDING` | - |
| `usn_e-2c` | E-2C | `usn` | 1 | - | No | 1 | `PENDING` | - |
| `usn_ea-6b` | EA-6B | `usn` | 3 | - | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_ea-6b.md](research/usn/usn_ea-6b.md) |
| `usn_eka-3b` | EKA-3B | `usn` | 1 | - | No | 1 | `PENDING` | - |
| `usn_f-14a` | F-14A | `usn` | 3 | 3 | Yes | 1 | `AUTHENTIC_FLAGGED` | [usn_f-14a.md](research/usn/usn_f-14a.md) |
| `usn_f-4j` | F-4J | `usn` | 7 | 7 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_f-4j.md](research/usn/usn_f-4j.md) |
| `usn_fa-18a` | F/A-18A | `usn` | 12 | 12 | Yes | 1 | `AUTHENTIC_FLAGGED` | [usn_fa-18a.md](research/usn/usn_fa-18a.md) |
| `usn_ka-3b` | KA-3B | `usn` | 1 | - | No | 1 | `PENDING` | - |
| `usn_p-2h` | P-2H | `usn` | 4 | 5 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_p-2h.md](research/usn/usn_p-2h.md) |
| `usn_p-3c` | P-3C | `usn` | 7 | 7 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_p-3c.md](research/usn/usn_p-3c.md) |
| `usn_qh-50c` | QH-50C | `usn` | 2 | 2 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_qh-50c.md](research/usn/usn_qh-50c.md) |
| `usn_qh-50d` | QH-50D | `usn` | 2 | 2 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_qh-50d.md](research/usn/usn_qh-50d.md) |
| `usn_ra-3b` | RA-3B | `usn` | 1 | - | No | 1 | `PENDING` | - |
| `usn_ra-5c` | RA-5C | `usn` | 1 | - | No | 1 | `PENDING` | - |
| `usn_s-2e` | S-2E | `usn` | 6 | 6 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_s-2e.md](research/usn/usn_s-2e.md) |
| `usn_s-3a` | S-3A | `usn` | 7 | 7 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_s-3a.md](research/usn/usn_s-3a.md) |
| `usn_sh-2f` | SH-2F | `usn` | 7 | 6 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_sh-2f.md](research/usn/usn_sh-2f.md) |
| `usn_sh-3h` | SH-3H | `usn` | 5 | 5 | Yes | 1 | `HISTORICAL_VERIFIED` | [usn_sh-3h.md](research/usn/usn_sh-3h.md) |
| `usn_v-19a` | V-19A | `usn` | 8 | - | No | - | `NON_HISTORICAL_AIRFRAME` | - |
| `wp_il-38` | Il-38 | `wp` | 2 | - | No | 3 | `PENDING` | - |
| `wp_ka-25` | Ka-25PL | `wp` | 6 | - | No | 3 | `PENDING` | - |
| `wp_ka-25ts` | Ka-25TS | `wp` | 1 | - | No | 3 | `PENDING` | - |
| `wp_ka-27` | Ka-27PL | `wp` | 7 | - | No | 3 | `PENDING` | - |
| `wp_ka-29` | Ka-29 | `wp` | 3 | - | No | 3 | `PENDING` | - |
| `wp_lim-6` | Lim-6 | `wp` | 5 | - | No | 3 | `PENDING` | - |
| `wp_mi-14` | Mi-14PL | `wp` | 8 | - | No | 3 | `PENDING` | - |
| `wp_mig-17` | MiG-17 | `wp` | 5 | - | No | 3 | `PENDING` | - |
| `wp_mig-21` | MiG-21bis | `wp` | 8 | - | No | 3 | `PENDING` | - |
| `wp_mig-23a` | MiG-23A | `wp` | 10 | - | Yes | - | `NON_HISTORICAL_AIRFRAME` | - |
| `wp_mig-23mld` | MiG-23MLD | `wp` | 9 | 9 | Yes | 3 | `AUTHENTIC_FLAGGED` | [wp_mig-23mld.md](research/wp/wp_mig-23mld.md) |
| `wp_mig-23ms` | MiG-23MS | `wp` | 6 | 6 | Yes | 3 | `HISTORICAL_VERIFIED` | [wp_mig-23ms.md](research/wp/wp_mig-23ms.md) |
| `wp_mig-25bm` | MiG-25BM | `wp` | 1 | 1 | No | 3 | `HISTORICAL_VERIFIED` | [wp_mig-25bm.md](research/wp/wp_mig-25bm.md) |
| `wp_mig-25p` | MiG-25P | `wp` | 1 | 1 | No | 3 | `HISTORICAL_VERIFIED` | [wp_mig-25p.md](research/wp/wp_mig-25p.md) |
| `wp_mig-25pd` | MiG-25PD | `wp` | 2 | 2 | No | 3 | `HISTORICAL_VERIFIED` | [wp_mig-25pd.md](research/wp/wp_mig-25pd.md) |
| `wp_mig-25pu` | MiG-25PU | `wp` | 1 | 1 | No | 3 | `HISTORICAL_VERIFIED` | [wp_mig-25pu.md](research/wp/wp_mig-25pu.md) |
| `wp_mig-25rb` | MiG-25RB | `wp` | 3 | 3 | No | 3 | `HISTORICAL_VERIFIED` | [wp_mig-25rb.md](research/wp/wp_mig-25rb.md) |
| `wp_mig-27` | MiG-27 | `wp` | 9 | - | No | 3 | `PENDING` | - |
| `wp_mig-28` | MiG-28 | `wp` | 9 | - | Yes | - | `NON_HISTORICAL_AIRFRAME` | - |
| `wp_p-42` | P-42 | `wp` | 1 | - | No | - | `NON_HISTORICAL_AIRFRAME` | - |
| `wp_p-42_rldn` | P-42RLDN | `wp` | 1 | - | No | - | `NON_HISTORICAL_AIRFRAME` | - |
| `wp_su-15` | Su-15 | `wp` | 4 | - | No | 3 | `PENDING` | - |
| `wp_su-24a` | Su-24A | `wp` | 11 | 10 | Yes | 3 | `HISTORICAL_VERIFIED` | [wp_su-24a.md](research/wp/wp_su-24a.md) |
| `wp_su-24m` | Su-24M | `wp` | 14 | 12 | Yes | 3 | `HISTORICAL_VERIFIED` | [wp_su-24m.md](research/wp/wp_su-24m.md) |
| `wp_taifun` | Ko-45 | `wp` | 10 | - | Yes | - | `NON_HISTORICAL_AIRFRAME` | - |
| `wp_taifun_ew` | Ko-45E EW | `wp` | 3 | - | Yes | - | `NON_HISTORICAL_AIRFRAME` | - |
| `wp_tu-142m` | Tu-142M | `wp` | 1 | - | No | 3 | `PENDING` | - |
| `wp_tu-16` | Tu-16 | `wp` | 4 | - | No | 3 | `PENDING` | - |
| `wp_tu-16k` | TU-16K | `wp` | 4 | 4 | Yes | 3 | `HISTORICAL_VERIFIED` | [wp_tu-16k.md](research/wp/wp_tu-16k.md) |
| `wp_tu-16p` | TU-16P | `wp` | 1 | - | No | 3 | `PENDING` | - |
| `wp_tu-22m2` | TU-22M2 | `wp` | 5 | 5 | No | 3 | `HISTORICAL_VERIFIED` | [wp_tu-22m2.md](research/wp/wp_tu-22m2.md) |
| `wp_tu-95rt` | Tu-95RT | `wp` | 1 | - | No | 3 | `PENDING` | - |
| `wp_yak-38` | Yak-38 | `wp` | 10 | 10 | No | 3 | `HISTORICAL_VERIFIED` | [wp_yak-38.md](research/wp/wp_yak-38.md) |
