# Research Dossier: `wp_mig-25rb` (Mikoyan-Gurevich MiG-25RB Foxbat-B)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_mig-25rb` (`original/aircraft/wp_mig-25rb.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1970` (`original/aircraft/wp_mig-25rb_squadrons.ini`; 6 named squadrons plus `[Default]`: Soviet `10-й ОАП`, `151-й ОАПРБ`, `164-й ОГРАП`, `26-й РАП`, Iraq `84th FS`, Libya `1025th FS`)
- **Modeled Variant:** Mikoyan-Gurevich MiG-25RB (`Izdeliye 02B`, NATO Foxbat-B) Mach 2.83 high-altitude reconnaissance-bomber (`Peleng` automatic bombing-navigation suite, `Sablya` SLAR / `Recon_Camera` / `AircraftELINT` / `SPS-141 Siren` active ECM via `AircraftDECM_Med`, no internal cannon, no chaff/flare dispensers on baseline 1970 RB, 4 `MBD3-U2` tandem twin bomb racks for up to `8x FAB-500`, and mutually exclusive ventral `5,280 L` / `5,300 L` drop tank)
- **Mod Override File:** `mod/aircraft/wp_mig-25rb.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| Fixed Bomb & Tank Stores (`wp_fab-500`, `wp_tank_5280_mig-25`) | Ungated (`1970+`) | Unchanged (`1970+`) | `wp_fab-500` (`FAB-500M-62`): `- / -`; `wp_tank_5280_mig-25`: `- / -` | Both `FAB-500M-62` (adopted 1962) and the `5,280 L` / `5,300 L` ventral drop tank entered service with baseline `MiG-25RB` from 1970 (`FAB-500T` heat-resistant supersonic bombs arrived 22 December 1976 and are logged in `docs/ASSET_GAPS.md`) ([Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html); [Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)). |

## Hardpoint Mapping

Per [Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html), [Gordon & Komissarov, Mikoyan MiG-25 Foxbat (Red Star Vol. 34, p. 46)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt), and [Variant Briefing: MiG-25 Foxbat and MiG-31 Foxhound (Fall 1998)](https://archive.org/stream/variant-briefing-mig-25-foxbat-and-mig-31-foxhound-fall-1998/Variant_briefing_MIG-25_Foxbat_and_MIG-31_Foxhound_-_Fall_1998_djvu.txt), the baseline `MiG-25RB` (`EmptyMass=19070.0`, `MaxFuel=15000.0`, MTOW `41,200 kg`) carried either:
- **Reconnaissance / Ferry (`5,280 L` ventral drop tank, zero bombs):** Both [Gordon & Komissarov (p. 46)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt) (*"No bombs could be carried when the drop tank was fitted"*) and [Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html) explicitly confirm that mounting the `5,280 L` / `5,300 L` ventral PTB made bomb suspension impossible.
- **Strike (clean-wing `4x FAB-500` ventral `2,000 kg` or full `8x FAB-500` `4,000 kg` on `4x MBD3-U2` twin racks, zero drop tank):** Early/lower-drag supersonic strike loads mounted `4x FAB-500` on the centerline ventral `MBD3-U2` racks with clean wings; standard maximum strike mounted `8x FAB-500` (`4` ventral + `4` underwing, `4,000 kg`; late c/n `02022077+` 10-bomb racks and `FOTAB-100-80` photo-flash bombs are absent in vanilla and logged in `docs/ASSET_GAPS.md`).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_mig-25rb.ini` |
|---|---|---|---|
| `Station1` | Left Wing `MBD3-U2` Inner Lug | Left Wing Station Inner | `wp_fab-500` (`500 kg`) |
| `Station2` | Left Wing `MBD3-U2` Outer Lug | Left Wing Station Outer | `wp_fab-500` (`500 kg`) |
| `Station3` | Right Wing `MBD3-U2` Inner Lug | Right Wing Station Inner | `wp_fab-500` (`500 kg`) |
| `Station4` | Right Wing `MBD3-U2` Outer Lug | Right Wing Station Outer | `wp_fab-500` (`500 kg`) |
| `Station5` | Ventral Forward `MBD3-U2` Left Lug | Ventral Centerline Front Left | `wp_fab-500` (`500 kg`) |
| `Station6` | Ventral Forward `MBD3-U2` Right Lug | Ventral Centerline Front Right | `wp_fab-500` (`500 kg`) |
| `Station7` | Ventral Rear `MBD3-U2` Left Lug | Ventral Centerline Rear Left | `wp_fab-500` (`500 kg`) |
| `Station8` | Ventral Rear `MBD3-U2` Right Lug | Ventral Centerline Rear Right | `wp_fab-500` (`500 kg`) |
| `Station9` | Ventral Centerline Wet Station (`5,280 L` PTB) | Ventral Centerline (`0,0,0`) | `wp_tank_5280_mig-25` (`4,224 kg` modeled fuel; mutually exclusive with all bombs) |

