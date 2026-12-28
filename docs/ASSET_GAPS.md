# Vanilla Ammunition Asset Gaps (`ENGINE_ASSET_GAP`)

Per confirmed **Option A (Missing Historical Weapons Policy)**, v1.0 strictly uses Sea Power v0.9.3's **471 vanilla `ammunition/*.ini` files** and does not author custom munitions.

Whenever primary research confirms a historical weapon/rack/store that does not exist in Sea Power's vanilla `ammunition/` catalog, log it here with:
- Affected aircraft ID and loadout key
- Historical weapon designation & primary source citation
- Decision taken in v1.0: `OMITTED` or `AUTHENTIC_FLAGGED` (naming the exact vanilla `ammunition/*.ini` substitute)

| Aircraft ID | Loadout Key | Missing Historical Weapon | Primary Source | v1.0 Resolution | Vanilla Substitute (if any) | Notes |
|---|---|---|---|---|---|---|
| `usn_f-14a` | `Default`, `AirToAirLongRange`, `AirToAirIntercept` (1986+) | `AIM-54C` Phoenix (fleet deployment 1985; IOC Dec 1985/1986) | NAVAIR Backgrounder (https://www.navair.navy.mil/node/12701) | `AUTHENTIC_FLAGGED` | `usn_aim-54a` | Vanilla `usn_f-14a.ini` even had `//|1986,usn_aim-54c` commented out; no `usn_aim-54c.ini` exists in vanilla v0.9.3 |
| `usn_a-6e` | Late-SWIP optional standoff (1990+) | `AGM-84E` SLAM (1990 IOC; combat debut 18 Jan 1991, VA-75) | NAWCWPNS Arming the Fleet (https://www.govinfo.gov/content/pkg/GOVPUB-D202-PURL-gpo39984/pdf/GOVPUB-D202-PURL-gpo39984.pdf) | `OMITTED` | None required | Existing 11 vanilla slots are 100% historically valid; no `usn_agm-84e.ini` in vanilla v0.9.3 |
| `usn_a-6e` | Late-SWIP optional standoff (1988-1997) | `AGM-65E` (laser) / `AGM-65F` (IIR) Maverick | NNAM / Osprey Combat Aircraft 221 | `OMITTED` | None required | Vanilla only includes EO `usn_agm-65b` (not USN A-6E); existing 11 vanilla slots do not require Maverick |
