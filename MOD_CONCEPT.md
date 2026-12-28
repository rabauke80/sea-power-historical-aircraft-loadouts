# Sea Power: Historical Aircraft Loadouts — Steam Workshop Mod Concept

## Executive Summary

**Sea Power: Historical Aircraft Loadouts** is a data-only Steam Workshop modification for **Sea Power: Naval Combat in the Missile Age** (Steam App ID `1286220`, developed by Triassic Games and published by MicroProse Software) targeting the current vanilla baseline (**v0.9.3 Build 261116**).

The mod replaces unverified, game-balanced, or anachronistic vanilla aircraft weapon configurations with **researched, source-cited, historically accurate loadouts** for every vanilla aircraft in Sea Power. Every loadout decision is governed by first-order engineering and historical principles:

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

| Tier | Source Class | Examples | Permissible Use |
|---|---|---|---|
| **Tier 1 (Primary Official)** | Operator flight, weapons, and tactical manuals; official government/military archives | USN NATOPS (`NAVAIR 01-*`), USAF `-1` / `-34-1-1` Tactical Manuals, RN/RAF AP manuals, SAC/TAC/USAFE Standard Conventional Load (SCL) tables, Soviet RLE/armament manuals, declassified DoD/MoD/CIA/DIA reports, official war diaries | Authoritative proof for `HISTORICAL_VERIFIED` |
| **Tier 2 (Primary Visual & Documentary)** | Dated archival combat/operational photography with identified unit, location, and date; official squadron histories and cruise books | National Archives (NARA), IWM, Defense Visual Information Distribution Service (DVIDS), Navy History and Heritage Command (NHHC), verified cruise books | Confirms actual operational carriage and station symmetry; pairs with Tier 1 for `HISTORICAL_VERIFIED` |
| **Tier 3 (Authoritative Secondary)** | Peer-reviewed or defense-historian monographs citing primary archives | Norman Friedman, Yefim Gordon / Dmitriy Komissarov (Soviet aircraft), Tony Holmes / Osprey Combat Aircraft (where citing primary logs), Jane's All the World's Aircraft (contemporaneous annual editions), Royal Navy Falklands official histories | Acceptable for `HISTORICAL_VERIFIED` when cross-corroborated by >=2 independent Tier 3 sources or a Tier 1/2 source; single-source Tier 3 claims without primary citation are flagged `AUTHENTIC_FLAGGED` |
| **Tier 4 (Disallowed as Sole Evidence)** | Wikipedia, forums, other video game wikis (DCS, War Thunder, CMO), AI summaries, unattributed blogs | Wikipedia articles, Reddit posts, unsourced modeling threads | **Never cited as proof.** May only be used as a discovery index to locate Tier 1–3 primary references. |

### Four-State Classification Framework

Every single loadout on every aircraft receives exactly one classification tag in its research dossier and in-file INI comment header. Whenever primary documentation permits, strict `HISTORICAL_VERIFIED` is prioritized over `AUTHENTIC_FLAGGED`:

1. **`HISTORICAL_VERIFIED`**
   - Exact aircraft variant, operator, operational period, ordnance types, quantities, and station/pylon positions are confirmed by Tier 1/2 sources (or corroborated Tier 3 sources referencing primary documentation).
   - No unverified substitutions.

2. **`AUTHENTIC_FLAGGED`**
   - Used strictly when (a) historical documentation confirms weapon capability and operational doctrine for that variant/operator, but exact station-by-station symmetry, rack count, or drop-tank pairing for a specific mission slot is ambiguous across sources, OR (b) Sea Power's vanilla asset library or 3D hardpoint model lacks the exact historical weapon/rack/pod and requires a documented closest-vanilla equivalent.
   - **Mandatory disclosure:** Must include an explicit `[FLAG_REASON]`, `[SOURCE_BOUNDARY]` (what is proven vs. what is ambiguous), and `[ENGINE_CONSTRAINT]` (if applicable).

