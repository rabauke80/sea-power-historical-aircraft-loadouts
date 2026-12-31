# Research Dossier: `rn_lynx_has2` (Lynx HAS.2)

![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)

- **Sea Power Aircraft ID:** `rn_lynx_has2` (`original/aircraft/rn_lynx_has2.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `original/aircraft/rn_lynx_has2_squadrons.ini` (`Default`: `ServiceDate=1981`; Royal Navy 815/829 NAS frigate/destroyer flights plus French Aéronavale Mk.2(FN), Argentine Navy Mk.23, Royal Netherlands Navy SH-14B/C, and Royal Danish Navy Mk.80)
- **Modeled Variant:** Westland Lynx HAS.2 twin-Gem shipborne ASW/ASuW helicopter equipped with Ferranti Sea Spray Mk 1 search/guidance radar and RWR, no dipping sonar or MAD on RN HAS.2, no permanent chaff dispenser, and twin side weapon carriers for torpedoes, depth charges, or anti-ship missiles.
- **Mod Override File:** `mod/aircraft/rn_lynx_has2.ini`
- **Status Notes:** Royal Navy Sea Skua (`rn_sea_skua`, vanilla `FOCDate=1981`) was planned for 1981 service entry and rushed into emergency combat service in April–May 1982 (formal acceptance 1983), and Royal Navy Lynx HAS.2 never carried AS.12; however, vanilla mission `NATO\Armilla Patrol 1980.ini` (`Date=1980,10,9`) invokes `rn_lynx_has2,Default,AntiShip`, and `LoadoutDate_AntiShip` cannot gate UK `AntiShip_UK` independently of French 1978 `AntiShip` (`4x fr_as12`) or exclude unarmed Danish Mk.80 / torpedo-only Dutch and Argentine squadrons from base `AntiShip`. Both `AntiShip_UK` and base `AntiShip` are retained ungated to preserve mission contracts and French Mk.2(FN) capability.

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | `0,usn_mk44_air\|1974,usn_mk46_air` | `0,usn_mk44_air\|1974,usn_mk46_air` | `usn_mk44_air`: `- / 1959`; `usn_mk46_air`: `1967 / 1970` | Royal Navy ordered US Mk 46 Mod 2 in 1972 for fleet entry by 1974 (Hansard 17 Feb & 10 Apr 1972); HMS Brilliant's Lynx HAS.2 dropped a Mk 46 against ARA Santa Fe on 25 Apr 1982 (HMS Antrim Flight ROP). Marconi Sting Ray (1982–1983+) is absent in vanilla v0.9.3 (`docs/ASSET_GAPS.md`). |
| `DateBased_Torpedo_Argentina` | `0,usn_mk44_air\|1978,it_a-244s_air` | `0,usn_mk44_air\|1984,it_a-244s_air` | `it_a-244s_air`: `- / 1984` | Aligned strictly to vanilla `it_a-244s_air.ini` (`FOCDate=1984`, upgraded A.244/S variant). Argentina received base Whitehead A.244 torpedoes starting in 1976 (SIPRI Trade Register App. 13C), logged in `docs/ASSET_GAPS.md`. |
| `AntiShip_UK` / `AntiShip` | Ungated | Ungated (`AUTHENTIC_FLAGGED`) | `rn_sea_skua`: `- / 1981`; `fr_as12`: `- / 1960` | Sea Skua planned 1981 (Hansard 19 Jun 1980), emergency combat debut Apr–May 1982 (Hansard 24 Jan 1984); French Mk.2(FN) carried 4x AS.12 from 1978 (Air Force Magazine Feb 1981). Ungated to preserve `NATO\Armilla Patrol 1980.ini` (`1980-10-09`) and French 1978–1980 AS.12. |

## Hardpoint Mapping

Per Federation of American Scientists (FAS) and Air Force Magazine / Jane's Supplement (Feb 1981) specifications, Lynx HAS.2 had an empty weight of ~3,277 kg (vanilla `EmptyMass=3277.0`), MTOW of 4,763 kg (10,500 lb), standard internal fuel of 786 kg (~985 L; vanilla `MaxFuel=773.5`), and optional **internal cabin auxiliary ferry fuel tanks** of `2x 97 Imp gal` (`2x 441 L` / `2x 353 kg` = **`706 kg`** total). Lynx HAS.2 never carried external drop tanks; vanilla `[WeaponSystem1Ferry]` mounted ahistorical Soviet `2x wp_fueltank400_w` Mi-8/Mi-14 drop tanks (`BUG-030` in `docs/GAME_BUGS.md`), which have been replaced with `Fuel=706` and clean exterior pylons (`SubModelsToHide=Outer_Rack`) to preserve `NATO\Armilla Patrol 1980.ini`. Side weapon carriers mount 2x torpedoes (`Station1`/`Station2`), 2x Mk 11 depth charges (`Station9`/`Station10`), 4x Sea Skua (`Station1–4` with `Outer_Rack`), or 4x AS.12 (`Station3–6` with `Outer_Rack`).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/rn_lynx_has2.ini` |
|---|---|---|---|
| `Station1` | Port Inner Carrier | Left Inner | `DateBased_Torpedo`, `DateBased_Torpedo_Argentina`, `rn_sea_skua` |
| `Station2` | Starboard Inner Carrier | Right Inner | `DateBased_Torpedo`, `DateBased_Torpedo_Argentina`, `rn_sea_skua` |
| `Station3` | Port Outer Carrier | Left Outer | `rn_sea_skua`, `fr_as12` |
| `Station4` | Starboard Outer Carrier | Right Outer | `rn_sea_skua`, `fr_as12` |
| `Station5` | Port Inner AGM Carrier | Left Inner AS.12 | `fr_as12` |
| `Station6` | Starboard Inner AGM Carrier | Right Inner AS.12 | `fr_as12` |
| `Station7` | Unused (cleared Soviet tank) | Left Station | None (removed ahistorical `wp_fueltank400_w`) |
| `Station8` | Unused (cleared Soviet tank) | Right Station | None (removed ahistorical `wp_fueltank400_w`) |
| `Station9` | Port Depth Charge Crutch | Left Depth Bomb | `rn_dc_mk11` |
| `Station10` | Starboard Depth Charge Crutch | Right Depth Bomb | `rn_dc_mk11` |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (`SubModelsToHide=Outer_Rack`) | Clean (`SubModelsToHide=Outer_Rack`) | `HISTORICAL_VERIFIED` | Clean utility/unarmed patrol configuration (also reflects unarmed Danish Mk.80 fishery patrol role). |
| `Ferry` | - | 2x `wp_fueltank400_w` (`SubModelsToHide=Outer_Rack`) | Clean exterior + `Fuel=706` (`SubModelsToHide=Outer_Rack`) | `HISTORICAL_VERIFIED` | Removed ahistorical Soviet Mi-8/Mi-14 drop tanks (`BUG-030`) and modeled Lynx's real 2x 97 Imp gal (353 kg each = 706 kg) internal cabin ferry tanks (FAS Lynx), preserving `NATO\Armilla Patrol 1980.ini`. |
| `Default` | - | 2x `DateBased_Torpedo` | 2x `DateBased_Torpedo` | `HISTORICAL_VERIFIED` | Verified RN/FR/NL ASW torpedo load via `DateBased_Torpedo` (`1974`: 2x Mk 44 -> 2x Mk 46 Mod 2; HMS Antrim Flight ROP 1982; Hansard 17 Feb 1972). |
| `ASW` | - | 2x `DateBased_Torpedo` | 2x `DateBased_Torpedo` | `HISTORICAL_VERIFIED` | Standard RN/FR/NL ASW torpedo fit via `DateBased_Torpedo` (`1974`: 2x Mk 44 -> 2x Mk 46 Mod 2; HMS Antrim Flight ROP 1982; Hansard 17 Feb 1972). |
| `Default_Argentina` | - | 2x `DateBased_Torpedo_Argentina` (`1978,it_a-244s_air`) | 2x `DateBased_Torpedo_Argentina` (`1984,it_a-244s_air`) | `HISTORICAL_VERIFIED` | Aligned to vanilla `it_a-244s_air.ini` `FOCDate=1984`; base 1975/1978 Whitehead A.244 logged in `docs/ASSET_GAPS.md` (validate via live Mission Editor per `BUG-001`/`BUG-002`). |
| `ASW_Argentina` | - | 2x `DateBased_Torpedo_Argentina` (`1978,it_a-244s_air`) | 2x `DateBased_Torpedo_Argentina` (`1984,it_a-244s_air`) | `HISTORICAL_VERIFIED` | Aligned to vanilla `it_a-244s_air.ini` `FOCDate=1984`; base 1975/1978 Whitehead A.244 logged in `docs/ASSET_GAPS.md` (validate via live Mission Editor per `BUG-001`/`BUG-002`). |
| `ASWBomb` | - | 2x `rn_dc_mk11` | 2x `rn_dc_mk11` | `HISTORICAL_VERIFIED` | Confirmed RN Lynx HAS.2 conventional depth charge fit (`2x Mk 11 DC`, 272 kg total). |
| `AntiShip_UK` | - | 4x `rn_sea_skua` | 4x `rn_sea_skua` | `AUTHENTIC_FLAGGED` | Historical RN Lynx HAS.2 primary ASuW fit (Air Force Magazine Feb 1981; Hansard 19 Jun 1980 & 24 Jan 1984); left ungated to preserve `NATO\Armilla Patrol 1980.ini` (`1980-10-09`, ~18 months ahead of April 1982 combat debut). |
| `AntiShip` | - | 4x `fr_as12` | 4x `fr_as12` | `AUTHENTIC_FLAGGED` | Historical French Aéronavale Lynx Mk.2(FN) anti-ship fit (Air Force Magazine Feb 1981); shared base fallback also exposes `fr_as12` to non-UK squadrons lacking per-nation loadout exclusions in Sea Power. |

## Primary & Accredited Sources

1. UK Parliament Hansard, [Lords Chamber — Naval Lynx and Sea Skua (9 February 1978)](https://hansard.parliament.uk/html/Lords/1978-02-09/LordsChamber) (confirms Naval Lynx armed with Sea Skua anti-ship missile under development).
2. UK Parliament Hansard, [Commons — Royal Navy (19 June 1980)](https://api.parliament.uk/historic-hansard/commons/1980/jun/19/royal-navy) (Sea Skua planned for 1981 service entry on Lynx; Sting Ray replacing Mk 44/Mk 46 in mid-1980s).
3. UK Parliament Hansard, [Written Answers — Sea Skua (24 January 1984)](https://api.parliament.uk/historic-hansard/written-answers/1984/jan/24/sea-skua) (accelerated Sea Skua entry into operational combat service during the April–May 1982 Falklands campaign; formal acceptance 1983).
4. Air Force Magazine / Jane's Supplement, [February 1981](https://www.airandspaceforces.com/app/uploads/2024/09/AFmag_1981_02.pdf) (confirms Lynx HAS.2 with Sea Spray + 4x Sea Skua, French Mk.2(FN) with HS-71 dipping sonar + AS.12, Dutch SH-14B with torpedoes, and unarmed Danish Mk.80).
5. GOV.UK Official Archive, [HMS Antrim Flight Report of Proceedings (17 July 1982)](https://assets.publishing.service.gov.uk/media/5a7498c340f0b61938c7ebd7/hms_antrim_enc2.pdf) (confirms HMS Brilliant Lynx HAS.2 operating with Mk 46 torpedo against ARA Santa Fe on 25 April 1982).
6. Federation of American Scientists (FAS), [Westland Lynx Specifications](https://man.fas.org/dod-101/sys/ac/row/lynx.htm) (standard internal fuel 786 kg; auxiliary internal cabin ferry fuel tanks 353 kg each = 706 kg total).
7. SIPRI, [SIPRI Yearbook 1981](https://www.sipri.org/sites/default/files/SIPRI%20Yearbook%201981.pdf) & [SIPRI Trade Register App. 13C](https://www.sipri.org/sites/default/files/476-534%20App.13C.pdf) (Sea Skua timeline and Argentine Whitehead A.244 torpedo deliveries starting 1976).

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 6 UK loadouts (`Empty`, `Ferry`, `Default`, `ASW`, `ASWBomb`, `AntiShip`) plus live Mission Editor verification of `ASW_Argentina` on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, clean `Ferry` without Soviet drop tanks, live UK `4 Sea Skua` spawn on `AntiShip` (Unit Reference Armament table displays base `4 AS.12` per `BUG-001`), live Argentine `Lynx Mk.23 EAH1` spawns carrying `2 Mk-44` on 1982-06-26 and `2 A.244/S` on 1985-06-26, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