- **Non-Loadout Weapon System Correction:** Removed ahistorical vanilla `[WeaponSystem2]` (`Type=Chaff`, `WP_AIR_CHAFF_DISP`, `15x all_air_chaff_heavy`), `[WeaponSystem2Ferry]`, and `[WeaponMagazineChaff]`, setting `NumberOfWeaponSystems=1`; baseline 1970 `MiG-25RB` relied on Mach 2.83 speed and `SPS-141 Siren` active ECM (`AircraftDECM_Med`), with chaff/flare dispensers introduced only on the 1981 `MiG-25RBF` ([Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html); [Variant Briefing Fall 1998](https://archive.org/stream/variant-briefing-mig-25-foxbat-and-mig-31-foxhound-fall-1998/Variant_briefing_MIG-25_Foxbat_and_MIG-31_Foxhound_-_Fall_1998_djvu.txt)).
- **Loadout Mass Verification:**
  - `Recon` / `Default` / `Ferry`: `~4,500 kg` PTB (`~38,570 kg` modeled TOW, within `41,200 kg` MTOW)
  - `StrikeLongRange` (ventral-only low-drag): `4x 500 = 2,000 kg` (`36,070 kg` modeled TOW)
  - `Strike` (full bomb load): `8x 500 = 4,000 kg` (`38,070 kg` modeled TOW)

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (hides all 4 `Bombs_pylon_*`, ahistorical `15x` chaff) | Clean (chaff removed) | `HISTORICAL_VERIFIED` | Clean airframe with all four bomb pylons removed and no chaff dispensers ([Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html)). |
| `Ferry` | - | `1x wp_tank_5280_mig-25` (Stn 9; hides all 4 `Bombs_pylon_*`) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Verified `5,280 L` / `5,300 L` ventral ferry tank with bomb pylons removed ([Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html)). |
| `Default` | - | `4x wp_fab-500` (wing Stn 1–4) + `1x wp_tank_5280_mig-25` (Stn 9) | **`1x wp_tank_5280_mig-25` (Stn 9; hides all 4 `Bombs_pylon_*`)** (bombs & chaff removed) | `HISTORICAL_VERIFIED` | Carrying bombs simultaneously with the `5,280 L` ventral PTB was impossible on `MiG-25RB` ([Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt), p. 46; [Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html)); aligns `Default` with `Recon`. |
| `Recon` | - | `1x wp_tank_5280_mig-25` (Stn 9; hides all 4 `Bombs_pylon_*`) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Standard long-range high-altitude photographic/ELINT/SLAR reconnaissance configuration with ventral PTB and clean wings ([Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html)). |
| `Strike` | - | `8x wp_fab-500` (Stn 1–8; no tank) | Unchanged stores (chaff removed) | `HISTORICAL_VERIFIED` | Verified standard `4,000 kg` (`8x FAB-500M-62`) maximum strike load on `4x MBD3-U2` racks ([Airwar.ru MiG-25RB](https://www.airwar.ru/enc/spy/mig25rb.html); [Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt)). |
| `StrikeLongRange` | - | `4x wp_fab-500` (wing Stn 1–4) + `1x wp_tank_5280_mig-25` (Stn 9) | **`4x wp_fab-500` (ventral Stn 5–8; hides `Bombs_pylon_wing_left,Bombs_pylon_wing_right`; zero tank)** (chaff removed) | `HISTORICAL_VERIFIED` | Removes impossible bomb + PTB combination and implements the documented clean-wing `2,000 kg` (`4x FAB-500`) ventral low-drag supersonic strike configuration ([Gordon & Komissarov, Red Star Vol. 34](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt); [Variant Briefing Fall 1998](https://archive.org/stream/variant-briefing-mig-25-foxbat-and-mig-31-foxhound-fall-1998/Variant_briefing_MIG-25_Foxbat_and_MIG-31_Foxhound_-_Fall_1998_djvu.txt)). |

- **Vanilla Mission Compatibility:** No vanilla missions reference `wp_mig-25rb`.

## Primary & Accredited Sources

1. Yefim Gordon & Dmitriy Komissarov, [Mikoyan MiG-25 Foxbat: Guardian of the Soviet Borders (Red Star Vol. 34, Internet Archive)](https://archive.org/download/Mikoyan-mig-25-guardian-on-the-soviet-borders/MiG-25-Guardian-on-the-Soviet-Borders_djvu.txt) (p. 46 explicit prohibition of bomb carriage with drop tank; 4-bomb ventral, 8-bomb standard, and 10-bomb late `MiG-25RB` loads)
2. Airwar.ru Aviation Encyclopedia, [MiG-25RB (Izdeliye 02B)](https://www.airwar.ru/enc/spy/mig25rb.html) (`SPS-141 Siren` active ECM, `4x MBD3-U2` for `8x FAB-500M-62` / `FAB-500T`, mutual exclusivity of `5,300 L` PTB and bombs)
3. World Air Power Journal, [Variant Briefing: MiG-25 Foxbat and MiG-31 Foxhound (Fall 1998, Internet Archive)](https://archive.org/stream/variant-briefing-mig-25-foxbat-and-mig-31-foxhound-fall-1998/Variant_briefing_MIG-25_Foxbat_and_MIG-31_Foxhound_-_Fall_1998_djvu.txt) (early 4-bomb ventral vs 8-bomb and late 10-bomb `c/n 02022077+` carriage; chaff/flare introduction only on 1981 `MiG-25RBF`)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-30.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 6 loadouts (`Empty`, `Ferry`, `Default`, `Recon`, `Strike`, `StrikeLongRange`) on 2026-12-30: verified `Source: Historical Aircraft Loadouts`, zero chaff countermeasures, clean bomb-pylon hiding on `Empty`, `Ferry`, `Default`, and `Recon` with flush ventral `5,280 L` drop tank (`100% Drop Fueltanks`), flush `8x FAB-500 M-62` on `Strike`, clean wing-pylon hiding with flush ventral `4x FAB-500 M-62` and zero drop tank on `StrikeLongRange`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