3. **`NON_HISTORICAL_AIRFRAME`**
   - Applies to the 7 cancelled, fictional, or what-if vanilla airframes (`usn_v-19a`, `wp_mig-28`, `wp_p-42`, `wp_p-42_rldn`, `wp_taifun`, `wp_taifun_ew`, `wp_mig-23a`). Never presented as historical fact.

4. **`UNARMED_NO_LOADOUT`**
   - Applies to verified unarmed civilian or non-combat military airframes where zero offensive ordnance loadouts is historically correct.

### Per-Aircraft Research Dossier & Approval Gate (Stored in `docs/research/`)

Before any aircraft `.ini` file is edited, a structured **Finding / Verdict / Proposed Change** audit is presented and explicitly approved, and its Markdown dossier (`docs/research/<faction>/<aircraft_id>.md`) is recorded using the standardized template below (including a mandatory four-column **Hardpoint Mapping** table):

```markdown
# Research Dossier: `<aircraft_id>` (<Official Designation & Operator>)

- **Sea Power Aircraft ID:** `<aircraft_id>` (`original\aircraft\<aircraft_id>.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `<YYYY|YYYY>` (`original\aircraft\<aircraft_id>_squadrons.ini`)
- **Modeled Variant:** <exact block/mark, radar/sensors, guns, external stations>
- **Verification Status:** `HISTORICAL_VERIFIED` | `AUTHENTIC_FLAGGED`
- **Mod Override File:** `mod\aircraft\<aircraft_id>.ini`

## Weapon IOC / FOC Reconciliation (`DateBased_*` & `LoadoutDate_*` vs. Vanilla `ammunition/*.ini`)

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla Munition `IOCDate` / `FOCDate` | Primary Historical Basis |
|---|---|---|---|---|

## Hardpoint Mapping (<Manual / Airframe> vs. Sea Power `<aircraft_id>.ini`)

<Summary of station ratings, max external stores, takeoff/trap weight limits, and wiring/plumbing rules with primary source citation.>

| Sea Power Station | Real <Aircraft> Station | Position | Supported Racks / Stores in `mod\aircraft\<aircraft_id>.ini` |
|---|---|---|---|
| `Station1` | <Real station ID> | <Physical position> | <Racks / stores or Unused rationale> |

## Loadout Audit (Vanilla vs. Modded)

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict |
|---|---|---|---|---|

## Primary & Accredited Sources
1. <Author/Agency, Document Title, Publication/Order Number, Date, URL>

## In-Game Verification
- <Automated validation result, Unit Reference visual checks from underside + front/side-quarter angles, DateBased/LoadoutDate UI checks, and clean session log ID>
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

### Empirical Engine & 3D Asset Guardrails (Phase 1 Learnings)
Direct in-game verification across the five Phase 1 pilot airframes established four mandatory engineering rules for all subsequent phases:

1. **`Default` vs. `AvailableLoadouts=` UI visibility:** Sea Power's Unit Reference, Flight Deck UI, and Dynamic Campaign Mod only expose keys listed in `AvailableLoadouts=` (0/143 vanilla aircraft include `Default` in `AvailableLoadouts`). Any signature loadout assigned to `Default` (such as `usn_f-14a` 2-3-2 Fleet CAP) must also be mapped to an explicit `AvailableLoadouts=` key (e.g., `AirToAirLongRange`) so players can select it.
2. **Per-munition `IOCDate` / `FOCDate` reconciliation:** Every `DateBased_*` transition year and `LoadoutDate_*` gate must be cross-checked against Sea Power's `IOCDate` and `FOCDate` fields in `original\ammunition\*.ini` alongside primary historical sources.
3. **`SubModelsToHide` 3D geometry rule:** Never assume a submodel's 3D role from its INI identifier alone. Sea Power reuses submodel meshes across store types — for example, `[AKU58]` (`wp_su-24M_AKU-58`) on `wp_su-24m` and `wp_su-24a` is the shared single-store inner-wing pylon adapter bridging the wing glove to `PTB-3000` drop tanks, `FAB-1500` bombs, and heavy missiles. Never add a submodel to `SubModelsToHide` unless vanilla already hides it under the same store/station type, or it is explicitly verified from a **front/side 3D angle** in-game (underside views alone can hide floating air gaps).
4. **Vanilla INI/UI anomaly checks:** Audit every aircraft for phantom internal-bay store coordinates (e.g., `usn_sh-3h` vanilla `y=0.01` cabin sonobuoy stack), orphaned `SalvoFireAmount` lines referencing unequipped weapons (e.g., `wp_su-24m` `wp_fab-500`/`wp_rbk-500`), and vanilla localization quirks (e.g., `original\language_en\loadout_names.ini` line 45 has a trailing tab after `SEAD Advanced` that shifts `(YYYY)` tags past the dropdown width).

