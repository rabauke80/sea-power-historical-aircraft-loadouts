# Sea Power: Historical Aircraft Loadouts — Steam Workshop Mod Concept

## Executive Summary

**Sea Power: Historical Aircraft Loadouts** is a data-only Steam Workshop modification for **Sea Power: Naval Combat in the Missile Age** (Steam App ID `1286220`, developed by Triassic Games and published by MicroProse Software) targeting the current vanilla baseline (**v0.9.3 Build 261116**).

The mod focuses strictly on **vanilla aircraft loadouts**, replacing unverified, game-balanced, or anachronistic configurations with **researched, source-cited, historically accurate loadouts** across Sea Power's vanilla aircraft using only canonical vanilla loadout keys and vanilla munitions (no custom aircraft, custom weapons, or custom loadout keys). Every loadout decision is governed by first-order engineering and historical principles:

1. **Zero inference:** Every weapon, pylon assignment, rack configuration, external tank, sensor/ECM pod, and operational date must trace to a verifiable primary or authoritative historical source.
2. **Explicit uncertainty flags:** Where historical sources are genuinely ambiguous or where Sea Power's engine/3D asset set prevents a 1:1 recreation, an authentic configuration may be used only if explicitly flagged as `AUTHENTIC_FLAGGED` with the exact evidence boundary and engine constraint documented.
3. **Full engine and ecosystem compatibility:** The mod ships as pure INI configuration data (zero compiled DLLs), preserves vanilla loadout keys used by scenarios and campaigns, leverages Sea Power's native `DateBased_*` and `LoadoutDate_*` timeline mechanics, and adheres strictly to Valve's Steam Workshop rules and Triassic Games' official modding guidelines.
4. **Open, auditable version control:** All mod files, per-aircraft research dossiers, and validation tooling are stored and tracked in [github.com/rabauke80/sea-power-historical-aircraft-loadouts](https://github.com/rabauke80/sea-power-historical-aircraft-loadouts).

---

## First-Order Design Principles

### Historical Integrity Principles
- **Primary sources outrank secondary summaries:** Official flight manuals (NATOPS, USAF Tech Orders `-1` and `-34-1-1`, Royal Navy/RAF Air Publications, Soviet Flight/Armament Manuals, official military histories, and archival photographs) take precedence over encyclopedias, reference monographs, and web databases.
- **No silent extrapolation:** A weapon certified on a different variant, air force, or decade is never assigned by analogy. For example, USAF F-4E ordnance is not assumed valid for JASDF F-4EJ, IAF F-4E Kurnass, or IRIAF F-4E without operator-specific evidence.
- **Variant and era discipline:** Loadouts must match the exact vanilla airframe variant (for example `usn_f-14a`, `rn_frs1`, `wp_su-24a` vs. `wp_su-24m`) and reflect operational IOC/FOC timelines via Sea Power's native date-gating system rather than anachronistic "best-ever" stores. Every `DateBased_*` and `LoadoutDate_*` year must also be reconciled against Sea Power's per-munition `IOCDate` and `FOCDate` values in `original\ammunition\*.ini`.
- **Physical and operational realism:** Every loadout must satisfy real-world airframe constraints: pylon stress limits, wiring/bus compatibility (wet pylons for drop tanks, MIL-STD-1553 or dedicated missile stations, laser/radar guidance pods), carrier launch/recovery weight limits (bringback weight), asymmetric load rules, and doctrinal sortie profiles.

### Software and Modding Architecture Principles
- **Never modify `StreamingAssets\original`:** Per the official [Sea Power EA Manual](https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1286220/manuals/9d1acaf69b93dc4b95044ce5894476713ea1bb0e/SeaPower_Manual_en003.pdf?t=1773348754), base game files must remain untouched. All changes live in an isolated mod directory mirroring `original`'s folder hierarchy.
- **Controlled full-file override surface (Locked in Phase 0):** Per `docs/PHASE0_SPIKE.md`, each modified aircraft uses a full-file override copied verbatim from vanilla v0.9.3 `original\aircraft\<id>.ini`, with edits strictly confined to `[WeaponSystems]` and `[WeaponSystem*]` loadout blocks (never altering `[Performance]`, `[SensorSystems]`, `[Models]`, `[Submodels]`, or `[Damage]`). Patch reconciliation against future Sea Power builds is performed cleanly via `git diff --no-index`.
- **Contract preservation:** Vanilla scenarios, Task Force Mode campaigns, and third-party mods (such as Bungalow's Dynamic Campaign Mod) reference aircraft loadout names verbatim via `FlightDeck_ReadyUpTask*` and `AllowedLoadouts`. Existing vanilla loadout keys must never be removed or renamed silently.
- **Reproducible, diffable data:** Every `.ini` edit maps 1:1 to a structured per-aircraft research record with full bibliographic citations and a verification status tag.

---

## Verified Vanilla Scope Audit (Sea Power v0.9.3 Build 261116)

Direct inspection of `Sea Power_Data\StreamingAssets\original\aircraft` and `StreamingAssets\original\ammunition` on v0.9.3 Build 261116 establishes the exact scope of the mod:

- **Total vanilla aircraft `.ini` files:** **143** (excluding 143 companion `*_squadrons.ini` files and `shared_settings.ini`; 287 `.ini` files total in `original\aircraft`).
- **Aircraft with explicit `AvailableLoadouts`:** **130** aircraft totaling **557** explicit `AvailableLoadouts` entries (excluding implicit mandatory `[WeaponSystem1Default]`, `[WeaponSystem1Empty]`, and `[WeaponSystem1Ferry]` sections, which appear on 134, 110, and 62 aircraft respectively).
- **Aircraft with 0 `AvailableLoadouts`:** **13** aircraft (9 civilian airliners `civ_*` plus 4 unarmed/utility military airframes: `jmsdf_us-1`, `raf_sc-7`, `usaf_kc-10`, `usaf_vc-137c`).
- **Aircraft already using `DateBased_*` or `LoadoutDate_*`:** **37** aircraft.
- **Vanilla ammunition library:** **471** `.ini` files in `original\ammunition` (missiles, bombs, rockets, torpedoes, depth charges, sonobuoys, fuel tanks, pods, and guns).
- **Vanilla accountable `SupplyCategory` values:** **7** distinct categories across carrier/airbase magazines (`Harpoon`, `AirTorpedo`, `SovietAdvancedASM`, `AdvancedARM`, `Ovod`, `Phoenix`, `AM39`).

### Vanilla Aircraft Inventory by Faction Prefix

| Prefix | Operator / Grouping | Total Aircraft | With `AvailableLoadouts` | Explicit Loadout Entries | Using `DateBased` / `LoadoutDate` |
|---|---|---:|---:|---:|---:|
| `ara` | Argentine Navy / Air Force (ARA / FAA) | 7 | 7 | 26 | 1 |
| `civ` | Civilian Airliners / General Aviation | 9 | 0 | 0 | 0 |
| `fab` | Brazilian Air Force (FAB) | 1 | 1 | 3 | 0 |
| `fr` | France (Marine Nationale / Armee de l'Air) | 10 | 10 | 45 | 0 |
| `iaf` | Israeli Air Force | 2 | 2 | 8 | 1 |
| `iqaf` | Iraqi Air Force | 1 | 1 | 3 | 0 |
| `iriaf` | Islamic Republic of Iran Air Force | 4 | 4 | 20 | 0 |
| `irina` | Islamic Republic of Iran Navy Aviation | 1 | 1 | 4 | 0 |
| `jasdf` | Japan Air Self-Defense Force | 3 | 3 | 11 | 3 |
| `jmsdf` | Japan Maritime Self-Defense Force | 3 | 2 | 6 | 0 |
| `pla` | People's Liberation Army Air Force / Aviation | 8 | 8 | 32 | 1 |
| `plan` | People's Liberation Army Navy Aviation | 1 | 1 | 4 | 0 |
| `raaf` | Royal Australian Air Force | 4 | 4 | 18 | 0 |
| `raf` | Royal Air Force | 7 | 6 | 20 | 1 |
| `ran` | Royal Australian Navy | 1 | 1 | 7 | 0 |
| `rn` | Royal Navy (Fleet Air Arm) | 10 | 10 | 35 | 5 |
| `usaf` | United States Air Force | 14 | 12 | 40 | 7 |
| `usmc` | United States Marine Corps | 2 | 2 | 11 | 2 |
| `usn` | United States Navy | 22 | 22 | 98 | 11 |
| `wp` | Warsaw Pact / Soviet Union | 33 | 33 | 166 | 5 |
| **Total** | **20 Prefixes** | **143** | **130** | **557** | **37** |

### Special Airframe Categories Requiring Explicit Policy

Inspection of `original\language_en\aircraft_names.ini` identified **two edge-case groups** (20 aircraft total, disjoint from the 123 historical armed/mission airframes) that cannot be treated identically to standard historical combat aircraft:

1. **Non-historical, cancelled, or "what-if" airframes (7 aircraft):**
   - `usn_v-19a` (V-19A — Grumman G-698 Type A V/STOL; explicitly described in game files as a "what-if")
   - `wp_mig-28` (MiG-28 — fictional Top Gun aggressor bearing "a suspicious resemblance to the US F-5")
   - `wp_p-42` and `wp_p-42_rldn` (Beriev P-42 ASW and AEW — cancelled Project 1160 Orel carrier aircraft)
   - `wp_taifun` and `wp_taifun_ew` (Ko-45 / Ko-45E EW — cancelled Project 1160 Orel carrier attack/EW aircraft)
   - `wp_mig-23a` (navalized carrier MiG-23A for Project 1160 Orel — cancelled concept)
   - **Confirmed Policy:** Because these airframes never entered operational service, historical loadouts do not exist. They are classified `NON_HISTORICAL_AIRFRAME`, left untouched at vanilla defaults, and documented in `docs/VERIFICATION_MATRIX.md` so the mod makes zero unverified historical claims.

2. **Civilian and unarmed/utility airframes (13 aircraft with 0 `AvailableLoadouts`):**
   - 9 civilian aircraft (`civ_707`, `civ_c340`, `civ_dc-10`, `civ_e100`, `civ_h700`, `civ_il-18`, `civ_il-62`, `civ_tu-154`, `civ_v35`) — verified unarmed; excluded from ordnance changes.
   - 4 military utility/tanker/SAR airframes (`jmsdf_us-1`, `raf_sc-7`, `usaf_kc-10`, `usaf_vc-137c`) — audited for doctrinal non-ordnance equipment or tanker role (`usaf_kc-10`) before making any modification.

### Verified Vanilla Anomalies Discovered During Audit
Direct file inspection already surfaced minor vanilla inconsistencies that should be logged and checked during implementation:
- `StrikeDemolition` (1 aircraft) vs. `StrikeDemo` (2 aircraft), whereas `original\language_en\loadout_names.ini` defines `StrikeDemo=Strike Demolition`.
- Inline trailing comments on `AvailableLoadouts` lines in two vanilla files (`#AA-6B loadout for training purposes` and trailing `//`).
- Varying adoption of `DateBased_*` and `LoadoutDate_*` (only 37 of 143 aircraft currently use date gating, leaving 106 aircraft with static era-independent loadouts).

---

## Research Methodology, Verification Standard, and Citation Schema

### Source Hierarchy (Strict Order of Precedence)

The canonical four-tier citation hierarchy (Tier 1 Primary Official Manuals/Archives, Tier 2 Primary Visual & Documentary / Official Historical Commands, Tier 3 Corroborated Authoritative Secondary Monographs & Reference Works, Tier 4 Disallowed as Sole Evidence) is maintained in [`docs/SOURCES.md`](docs/SOURCES.md). Every dossier and `docs/ASSET_GAPS.md` entry must cite Tier 1–3 sources only (never Wikipedia, forums, or other game wikis).

### Verification & Exclusion Classification

Every in-scope historical military aircraft (127 aircraft across Phases 1–4) moves through three audit states (`PENDING` -> `HISTORICAL_VERIFIED` or `AUTHENTIC_FLAGGED`). Whenever primary documentation permits, strict `HISTORICAL_VERIFIED` is prioritized over `AUTHENTIC_FLAGGED`:

1. **`HISTORICAL_VERIFIED`**
   - Exact aircraft variant, operator, operational period, ordnance types, quantities, and station/pylon positions are confirmed by Tier 1/2 sources (or corroborated Tier 3 sources referencing primary documentation).
   - No unverified substitutions.

2. **`AUTHENTIC_FLAGGED`**
   - Used strictly when (a) historical documentation confirms weapon capability and operational doctrine for that variant/operator, but exact station-by-station symmetry, rack count, or drop-tank pairing for a specific mission slot is ambiguous across sources, OR (b) Sea Power's vanilla asset library or 3D hardpoint model lacks the exact historical weapon/rack/pod and requires a documented closest-vanilla equivalent.
   - **Mandatory disclosure:** Must carry the yellow `AUTHENTIC_FLAGGED` Shields.io badge on line 3, an explicit `- **Status Notes:**` metadata bullet explaining the source boundary or engine constraint, and matching `AUTHENTIC_FLAGGED` entries in `docs/ASSET_GAPS.md` when vanilla munitions or meshes are absent.

3. **`PENDING`**
   - In-scope historical military aircraft not yet researched or implemented.

Two untouched out-of-scope categories (16 aircraft total, assigned Phase `-` in `docs/VERIFICATION_MATRIX.md` and excluded from progress bars):

4. **`EXCLUDED_CIVILIAN`**
   - Applies to the 9 civilian airliners and general aviation aircraft (`civ_*`); unarmed and excluded from ordnance changes.

5. **`NON_HISTORICAL_AIRFRAME`**
   - Applies to the 7 cancelled, fictional, or what-if vanilla airframes (`usn_v-19a`, `wp_mig-28`, `wp_p-42`, `wp_p-42_rldn`, `wp_taifun`, `wp_taifun_ew`, `wp_mig-23a`). Never presented as historical fact and left untouched at vanilla defaults.

### Per-Aircraft Research Dossier & Approval Gate (Stored in `docs/research/`)

Before any aircraft `.ini` file is edited, a structured **Finding / Verdict / Proposed Change** audit is presented and explicitly approved, and its Markdown dossier (`docs/research/<faction>/<aircraft_id>.md`) is recorded using the standardized template below (including a mandatory four-column **Hardpoint Mapping** table):

```markdown
# Research Dossier: `<aircraft_id>` (<Official Designation & Operator>)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)
<!-- Or for AUTHENTIC_FLAGGED: ![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922) -->

- **Sea Power Aircraft ID:** `<aircraft_id>` (`original/aircraft/<aircraft_id>.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `<YYYY|YYYY>` (`original/aircraft/<aircraft_id>_squadrons.ini`)
- **Modeled Variant:** <exact block/mark, radar/sensors, guns, external stations>
- **Status Notes:** <mandatory when badge is `AUTHENTIC_FLAGGED`; optional for `HISTORICAL_VERIFIED` caveats>
- **Mod Override File:** `mod/aircraft/<aircraft_id>.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|

## Hardpoint Mapping

<Summary of station ratings, max external stores, takeoff/trap weight limits, and wiring/plumbing rules with primary source citation.>

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/<aircraft_id>.ini` |
|---|---|---|---|
| `Station1` | <Real station ID> | <Physical position> | <Racks / stores or Unused rationale> |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|

## Primary & Accredited Sources
1. <Author/Agency>, [<Document Title & Publication/Order Number>](https://...)

## In-Game Verification
- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1`.
- **Visual & Session Log Check:** Verified in Sea Power v0.9.3 Unit Reference (underside + front/side-quarter angles, `DateBased_*` / `LoadoutDate_*` UI checks) with 0 mod or aircraft errors/warnings in session log `<session_log.html>`.
```

---

## Sea Power Technical Architecture (v0.9.3 Engine Mechanics)

### Verified Aircraft Loadout INI Schema
From direct inspection of `original\aircraft\usn_f-14a.ini`, `usn_a-6e.ini`, `rn_frs1.ini`, `usn_sh-3h.ini`, `usaf_b-52g.ini`, and `raf_victor_k2.ini`:

- **`[WeaponSystems]` block:**
  - `AvailableLoadouts=<CommaSeparatedKeys>` — Loadout options exposed in Flight Deck UI and Mission Editor.
  - `DateBased_<Alias>=0,<ammo_id>|<YYYY>,<ammo_id>...` — Dynamically swaps munitions based on scenario date (for example `DateBased_Sidewinder=0,usn_aim-9h|1977,usn_aim-9l|1985,usn_aim-9m`).
  - `LoadoutDate_<LoadoutKey>=<YYYY>` — Gates an entire loadout behind a historical introduction year (for example `LoadoutDate_AntiShipHeavy=1983`).
- **`[WeaponSystemN]` hardpoint definition:**
  - `Station1..N=x,y,z` and optional `StationNRotation=rx,ry,rz` (weapon attachment rotation added in v0.9.0).
  - Named rack/offset pairs (`<Tag>Positions=...`, `<Tag>Rotations=...`), referenced on stations as `StationK=<ammo_id>|<Tag>` (missing offset tags prevent weapon spawning, per the [Sea Power Kitbashing Guide](https://steamcommunity.com/sharedfiles/filedetails/?id=3369747503)).
  - Internal bays (`HideWeaponsInsideSystem=True`, `OpenSystemAnimation`, `CloseSystemAnimation`).
- **`[WeaponSystemN<LoadoutKey>]` loadout sections:**
  - Mandatory/standard slots: `Default`, `Empty`, `Ferry`, plus role keys from `original\language_en\loadout_names.ini`.
  - Verified operational parameters used across vanilla aircraft: `ReadyUpTime` (minutes), `CoolDownTime` (minutes), `SubModelsToHide` (toggles 3D submeshes such as `MER_*`, `Phoenix_Pallets`, `Drop_Tanks`, `IRM_Rails`), `SalvoFireAmount`, `LevelAttack`, `EnableSensorSystems`, `Fuel`, `AdditionalMass`, `LockWingSweep`, `AIRoleOverride`, `TransportCapacity`, and `SupplySystem_*` tanker/resupply overrides.
- **Ammunition & logistics coupling (`original\ammunition\*.ini`):**
  - Weapons declare `Mass` (kg, directly impacting aircraft range calculation), `AmmoPoints`, `IOCDate`, `FOCDate`, and optional `SupplyCategory` (`Harpoon`, `AirTorpedo`, `SovietAdvancedASM`, `AdvancedARM`, `Ovod`, `Phoenix`, `AM39`).
  - Drop tanks declare `Type=Fueltank` and `Fuel=<kg>` (and must be checked carefully — for example, `usn_tank_267_f-14.ini` carries a vanilla comment noting `Fuel=1636` because its single mesh originally doubled fuel).

### Override Strategy (Locked in Phase 0 Spike)
Sea Power supports INI meta-commands (`#!alias`, `#!copy`, `#!prepend`, `#!extend` — verified in `original\aircraft\raf_victor_k2.ini` using `#!copy`) as well as v0.9.0 **file layers** ([Sea Power v0.9.0 Steam News](https://store.steampowered.com/news/app/1286220/view/671759271402144728)).

- **Locked architecture (`docs/PHASE0_SPIKE.md`):** Each modified aircraft ships as a **full-file override** copied verbatim from vanilla v0.9.3 `original\aircraft\<id>.ini`, with edits strictly confined to `[WeaponSystems]` and `[WeaponSystem*]` blocks. Full-file overrides guarantee clean station removal, loadout-key deletion, and deterministic parsing across vanilla Sea Power and third-party campaign tools without `#!extend` key-merge leftovers. Patch maintenance across future game builds uses `git diff --no-index` against updated `original\aircraft\*.ini`.

### Empirical Engine & 3D Asset Guardrails (Initial Pilot Learnings)
Direct in-game verification across the initial five flagship pilot airframes (`usn_f-14a`, `usn_a-6e`, `rn_frs1`, `wp_su-24m`, `usn_sh-3h` — now integrated into their respective faction phases) established four mandatory engineering rules for all phases:

1. **`Default` vs. `AvailableLoadouts=` UI visibility:** Sea Power's Unit Reference, Flight Deck UI, and Dynamic Campaign Mod only expose keys listed in `AvailableLoadouts=` (0/143 vanilla aircraft include `Default` in `AvailableLoadouts`). Any signature loadout assigned to `Default` (such as `usn_f-14a` 2-3-2 Fleet CAP) must also be mapped to an explicit `AvailableLoadouts=` key (e.g., `AirToAirLongRange`) so players can select it.
2. **Per-munition `IOCDate` / `FOCDate` reconciliation:** Every `DateBased_*` transition year and `LoadoutDate_*` gate must be cross-checked against Sea Power's `IOCDate` and `FOCDate` fields in `original\ammunition\*.ini` alongside primary historical sources.
3. **`SubModelsToHide` 3D geometry rule:** Never assume a submodel's 3D role from its INI identifier alone. Sea Power reuses submodel meshes across store types — for example, `[AKU58]` (`wp_su-24M_AKU-58`) on `wp_su-24m` and `wp_su-24a` is the shared single-store inner-wing pylon adapter bridging the wing glove to `PTB-3000` drop tanks, `FAB-1500` bombs, and heavy missiles. Never add a submodel to `SubModelsToHide` unless vanilla already hides it under the same store/station type, or it is explicitly verified from a **front/side 3D angle** in-game (underside views alone can hide floating air gaps).
4. **Vanilla INI/UI anomaly checks:** Audit every aircraft for phantom internal-bay store coordinates (e.g., `usn_sh-3h` vanilla `y=0.01` cabin sonobuoy stack), orphaned `SalvoFireAmount` lines referencing unequipped weapons (e.g., `wp_su-24m` `wp_fab-500`/`wp_rbk-500`), and vanilla UI/localization bugs (e.g., `original\language_en\loadout_names.ini` line 45 trailing tab on `SEADAdvanced`, and `_<Nation>` display bugs in Unit Reference and Mission Editor tooltips). Every tested and validated Sea Power engine, UI, base-asset, or vanilla-INI bug is tracked in [`docs/GAME_BUGS.md`](docs/GAME_BUGS.md).

### Compatibility Contract
1. **Standardized loadout keys first:** Map historical loadouts to the existing canonical keys in `original\language_en\loadout_names.ini` (`Default`, `Empty`, `Ferry`, `AirToAir`, `AirToAirLongRange`, `AirToAirIntercept`, `Strike`, `StrikeLongRange`, `StrikePrecision`, `StrikeHeavy`, `StrikeDemo`, `StrikeLowAlt`, `CAS`, `CASLight`, `AntiArmor`, `LandAttack`, `AntiShip`, `AntiShipLongRange`, `AntiShipPrecision`, `AntiShipHeavy`, `ASW`, `ASWHunter`, `ASWHunterLight`, `ASWKiller`, `ASWBomb`, `ASWLongRange`, `SEAD`, `SEADLongRange`, `SEADAdvanced`, `AEW`, `Recon`, `EW`, `Transport`, `Tanker`, `Gun`).
2. **Never silently delete scenario-referenced keys:** Before removing any vanilla key from an aircraft's `AvailableLoadouts`, scan `original\missions` and `original\campaigns` for references (`FlightDeck_ReadyUpTask*`, `AllowedLoadouts`). If a vanilla mission depends on a key, retain that key with the closest verified historical loadout (or flag explicitly).
3. **Vanilla-only loadout key scope:** Strictly refines and date-gates existing canonical vanilla loadout keys in `original\language_en\loadout_names.ini` (no custom loadout keys added), avoiding `MISSING TEXT` localization issues and maximizing compatibility with vanilla scenarios, Task Force Mode, and Dynamic Campaign Mod.
4. **Mod Manager load order:** Instruct users to place this mod **above** `Base Game` (`original`) and **below** any mission/unit pack that intentionally requires custom fictional loadouts for a specific scenario, per the hierarchical load order documented in the [Sea Power EA Manual](https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1286220/manuals/9d1acaf69b93dc4b95044ce5894476713ea1bb0e/SeaPower_Manual_en003.pdf?t=1773348754).

---

## Official Steam Workshop Guidelines and Sea Power Compliance

Every aspect of packaging, metadata, content licensing, and publication must comply with both Valve's platform policies and Triassic Games' Sea Power Workshop rules:

### Valve / Steam Platform Requirements
- **Steam Subscriber Agreement (Sections 6.A & 6.B):** All Workshop Contributions are non-commercial Subscriptions under Valve's UGC license; the uploader must own or hold valid rights to every file, text, and image submitted ([Steam Subscriber Agreement](https://store.steampowered.com/agreement)).
- **Steam Online Conduct & UGC Rules:** No unlawful, offensive, defamatory, or commercial/advertising content; no copyright/trademark infringement; no malicious files or deceptive descriptions; content must be pertinent to Sea Power ([Steam Online Conduct](https://store.steampowered.com/online_conduct/); [Steam Rules and Guidelines for Discussions, Reviews, and UGC](https://help.steampowered.com/en/faqs/view/6862-8119-C23E-EA7B)).
- **Account & Verification Prerequisites:** Must upload from a non-limited Steam account that owns Sea Power directly (Family Sharing / temporary licenses cannot upload to Steam Workshop, per [Steamworks Workshop Documentation](https://partner.steamgames.com/doc/features/workshop)). First-time UGC uploads require email verification and may pass through Valve's moderation queue before becoming publicly visible ([Steam Support — UGC Approval](https://help.steampowered.com/en/wizard/HelpWithUGCSubmission/)).
- **No external download mandates:** The Workshop item must be self-contained, tested, and ready to play — never an empty placeholder or a stub requiring external downloads.

### Triassic Games / Sea Power Modding & Workshop Requirements
- **Folder layout & upload tool:** Per the [Sea Power EA Manual](https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1286220/manuals/9d1acaf69b93dc4b95044ce5894476713ea1bb0e/SeaPower_Manual_en003.pdf?t=1773348754), place the deployable mod in `Sea Power_Data\StreamingAssets\rubbeldiekatz_historical_aircraft_loadouts\` mirroring `original\`. Upload exclusively through the in-game **Main Menu > Mods > Create Mod** interface (with Steam running). Never select `StreamingAssets` or `StreamingAssets\original` (rejected as forbidden paths).
- **Required `_info.ini` metadata & game version compatibility:** Include `_info.ini` at the mod root with localized `[Language_en]` `Name` and `Description` plus `[Compatibility]` `ApproximateVersion=0.9.3` so Sea Power's Mod Manager does not raise version-compatibility errors ([Triassic Games Official Compatibility Thread](https://steamcommunity.com/app/1286220/discussions/3/592904149587412154/)).
- **Preview image constraints:** Must be `< 1 MB`, `.jpg` format, ideally square (tile view), stored inside the mod folder in `StreamingAssets` for the in-game picker, and either original artwork or an in-game Sea Power screenshot owned by the author ([Sea Power EA Manual](https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1286220/manuals/9d1acaf69b93dc4b95044ce5894476713ea1bb0e/SeaPower_Manual_en003.pdf?t=1773348754)).
- **Workshop Policy Update (Effective January 1, 2027 / Enforced February 1, 2027):** Triassic Games requires all Workshop **DLL/code mods** to publish matching public source code on GitHub and link the repository in the Workshop description; **data-only unit/INI mods without executable code are exempt** ([Sea Power Steam Workshop Policy Update](https://steamcommunity.com/app/1286220/eventcomments/358763165797853042); [Console & PC Gaming Coverage](https://consolepcgaming.com/sea-power-workshop-dll-mods-will-need-public-source-code-starting-jan-1/)). Even though this mod contains zero executable code, linking [github.com/rabauke80/sea-power-historical-aircraft-loadouts](https://github.com/rabauke80/sea-power-historical-aircraft-loadouts) in the Steam Workshop description ensures maximum transparency, community source review, and issue tracking.
- **Staged release discipline:** Perform initial Workshop upload with visibility set to **Hidden** (or **Friends Only**), unsubscribe/remove any conflicting local copy, test the live subscribed Steam Workshop copy end-to-end in-game, and only then flip visibility to **Public**. Keep the in-game Workshop change-note text short and plain ASCII, putting full release notes in `CHANGELOG.md` and the Workshop description.

---

## Repository Structure and GitHub Workflow

Remote repository: [https://github.com/rabauke80/sea-power-historical-aircraft-loadouts](https://github.com/rabauke80/sea-power-historical-aircraft-loadouts)

### Repository Layout

```text
<repo-root>/
├── MOD_CONCEPT.md                       # Living architectural & historical specification (this file)
├── README.md                            # Public overview, installation, load order, and citation policy
├── CHANGELOG.md                         # (planned for v1.0 release) Release history keyed to mod version & Sea Power build
├── LICENSE                              # Apache-2.0 (applies to original loadout edits, dossiers & scripts; base-game Sea Power INI data remains Triassic Games / MicroProse IP)
├── docs/
│   ├── PHASE0_SPIKE.md                  # Empirical Phase 0 override architecture decision record
│   ├── VERIFICATION_MATRIX.md           # Deterministic 143-aircraft status tracker (generated via scripts/update_verification_matrix.ps1)
│   ├── assets/                          # Auto-generated light/dark verification-progress SVGs for README.md
│   ├── ASSET_GAPS.md                    # Documented historical weapons absent from vanilla 471 munitions
│   ├── WEAPON_SOURCES.md                # Canonical shared weapon IOC/FOC timelines and live-verified primary source links
│   ├── GAME_BUGS.md                     # Tested and validated Sea Power engine, UI, localization, base-asset, and vanilla-INI bugs
│   ├── SOURCES.md                       # Canonical Source Tier Hierarchy, platform references, and dossier index
│   └── research/
│       ├── usn/                         # Per-aircraft dossiers (e.g., usn_f-14a.md)
│       ├── usaf/
│       ├── usmc/
│       ├── rn/
│       ├── raf/
│       ├── ara/
│       ├── wp/
│       └── ...                          # Remaining faction folders matching vanilla prefixes
├── mod/                                 # Clean, self-contained Steam Workshop payload ONLY
│   ├── _info.ini                        # Official metadata + [Compatibility] ApproximateVersion=0.9.3
│   ├── preview.jpg                      # 1024x1024 (< 1 MB) square Steam Workshop & README thumbnail
│   └── aircraft/                        # Full-file INI overrides mirroring original/aircraft/ (loadout sections only edited)
├── workshop/
│   ├── description.bbcode               # Steam Workshop BBCode description (linking GitHub & citations)
│   └── changenote.txt                   # Concise plain-ASCII note for in-game Create Mod uploader
└── scripts/
    ├── validate_mod.ps1                 # Automated INI, ammo-ref, dossier schema, Tier 4 link & matrix sync checks
    ├── update_verification_matrix.ps1   # Deterministic generator for docs/VERIFICATION_MATRIX.md and docs/assets/verification-progress-*.svg
    └── sync_to_game.ps1                 # Copies ONLY mod/ to StreamingAssets/rubbeldiekatz_historical_aircraft_loadouts/ (never touches original/)
```

### `_info.ini` Metadata

```ini
[Language_en]
Name=Historical Aircraft Loadouts
Description=Source-verified, historically accurate aircraft loadouts for Sea Power vanilla aircraft. Research dossiers and citations: https://github.com/rabauke80/sea-power-historical-aircraft-loadouts

[Compatibility]
;ApproximateVersion checks MAJOR and MINOR match and accepts higher PATCH versions.
ApproximateVersion=0.9.3
```

### Licensing & IP Boundary
- The repository is licensed under **Apache-2.0**, covering all original loadout edits, research dossiers, documentation, and validation/sync scripts.
- Underlying base-game Sea Power `.ini` content retained inside full-file overrides remains the intellectual property of Triassic Games and MicroProse Software and is distributed solely for non-commercial Sea Power modding in compliance with MicroProse and Steam Workshop terms.

### Git Workflow & Quality Gates
- **Branching & commits:** Verified, validated aircraft overrides and their research dossiers are committed per aircraft (or tightly coupled variant family, such as `wp_su-24a` + `wp_su-24m`) directly to `main` (or via short-lived batch branches for larger faction passes), pairing `docs/research/<prefix>/<id>.md` with `mod/aircraft/<id>.ini` so every INI line has traceable provenance in Git history.
- **Automated pre-release validation (`scripts/validate_mod.ps1` & `scripts/update_verification_matrix.ps1`):**
  1. Verify every referenced ammunition ID exists in `original/ammunition/*.ini` and every `|<RackTag>` offset exists as `<RackTag>Positions` in the target aircraft INI.
  2. Verify every key in `AvailableLoadouts` exists in vanilla `loadout_names.ini` and has a matching `[WeaponSystemN<Key>]` section.
  3. Verify every modified aircraft has a dossier in `docs/research/<prefix>/<id>.md` with the authoritative Shields.io status badge on line 3 (`2da44e` green for `HISTORICAL_VERIFIED`, `d29922` yellow for `AUTHENTIC_FLAGGED`, with zero redundant `- **Verification Status:**` bullet and mandatory `- **Status Notes:**` on `AUTHENTIC_FLAGGED`), strictly standardized metadata bullets (`Sea Power Aircraft ID`, `Squadron Service Window`, `Modeled Variant`, optional `Status Notes`, `Mod Override File`), exactly the five canonical H2 headings in order (`## Weapon IOC / FOC Reconciliation`, `## Hardpoint Mapping`, `## Loadout Audit`, `## Primary & Accredited Sources`, `## In-Game Verification`), exact column headers and row counts across all three tables, strict per-row `Loadout Audit` keys, `LoadoutDate_*`-synced date gates (`YYYY` or `-`), and verdicts (`HISTORICAL_VERIFIED`, `AUTHENTIC_FLAGGED`, or `REMOVED`) synced with `AvailableLoadouts`, plain numbered Markdown-link citations with zero bare URLs, and standardized `In-Game Verification` bullets (`Automated Validation` and `Visual & Session Log Check`).
  4. Enforce documentation hygiene: zero Tier 4 Wikipedia URLs in dossiers or `docs/ASSET_GAPS.md`, zero internal option-letter/number shorthand in tracked docs or INI files, and zero hard-coded local Steam paths in public docs.
  5. Verify `docs/VERIFICATION_MATRIX.md` is synchronized with `mod/aircraft/*.ini` and `docs/research/*/*.md` (regenerated deterministically via `scripts/update_verification_matrix.ps1`).
  6. Verify `mod/preview.jpg` exists, is `< 1,000,000` bytes, and `mod/` contains no `.git`, build, or temporary artifacts.
- **In-game visual & functional QA:** Inspect each modified aircraft in Unit Reference / Mission Editor / Flight Deck UI across:
  1. **Both underside AND front/side-quarter 3D angles** to catch clipping, stray racks, or floating pylon air gaps (`SubModelsToHide` regressions).
  2. **`DateBased_*` hover tooltips (`*` suffix)** and `(YYYY)` `LoadoutDate_*` tags across scenario dates.
  3. **Sea Power HTML session logs** (`0` errors or warnings referencing the modified aircraft or `rubbeldiekatz_historical_aircraft_loadouts`).
  4. **Carrier/airbase magazine deduction** where accountable `SupplyCategory` weapons are modified.

---

## Phased Delivery Roadmap

| Phase | Scope | Aircraft Count | Status | Key Deliverables & Exit Criteria |
|---|---|---:|---|---|
| **Phase 0: Technical Spike & Repo Setup** | Engine override test + Git setup | 0 (1 test airframe) | Complete | Empirically locked full-file override architecture (`docs/PHASE0_SPIKE.md`), initialized Git repo at `rabauke80/sea-power-historical-aircraft-loadouts`, and built `validate_mod.ps1` and `sync_to_game.ps1`. |
| **Phase 1: US Naval, Marine & Air Force** | Historical `usn_*` (21), `usmc_*` (2), `usaf_*` (14, incl. `usaf_kc-10`, `usaf_vc-137c`) | 37 | In Progress | Full NATOPS and USAF `-1`/`-34-1-1` backed coverage of US carrier air wings, maritime patrol, tactical/strategic aviation, and support aircraft (see `docs/VERIFICATION_MATRIX.md` for live counts). |
| **Phase 2: South Atlantic 1982 & UK Forces** | `rn_*` (10), `raf_*` (7, incl. `raf_sc-7`), `ara_*` (7) | 24 | In Progress | Complete Royal Navy, RAF, and Argentine Navy/Air Force coverage (directly aligned with Sea Power v0.9.0+ Falklands campaigns). |
| **Phase 3: Warsaw Pact / Soviet Aviation** | Historical `wp_*` (27) | 27 | In Progress | Complete Soviet Naval Aviation (AV-MF), VVS, and PVO coverage with verified Soviet weapon/rack designations. |
| **Phase 4: Allied, Regional & PLA Forces** | `fr_*` (10), `jasdf_*` (3), `jmsdf_*` (3, incl. `jmsdf_us-1`), `raaf_*` (4), `ran_*` (1), `iaf_*` (2), `iriaf_*` (4), `irina_*` (1), `iqaf_*` (1), `fab_*` (1), `pla_*` (8), `plan_*` (1) | 39 | Pending | Complete operator-specific historical loadouts for France, Japan, Australia, Israel, Iran, Iraq, Brazil, and China (`37 + 24 + 27 + 39 = 127` in-scope historical military aircraft; `16` excluded = `143` total vanilla), followed by full vanilla-mission regression pass and Steam Workshop v1.0 release. |

---

## Confirmed Design Decisions (Recorded 2026-12-28)

| Decision | Confirmed Choice | Notes |
|---|---|---|
| **Mod Display Name** | `Historical Aircraft Loadouts` | Used in `_info.ini` (`[Language_en] Name`) and Steam Workshop listing |
| **Steam Workshop Author** | `Rubbeldiekatz` | Verified from Steam Workshop profile |
| **`StreamingAssets` Folder Slug** | `rubbeldiekatz_historical_aircraft_loadouts` | Dedicated top-level folder under `Sea Power_Data\StreamingAssets\` to avoid collisions |
| **7 Non-Historical / What-If Airframes** | **Untouched vanilla defaults** | Classified `NON_HISTORICAL_AIRFRAME` (`usn_v-19a`, `wp_mig-28`, `wp_p-42`, `wp_p-42_rldn`, `wp_taifun`, `wp_taifun_ew`, `wp_mig-23a`) and documented in `docs/VERIFICATION_MATRIX.md` |
| **Loadout Key Scope** | **Existing vanilla loadout keys only** | Refine and date-gate canonical `loadout_names.ini` keys without adding custom keys |
| **Missing Historical Weapons (`ENGINE_ASSET_GAP`)** | **Vanilla munitions only** (`ammunition\*.ini`, 471 assets) | Do not author custom munitions; if a verified historical weapon is absent from vanilla, either omit the loadout or use the closest verified vanilla equivalent explicitly tagged `AUTHENTIC_FLAGGED` and logged in `docs/ASSET_GAPS.md` |

---

## Source & Verification Disclosure

All locally inspected Sea Power v0.9.3 (Build 261116) files, Steam Workshop policy citations, and modding documentation URLs are maintained centrally in [`docs/SOURCES.md`](docs/SOURCES.md). Per-aircraft historical citations live inside each aircraft's dossier under `docs/research/`.
