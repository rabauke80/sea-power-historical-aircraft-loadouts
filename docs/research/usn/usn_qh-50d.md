# Research Dossier: `usn_qh-50d` (QH-50D)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usn_qh-50d` (`original/aircraft/usn_qh-50d.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1966|1976` (`original/aircraft/usn_qh-50d_squadrons.ini`, Default/Squadron1 US `1966|1970` and Squadron2 Japan `1966|1976`)
- **Modeled Variant:** Gyrodyne QH-50D Drone Anti-Submarine Helicopter (DASH) — upgraded coaxial turboshaft drone (`Boeing T50-BO-10`/`-12`, 365 shp Mil, fiberglass rotor blades, increased internal fuel tankage, no onboard sensors, guns, or countermeasures; operated on USN FRAM destroyers 1966–1970 and JMSDF *Takatsuki*- and *Minegumo*-class destroyers 1966–1977).
- **Mod Override File:** `mod/aircraft/usn_qh-50d.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | None (hardcoded `usn_mk46_air` across `1966–1976` for US and Japan) | **`0,usn_mk44_air\|1967,usn_mk46_air`** | `usn_mk44_air`: - / 1959; `usn_mk46_air`: 1967 / 1970 | Eliminates pre-IOC `Mk 46` carriage on USN QH-50Ds in `1966` while authorizing `1x usn_mk46_air` from `IOCDate=1967` per `NAVAIR 01-15ODHC-2-1` (June 15, 1967). Dedicated `_Japan` overrides keep `1966–1976` JMSDF DASH drones strictly on `2x usn_mk44_air`, because Japan did not receive a `Mk 46` production license until July 1982 (`Christian Science Monitor 28 Jul 1982`). |

## Hardpoint Mapping

Per `NAVAIR 01-15ODHC-2-1` (`QH-50D` Flight / Maintenance Manual extracts, June 15, 1967, `GHHF`), empty weight is `1,035–1,087 lb` (`469–493 kg`), internal fuel and oil is `375 lb` (`170 kg`, no external drop tanks), Normal Gross Weight is `2,340 lb` (`2,550 lb` max), maximum sea-level speed is `80 kn`, and combat radius is `40 nmi`. The manual explicitly limits operational conventional ASW stores to two configurations: (1) `Two Mark 44 Mod 0 torpedoes` (`Station1`, `Station2`) or (2) `One Mark 46 Mod 0 torpedo with Mark 31 Mod 0 Air Stabilizer` (`Station3` centerline, `-288 lb` relative to `2x Mk 44`; twin `Mk 46` carriage was never authorized). Missing historical stores (JMSDF `Type 73` lightweight torpedo from 1973 and `Mk 57` / `Mk 17` nuclear depth bomb) are logged in `docs/ASSET_GAPS.md`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usn_qh-50d.ini` |
|---|---|---|---|
| `Station1` | Port Torpedo Rack | Ventral Left (`-0.004,-0.008,0`) | `usn_mk44_air` |
| `Station2` | Starboard Torpedo Rack | Ventral Right (`0.004,-0.008,0`) | `usn_mk44_air` |
| `Station3` | Centerline Weapon Rack | Ventral Centerline (`0,-0.008,0`) | `DateBased_Torpedo` (`usn_mk44_air` / `1967` `usn_mk46_air`) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | **Unchanged** | `HISTORICAL_VERIFIED` | Clean airframe with zero stores or external fuel, matching `loadout_names.ini`. |
| `Default` | - | `1x usn_mk46_air` (`Station3`) | **`1x DateBased_Torpedo` (`Station3`)** | `HISTORICAL_VERIFIED` | Prevents pre-IOC `Mk 46` in `1966`; mounts `1x Mk 44` (`1966`) transitioning to `1x Mk 46` (`1967–1970`) per `NAVAIR 01-15ODHC-2-1` and `USNI Dec 1999`. |
| `ASW` | - | `1x usn_mk46_air` (`Station3`) | **`1x DateBased_Torpedo` (`Station3`)** | `HISTORICAL_VERIFIED` | Matches USN centerline single-torpedo ASW configuration (`1x Mk 44` in `1966`, `1x Mk 46` from `1967` onward; `NAVAIR 01-15ODHC-2-1`). |
| `Default_Japan` | - | Missing (inherited `1x usn_mk46_air`) | **`2x usn_mk44_air` (`Station1`, `Station2`)** | `HISTORICAL_VERIFIED` | Fixes anachronistic `usn_mk46_air` on JMSDF destroyers (`1966–1976`). JMSDF retired DASH in 1976–1977 before Japan's July 1982 Mk 46 licensing (`Christian Science Monitor 28 Jul 1982`; `GHHF DASH History`; `NavWeaps Tech-115`; `Type 73` logged in `docs/ASSET_GAPS.md`). |
| `ASW_Japan` | - | Missing (inherited `1x usn_mk46_air`) | **`2x usn_mk44_air` (`Station1`, `Station2`)** | `HISTORICAL_VERIFIED` | Matches JMSDF operational dual-torpedo `Mk 44` DASH load across `1966–1976` without anachronistic `Mk 46` carriage (`GHHF DASH History`; `Christian Science Monitor 28 Jul 1982`). |
| `ASWKiller` | - | `2x usn_mk44_air` (`Station1`, `Station2`) | **Unchanged** | `HISTORICAL_VERIFIED` | Exact match to `NAVAIR 01-15ODHC-2-1` (`Two Mark 44 Mod 0 torpedoes`) for both USN (`1966–1970`) and JMSDF (`1966–1976`). |