### Compatibility Contract
1. **Standardized loadout keys first:** Map historical loadouts to the existing canonical keys in `original\language_en\loadout_names.ini` (`Default`, `Empty`, `Ferry`, `AirToAir`, `AirToAirLongRange`, `AirToAirIntercept`, `Strike`, `StrikeLongRange`, `StrikePrecision`, `StrikeHeavy`, `StrikeDemo`, `StrikeLowAlt`, `CAS`, `CASLight`, `AntiArmor`, `LandAttack`, `AntiShip`, `AntiShipLongRange`, `AntiShipPrecision`, `AntiShipHeavy`, `ASW`, `ASWHunter`, `ASWHunterLight`, `ASWKiller`, `ASWBomb`, `ASWLongRange`, `SEAD`, `SEADLongRange`, `SEADAdvanced`, `AEW`, `Recon`, `EW`, `Transport`, `Tanker`, `Gun`).
2. **Never silently delete scenario-referenced keys:** Before removing any vanilla key from an aircraft's `AvailableLoadouts`, scan `original\missions` and `original\campaigns` for references (`FlightDeck_ReadyUpTask*`, `AllowedLoadouts`). If a vanilla mission depends on a key, retain that key with the closest verified historical loadout (or flag explicitly).
3. **Vanilla-only loadout key scope:** v1.0 strictly refines and date-gates existing vanilla loadout keys in `original\language_en\loadout_names.ini` (no custom loadout keys added), avoiding `MISSING TEXT` localization issues and maximizing compatibility with vanilla scenarios, Task Force Mode, and Dynamic Campaign Mod.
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
├── MOD_CONCEPT.md                  # Living architectural & historical specification (this file)
├── README.md                       # Public overview, installation, load order, and citation policy
├── CHANGELOG.md                    # Release history keyed to mod version & Sea Power build
├── LICENSE                         # Apache-2.0 (applies to original loadout edits, dossiers & scripts; base-game Sea Power INI data remains Triassic Games / MicroProse IP)
├── docs/
│   ├── PHASE0_SPIKE.md             # Empirical Phase 0 override architecture decision record
│   ├── VERIFICATION_MATRIX.md      # Master 143-aircraft status tracker (tier, flags, build tested)
│   ├── ASSET_GAPS.md               # Documented historical weapons absent from vanilla 471 munitions
│   ├── SOURCES.md                  # Master bibliography with full URLs / archival identifiers
│   └── research/
│       ├── usn/                    # Per-aircraft dossiers (e.g., usn_f-14a.md)
│       ├── usaf/
│       ├── usmc/
│       ├── rn/
│       ├── raf/
│       ├── ara/
│       ├── wp/
│       └── ...                     # Remaining faction folders matching vanilla prefixes
├── mod/                            # Clean, self-contained Steam Workshop payload ONLY
│   ├── _info.ini                   # Official metadata + [Compatibility] ApproximateVersion=0.9.3
│   ├── preview.jpg                 # < 1 MB square Workshop thumbnail
│   └── aircraft/                   # Full-file INI overrides mirroring original/aircraft/ (loadout sections only edited)
├── workshop/
│   ├── description.bbcode          # Steam Workshop BBCode description (linking GitHub & citations)
│   └── changenote.txt              # Concise plain-ASCII note for in-game Create Mod uploader
└── scripts/
    ├── validate_mod.ps1            # Automated syntax, station/offset, ammo-ref & citation checks
    └── sync_to_game.ps1            # Copies ONLY mod/ to StreamingAssets/rubbeldiekatz_historical_aircraft_loadouts/ (never touches original/)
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
- **Automated pre-release validation (`validate_mod.ps1`):**
  1. Verify every referenced ammunition ID exists in `original\ammunition\*.ini`.
  2. Verify every `|<RackTag>` offset exists as `<RackTag>Positions` in the target aircraft's `[WeaponSystemN]`.
  3. Verify every key in `AvailableLoadouts` has a matching `[WeaponSystemN<Key>]` section and a localized entry in `loadout_names.ini`.
  4. Verify no vanilla mission/campaign `FlightDeck_ReadyUpTask` or `AllowedLoadouts` key was broken.
  5. Verify every modified aircraft has a completed dossier in `docs/research/<prefix>/<id>.md` containing the required `## Hardpoint Mapping` table (`| Sea Power Station |`), zero uncited claims, and every `AUTHENTIC_FLAGGED` item explicitly documented.
  6. Verify `mod/preview.jpg` is `< 1,000,000` bytes and `mod/` contains no `.git`, build, or temporary artifacts.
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
| **Phase 1: Pilot Batch (5 Flagships)** | `usn_f-14a`, `usn_a-6e`, `rn_frs1`, `wp_su-24m`, `usn_sh-3h` | 5 | Complete (5/5 verified) | Validated research dossier rigor across fighter, carrier strike, V/STOL, Soviet strike, and ASW helicopter roles; visually verified `DateBased_*`/`LoadoutDate_*`, 3D pylons (underside + front-quarter), and clean session logs in v0.9.3. |
| **Phase 2: US Naval, Marine & Air Force** | Remaining armed `usn_*` (18), `usmc_*` (2), `usaf_*` (12) | 32 | Next | Full NATOPS and USAF `-1`/`-34-1-1` backed coverage of US carrier air wings, maritime patrol, and tactical/strategic aviation. |
| **Phase 3: South Atlantic 1982 & UK Forces** | Remaining armed `rn_*` (9), `raf_*` (6), `ara_*` (7) | 22 | Pending | Complete Royal Navy, RAF, and Argentine Navy/Air Force coverage (directly aligned with Sea Power v0.9.0+ Falklands campaigns). |
| **Phase 4: Warsaw Pact / Soviet Aviation** | Remaining historical `wp_*` (26) | 26 | Pending | Complete Soviet Naval Aviation (AV-MF), VVS, and PVO coverage with verified Soviet weapon/rack designations. |
| **Phase 5: Allied, Regional & PLA Forces** | `fr_*` (10), `jasdf_*` (3), armed `jmsdf_*` (2), `raaf_*` (4), `ran_*` (1), `iaf_*` (2), `iriaf_*` (4), `irina_*` (1), `iqaf_*` (1), `fab_*` (1), `pla_*` (8), `plan_*` (1) | 38 | Pending | Complete operator-specific historical loadouts for France, Japan, Australia, Israel, Iran, Iraq, Brazil, and China. |
| **Phase 6: Edge-Case Audit & Workshop v1.0** | 7 `NON_HISTORICAL_AIRFRAME` + 13 `UNARMED_NO_LOADOUT` audit | 20 | Pending | Final audit table covering all **143/143** vanilla aircraft (`5 + 32 + 22 + 26 + 38 + 20 = 143`), full regression pass against vanilla missions/campaigns, Hidden Workshop test, and Public Steam Workshop v1.0 release. |

---

## Confirmed Design Decisions (Recorded 2026-12-28)

| Decision | Confirmed Choice | Notes |
|---|---|---|
| **Mod Display Name** | `Historical Aircraft Loadouts` | Used in `_info.ini` (`[Language_en] Name`) and Steam Workshop listing |
| **Steam Workshop Author** | `Rubbeldiekatz` | Verified from Steam Workshop profile |
| **`StreamingAssets` Folder Slug** | `rubbeldiekatz_historical_aircraft_loadouts` | Dedicated top-level folder under `Sea Power_Data\StreamingAssets\` to avoid collisions |
| **7 Non-Historical / What-If Airframes** | **Untouched vanilla defaults** | Classified `NON_HISTORICAL_AIRFRAME` (`usn_v-19a`, `wp_mig-28`, `wp_p-42`, `wp_p-42_rldn`, `wp_taifun`, `wp_taifun_ew`, `wp_mig-23a`) and documented in `docs/VERIFICATION_MATRIX.md` |
| **Loadout Key Scope** | **Existing vanilla loadout keys only** | Refine and date-gate canonical `loadout_names.ini` keys without adding custom keys in v1.0 |
| **Missing Historical Weapons (`ENGINE_ASSET_GAP`)** | **Vanilla munitions only** (`ammunition\*.ini`, 471 assets) | Do not author custom munitions in v1.0; if a verified historical weapon is absent from vanilla, either omit the loadout or use the closest verified vanilla equivalent explicitly tagged `AUTHENTIC_FLAGGED` and logged in `docs/ASSET_GAPS.md` |

---

## Source & Verification Disclosure

- **Local Sea Power v0.9.3 (Build 261116) files inspected (read-only):** `changelog.txt`, `StreamingAssets\original\_info.ini`, `StreamingAssets\original\language_en\loadout_names.ini`, `StreamingAssets\original\language_en\aircraft_names.ini`, `StreamingAssets\original\aircraft\*.ini` (programmatic audit of all 143 vanilla aircraft plus direct inspection of `usn_f-14a.ini`, `usn_a-6e.ini`, `rn_frs1.ini`, `usn_sh-3h.ini`, `usaf_b-52g.ini`, `raf_victor_k2.ini`), `StreamingAssets\original\ammunition\*.ini` (count and `SupplyCategory` audit of all 471 files plus inspection of `usn_tank_267_f-14.ini` and `usn_agm-84a.ini`), `StreamingAssets\original\vessels\usn_cvn_nimitz.ini`, and `StreamingAssets\original\missions\*.ini` (loadout reference scan).
- **External official & community sources cited:**
  - Valve — [Steam Subscriber Agreement (Sections 6.A & 6.B)](https://store.steampowered.com/agreement)
  - Valve — [Steam Online Conduct](https://store.steampowered.com/online_conduct/)
  - Valve — [Rules and Guidelines For Steam: Discussions, Reviews, and User Generated Content](https://help.steampowered.com/en/faqs/view/6862-8119-C23E-EA7B) (English support page returned title-only on direct fetch; substantive UGC clauses were cross-verified via Valve's German/French mirrors and the Steam Online Conduct page.)
  - Valve — [Steamworks Documentation: Steam Workshop](https://partner.steamgames.com/doc/features/workshop)
  - Valve — [Steam Support: User-Generated Content Approval](https://help.steampowered.com/en/wizard/HelpWithUGCSubmission/)
  - Triassic Games — [Sea Power EA Manual (Mod Manager & Steam Workshop sections, excerpted via Steam CDN)](https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1286220/manuals/9d1acaf69b93dc4b95044ce5894476713ea1bb0e/SeaPower_Manual_en003.pdf?t=1773348754)
  - Triassic Games — [How to set game version compatibility for your mods (`_info.ini`)](https://steamcommunity.com/app/1286220/discussions/3/592904149587412154/)
  - Triassic Games — [Sea Power v0.9.0 Release Notes (File Layers & Weapon Rotation)](https://store.steampowered.com/news/app/1286220/view/671759271402144728)
  - Triassic Games — [Sea Power Steam Workshop Policy Update (Dec 21, 2026)](https://steamcommunity.com/app/1286220/eventcomments/358763165797853042) and coverage via [Console & PC Gaming](https://consolepcgaming.com/sea-power-workshop-dll-mods-will-need-public-source-code-starting-jan-1/) (Direct fetch of the Steam announcement detail endpoint failed; policy details verified from the Steam store news preview, event thread, and CPG report.)
  - Community Reference — [Sea Power Kitbashing Guide (INI meta-commands `#!alias`, `#!copy`, `#!prepend`, `#!extend` and station offsets)](https://steamcommunity.com/sharedfiles/filedetails/?id=3369747503)