## Primary & Accredited Sources

1. U.S. Navy / NAVAIR (`NAVAIR 01-15ODHC-2-1`, June 15, 1967) via Gyrodyne Helicopter Historical Foundation, [QH-50D Description & Authorized Weapon Stores](https://www.gyrodynehelicopters.com/description.htm) & [QH-50D Operating Limitations](https://www.gyrodynehelicopters.com/operating_limitations.htm) (verbatim specification of `Two Mark 44 Mod 0 torpedoes` or `One Mark 46 Mod 0 torpedo with Mark 31 Mod 0 Air Stabilizer`, `-288 lb`, `80 kn`, weight limits)
2. Gyrodyne Helicopter Historical Foundation, [QH-50D Performance Summary & Serial History](https://www.gyrodynehelicopters.com/qh-50d1.htm) & [DASH History (JMSDF Operations)](https://www.gyrodynehelicopters.com/dash_history.htm) (confirms JMSDF `J-1` through `J-16` plus loaned/bought drones, `1965–1976` JMSDF program, `2,550 lb` MTOW, `375 lb` fuel/oil)
3. U.S. Naval Institute, [Naval History Magazine (December 1999): The Unmanned Helicopter](https://www.usni.org/magazines/naval-history-magazine/1999/december/unmanned-helicopter) (confirms QH-50D `1966` service entry and `1x Mk 46` or `2x Mk 44` torpedo armament)
4. NavWeaps, [Tech-115: Unmanned Aerial Vehicles in Navy Service During the Cold War](https://www.navweaps.com/index_tech/tech-115.pdf) (confirms JMSDF operated 20 DASH drones on 7 destroyers through January 1977)
5. The Christian Science Monitor, [US Letting Japan Build an Advanced Torpedo (28 July 1982)](https://www.csmonitor.com/1982/0728/072823.html) & U.S. Naval Institute, [Proceedings (March 1984): The Japanese Navy and Sea-Lanes Defense](https://www.usni.org/magazines/proceedings/1984/march/japanese-navy-and-sea-lanes-defense) (confirms Japan received Mk 46 Mod 5 production licensing in July 1982 under the FY 1983–1987 `56 Chugyo` program — years after JMSDF DASH retirement)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 4 base loadouts (`Empty`, `Default`, `ASW`, `ASWKiller`) plus the `DateBased_Torpedo` tooltip (`Mk-44` / `1967: Mk-46 Mod 2`) on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, clean single centerline `Mk-46 Mod 2` fit on `Default`/`ASW`, clean twin `Mk-44` fit on `ASWKiller`, clean `Empty` frame and skids, live Mission Editor spawns on `1985-06-26` confirming JMSDF `QH-50` (`_Japan`) carries `2x Mk-44` on `Default` and `ASW`, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
