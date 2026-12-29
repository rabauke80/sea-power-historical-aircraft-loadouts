# Research Dossier: `wp_su-24m` (Sukhoi Su-24M Fencer-D)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `wp_su-24m` (`original/aircraft/wp_su-24m.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1979` (`original/aircraft/wp_su-24m_squadrons.ini`; prototype T6M-22 tested 1976, T6M-8M first flight 24 July 1977, State Joint Trials Dec 1976–May 1981, first serial Su-24M Izdeliye 44 built at Novosibirsk summer 1979, first troop deliveries June 1981 to 760th IISAP Lipetsk, formal Soviet Government acceptance Decree 22 June 1983)
- **Modeled Variant:** Sukhoi Su-24M (Izdeliye 44 / Fencer-D) all-weather frontline strike bomber (`PNS-24M Tigr` navigation-attack system, `Kaira-24` laser-TV sighting/designation system, `Orion-A` radar, `SPO-15` RWR, probe-and-drogue aerial refueling, internal `GSh-6-23M` 23 mm cannon with 500 rounds, 8 external weapon stations)
- **Status Notes:** Exact across all operational service (1982+ through the 22 June 1983 acceptance decree onward); narrow 1979–1981 pre-acceptance trials gap (`R-60` vs. vanilla `wp_aa-8` `R-60MK`) documented below and in `docs/ASSET_GAPS.md`.
- **Mod Override File:** `mod/aircraft/wp_su-24m.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `LoadoutDate_StrikePrecision` | None | **`1980`** | `wp_as-14a`: unset (always available); `wp_aa-8`: - / **1982** | `Kh-29L` accepted into Soviet Air Force service in **1980** ([929th GLITs MO History](https://niivvs.narod.ru/history10.html); [Pervov, Domestic Missile Weapons](https://litresp.ru/chitat/ru/%D0%9F/pervov-mihail/otechestvennoe-raketnoe-oruzhie/13)). |
| `LoadoutDate_AntiShip` | None | **`1980`** | `wp_as-14b`: unset (always available); `wp_aa-8`: - / 1982 | `Kh-29T` accepted into Soviet Air Force service in **1980** ([929th GLITs MO History](https://niivvs.narod.ru/history10.html); [Pervov, Domestic Missile Weapons](https://litresp.ru/chitat/ru/%D0%9F/pervov-mihail/otechestvennoe-raketnoe-oruzhie/13)). |
| `LoadoutDate_AntiShipPrecision` | None | **`1980`** | `wp_as-13`: unset (always available); `wp_apk-9`: container | `Kh-59 Ovod` (`Izdeliye D-9`) with `APK-8`/`APK-9` datalink pod accepted **1980** (some sources 1981; State Prize 1984); `Su-24M` was the sole Soviet carrier ([Markovskiy and Perov, Soviet Air-to-Surface Missiles](https://ukr.bulletpicker.com/pdf/%D0%A1%D0%BE%D0%B2%D0%B5%D1%82%D1%81%D0%BA%D0%B8%D1%85%20%D0%90%D0%B2%D0%B8%D0%B0%D1%86%D0%B8%D0%BE%D0%BD%D0%BD%D1%8B%D0%B5%20%D0%A0%D0%B0%D0%BA%D0%B5%D1%82%D1%8B%20%D0%92%D0%BE%D0%B7%D0%B4%D1%83%D1%85-%D0%B7%D0%B5%D0%BC%D0%BB%D1%8F.pdf); [Project Orlan Kh-59](https://projectorlan.com/articles/kh-59.html)). `Default` remains ungated to preserve vanilla mission `Northern Vigil.ini` (dated 1 June 1988). |
| `LoadoutDate_SEAD` | None | **`1980`** | `wp_as-11`: unset (always available); `wp_fantasmagoria`: container | `Kh-58` accepted **1980** (`Kh-58U` state trials completed **1982**) paired with `L-080/L-081 Fantasmagoria` ([Markovskiy and Perov](https://ukr.bulletpicker.com/pdf/%D0%A1%D0%BE%D0%B2%D0%B5%D1%82%D1%81%D0%BA%D0%B8%D1%85%20%D0%90%D0%B2%D0%B8%D0%B0%D1%86%D0%B8%D0%BE%D0%BD%D0%BD%D1%8B%D0%B5%20%D0%A0%D0%B0%D0%BA%D0%B5%D1%82%D1%8B%20%D0%92%D0%BE%D0%B7%D0%B4%D1%83%D1%85-%D0%B7%D0%B5%D0%BC%D0%BB%D1%8F.pdf); [Airwar.ru Kh-58U](https://airwar.ru/weapon/avz/x58u.html)). |
| `AntiShipLongRange` (`wp_kab-500l`) | None | **Unchanged (`1979+`)** | `wp_kab-500l`: unset (always available) | `KAB-500L` accepted **1975**, predating `ServiceDate=1979` ([Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html)). |
| Self-defense `wp_aa-8` (`R-60MK`) | Always `wp_aa-8` | **Unchanged (`wp_aa-8`)** | `wp_aa-8`: - / **1982** | Base `R-60` entered service in **1974** and `R-60M` in **1982**. Sea Power v0.9.3 contains only `wp_aa-8` (`R-60MK`, 44 kg); from 1982 onward (covering operational VVS/AV-MF service after the June 1983 acceptance decree) `wp_aa-8` is exact, while in the narrow 1979–1981 pre-acceptance window it serves as the closest vanilla substitute for 1974 `R-60`. |

## Hardpoint Mapping

Per Andrey Fomin's monograph ([Fomin 1996, Frontline Bomber Su-24](https://djvu.online/file/cEizQCb8lLOxD)), [Moscow Aviation Institute Su-24M Technical Reference](https://oat.mai.ru/gal_la_2/la20_14/TXT_02.html), [Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html), and [2FLY.KZ Su-24 Armament](https://www.2fly.kz/bombardirovschiki/vooruzhenie-su-24), the Su-24M has empty mass `~21,200–22,300 kg` (Sea Power `EmptyMass=21200.0`), internal fuel `9,800 kg`, maximum takeoff weight `39,700 kg`, maximum external combat payload **`8,000 kg`**, and **8 external stations** (4 underwing including 2 wet fixed inner pylons and 2 swiveling outer pylons rated to `500 kg` each, plus 4 ventral fuselage stations).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/wp_su-24m.ini` |
|---|---|---|---|
| `Station1` | №1 / №2 (center-section pair, wet) | Left Wing Glove Inner (Fixed) | `FT3000` (`PTB-3000`), `AS13` (`Kh-59`), `AS14` (`Kh-29L/T`), `AS11` (`Kh-58`), `FAB1500` (`FAB-1500`), `FAB250MBD3Wing` (`3x FAB-250`), `FAB500TwinWing` (`2x FAB-500`), `BM8InnerTwin` (`2x B-8M1`), `S25TwinWing` (`2x S-25`) |
| `Station2` | №3 / №4 (lateral fuselage pair) | Left Rear Fuselage Lateral | `FAB250Twin` / single `wp_fab-250`, `FAB500` (`FAB-500`, `KAB-500L`), `RBK500` (`RBK-500`) |
| `Station3` | №3 / №4 (lateral fuselage pair) | Right Rear Fuselage Lateral | `FAB250Twin` / single `wp_fab-250`, `FAB500` (`FAB-500`, `KAB-500L`), `RBK500` (`RBK-500`) |
| `Station4` | №1 / №2 (center-section pair, wet) | Right Wing Glove Inner (Fixed) | `FT3000` (`PTB-3000`), `AS13` (`Kh-59`), `AS14` (`Kh-29L/T`), `AS11` (`Kh-58`), `FAB1500` (`FAB-1500`), `FAB250MBD3Wing` (`3x FAB-250`), `FAB500TwinWing` (`2x FAB-500`), `BM8InnerTwin` (`2x B-8M1`), `S25TwinWing` (`2x S-25`) |
| `Station5` | №7 | Forward Fuselage Centerline | `APK9` (`APK-9`), `Fantasmagoria` (`L-080/L-081`), single `wp_fab-250`, `FAB500` (`FAB-500`, `FAB-1500`), `RBK500` (`RBK-500`) |
| `Station6` | №8 (wet) | Rear Fuselage Centerline | `AS14Center` (`Kh-29L/T`), single `wp_fab-250`, `FAB500` (`FAB-500`, `KAB-500L`), `RBK500` (`RBK-500`) |
| `Station7` | №5 / №6 (outer wing pair, 500 kg max) | Left Wing Outer (Swiveling) | `AA8` / `APU-60-2Left` (`R-60MK`), `FAB500` (`FAB-500`), `S25Outer` (`S-25`) |
| `Station8` | №5 / №6 (outer wing pair, 500 kg max) | Right Wing Outer (Swiveling) | `AA8` / `APU-60-2Right` (`R-60MK`), `FAB500` (`FAB-500`), `S25Outer` (`S-25`) |

- **Loadout Mass Verification (All Within 8,000 kg Max External Load):**
  - `Default` / `AntiShipPrecision`: `2x 930 + 260 + 2x 44 = 2,208 kg`
  - `Strike`: `12x 227 + 2x 44 = 2,812 kg`
  - `StrikeLongRange`: `2x 2,570 + 4x 227 + 2x 44 = 6,136 kg`
  - `StrikePrecision`: `3x 660 + 2x 44 = 2,068 kg`
  - `StrikeHeavy`: `10x 500 = 5,000 kg`
  - `StrikeDemo`: `3x 1,500 + 2x 44 = 4,588 kg`
  - `CAS`: `4x 376 + 4x 500 + 4x 44 = 3,680 kg`
  - `AntiArmor`: `6x ~420 = ~2,520 kg`
  - `AntiShip`: `3x 680 + 2x 44 = 2,128 kg`
  - `AntiShipLongRange`: `2x 2,570 + 3x 500 + 2x 44 = 6,728 kg`
  - `SEAD`: `2x 640 + 260 + 2x 44 = 1,628 kg`

## Loadout Audit

Vanilla `AvailableLoadouts` had 14 slots; modded `AvailableLoadouts` retains 12 historically verified slots (`Strike,StrikeLongRange,StrikePrecision,StrikeHeavy,StrikeDemo,CAS,AntiArmor,AntiShip,AntiShipLongRange,AntiShipPrecision,SEAD,Gun`) plus `Default`, `Ferry`, and `Empty`.

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean (internal 23 mm `GSh-6-23M`, 500 rds) | Unchanged | `HISTORICAL_VERIFIED` | Standard clean configuration ([Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html)). |
| `Gun` | - | Internal 23 mm `GSh-6-23M` (500 rds) | Unchanged | `HISTORICAL_VERIFIED` | Standard cannon-only configuration ([Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html)). |
| `Ferry` | - | `2x PTB-3000` (Stn 1, 4) | Unchanged | `HISTORICAL_VERIFIED` | Standard 2-tank ferry config (`PTB-2000` centerline tank logged as `OMITTED` asset gap). `AKU58` stays visible because Sea Power uses `wp_su-24M_AKU-58` as the shared single-store inner-wing pylon adapter. |
| `Default` | - | `2x Kh-59` (Stn 1, 4) + `1x APK-9` (Stn 5) + `2x R-60MK` (Stn 7, 8) | Unchanged | `HISTORICAL_VERIFIED` | Hidden fallback. Signature `Su-24M` standoff load; preserves vanilla mission `Northern Vigil.ini` (dated 1 June 1988) ([Markovskiy and Perov](https://ukr.bulletpicker.com/pdf/%D0%A1%D0%BE%D0%B2%D0%B5%D1%82%D1%81%D0%BA%D0%B8%D1%85%20%D0%90%D0%B2%D0%B8%D0%B0%D1%86%D0%B8%D0%BE%D0%BD%D0%BD%D1%8B%D0%B5%20%D0%A0%D0%B0%D0%BA%D0%B5%D1%82%D1%8B%20%D0%92%D0%BE%D0%B7%D0%B4%D1%83%D1%85-%D0%B7%D0%B5%D0%BC%D0%BB%D1%8F.pdf)). |
| `Strike` | - | `12x FAB-250` (Stn 1–6 via `MBD3-U6-68` & twin racks) + `2x R-60MK` (Stn 7, 8) | Unchanged | `HISTORICAL_VERIFIED` | Matches 3-bomb `MBD3-U6-68` limit for longer `FAB-250 M-62` bombs (up to 14x max) plus self-defense AAMs ([Oruzhie.info Su-24M](http://oruzhie.info/voennye-samolety/144-su-24); [Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html)). |
| `StrikeLongRange` | - | `2x PTB-3000` (Stn 1, 4) + `4x FAB-250` (Stn 2, 3, 5, 6) + `2x R-60MK` (Stn 7, 8) | Unchanged | `HISTORICAL_VERIFIED` | Standard tanked fuselage bombing load (`AKU58` stays visible to bridge `PTB-3000` to the wing glove). |
| `StrikePrecision` | 1980 | Mixed `2x Kh-29L` (Stn 1, 4) + `1x Kh-29T` (Stn 6) + `2x Kh-25` (Stn 7, 8) | **`3x Kh-29L` (Stn 1, 4, 6) + `2x R-60MK` (Stn 7, 8)** | `HISTORICAL_VERIFIED` | Replaces unverified 3-missile mix with documented homogeneous `3x Kh-29L` (`AKU-58-1`) + `2x R-60M` strike load ([Fomin 1996](https://djvu.online/file/cEizQCb8lLOxD); [Aviatsiya i Kosmonavtika 1995/06](http://www.libma.ru/transport_i_aviacija/aviacija_i_kosmonavtika_1995_06/p35.php); [929th GLITs MO](https://niivvs.narod.ru/history10.html)). |
| `StrikeHeavy` | - | `10x FAB-500 M-62` (twin Stn 1, 4 + single Stn 2, 3, 5, 6, 7, 8) | Unchanged | `HISTORICAL_VERIFIED` | Exact documented `10x FAB-500 M-62` configuration ([Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html); [Oruzhie.info Su-24M](http://oruzhie.info/voennye-samolety/144-su-24)). |
| `StrikeDemo` | - | `3x FAB-1500 M-54` (Stn 1, 4, 5) + `2x R-60MK` (Stn 7, 8) | Unchanged | `HISTORICAL_VERIFIED` | Exact documented `3x FAB-1500` on `BD4-U` (combat-proven in Afghanistan; `AKU58` stays visible to bridge `FAB-1500` to Stn 1, 4) ([VAUL Afghanistan Su-24](https://vaul.ru/izdatelstvo/letchiki-o-poletakh-rasskazy/su-24-v-afganistane); [Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html)). |
| `CAS` | - | `4x B-8M1` (Stn 1, 4 twin) + `4x RBK-500` (Stn 2, 3, 5, 6) + `4x R-60MK` (Stn 7, 8 `APU-60-2`) | Unchanged | `HISTORICAL_VERIFIED` | Confirmed twin `B-8M1` carriage on inner wings, fuselage `RBK-500`, and twin `APU-60-2`/`P-62` `4x R-60M` ([Moscow Aviation Institute Su-24M](https://oat.mai.ru/gal_la_2/la20_14/TXT_02.html); [Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html)). |
| `AntiArmor` | - | `6x S-25` (twin Stn 1, 4 + single Stn 7, 8) | Unchanged | `HISTORICAL_VERIFIED` | Exact documented `6x O-25` / `S-25` heavy rocket configuration ([Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html); [Fomin 1996](https://djvu.online/file/cEizQCb8lLOxD)). |
| `AntiShip` | 1980 | Mixed `2x Kh-29T` (Stn 1, 4) + `3x KAB-500L` (Stn 2, 3, 6) + `2x R-60MK` (Stn 7, 8); **bug: `SalvoFireAmount=wp_fab-500,4`** | **`3x Kh-29T` (Stn 1, 4, 6) + `2x R-60MK` (Stn 7, 8)**; bogus `SalvoFireAmount` removed | `HISTORICAL_VERIFIED` | Replaces unverified mixed TV/LGB load with documented homogeneous `3x Kh-29T` fire-and-forget ASM load used by VVS/AV-MF ([Fomin 1996](https://djvu.online/file/cEizQCb8lLOxD); [Aviaport Kh-29](https://www.aviaport.ru/news/749023/)). |
| `AntiShipLongRange` | - | `2x PTB-3000` (Stn 1, 4) + `3x KAB-500L` (Stn 2, 3, 6) + `2x R-60MK` (Stn 7, 8) | Unchanged | `HISTORICAL_VERIFIED` | Documented ventral `KAB-500L` carriage with inner-wing drop tanks and self-defense AAMs (`AKU58` stays visible to bridge `PTB-3000` to the wing glove) ([AviaDejaVu Su-24M](https://aviadejavu.ru/Site/Crafts/Craft21191.htm); [Airwar.ru Su-24M](https://www.airwar.ru/enc/bomber/su24m.html)). |
| `AntiShipPrecision` | 1980 | `2x Kh-59` (Stn 1, 4) + `1x APK-9` (Stn 5) + `2x R-60MK` (Stn 7, 8) | Same stores; added `1980` date gate | `HISTORICAL_VERIFIED` | Exact documented `Kh-59` + `APK-9` standoff load ([Markovskiy and Perov](https://ukr.bulletpicker.com/pdf/%D0%A1%D0%BE%D0%B2%D0%B5%D1%82%D1%81%D0%BA%D0%B8%D1%85%20%D0%90%D0%B2%D0%B8%D0%B0%D1%86%D0%B8%D0%BE%D0%BD%D0%BD%D1%8B%D0%B5%20%D0%A0%D0%B0%D0%BA%D0%B5%D1%82%D1%8B%20%D0%92%D0%BE%D0%B7%D0%B4%D1%83%D1%85-%D0%B7%D0%B5%D0%BC%D0%BB%D1%8F.pdf); [Project Orlan Kh-59](https://projectorlan.com/articles/kh-59.html)). |
| `SEAD` | 1980 | `2x Kh-58` (Stn 1, 4) + `2x KAB-500L` (Stn 2, 3) + `1x Fantasmagoria` (Stn 5) + `2x R-60MK` (Stn 7, 8) | **`2x Kh-58` (Stn 1, 4) + `1x Fantasmagoria` (Stn 5) + `2x R-60MK` (Stn 7, 8)** | `HISTORICAL_VERIFIED` | Removes unverified simultaneous `KAB-500L` overflight bombs to match pure documented Soviet `Kh-58` + `L-080/L-081 Fantasmagoria` standoff SEAD load ([Airwar.ru Kh-58U](https://airwar.ru/weapon/avz/x58u.html); [TsKBA Enterprise History](https://oboron-prom.ru/page,24,predpriyatiya-351-400.html)). |
| `SEADLongRange` | - | `2x PTB-3000` (Stn 1, 4) + `2x RBK-250` (Stn 2, 3) + `Fantasmagoria` (Stn 5) + `2x Kh-25MP` (Stn 7, 8); bug: `SalvoFireAmount=wp_rbk-500,1` | **Removed** | `REMOVED` | Unhistorical: `Kh-25MP` required `BA-58 Vyuga`/`Vyuga-17` (`MiG-27`, `Su-17M3/M4`), NOT `L-080/L-081 Fantasmagoria` ([Russian Aviation Museum Kh-25M](https://xn--80aafy5bs.xn--p1ai/aviamuseum/dvigateli-i-vooruzhenie/aviatsionnoe-vooruzhenie/sssr/aviatsionnye-rakety/upravlyaemye-rakety/ur-vozduh-poverhnost/takticheskaya-aviatsionnaya-raketa-h-25/takticheskaya-aviatsionnaya-raketa-h-25m/); [GRAU Index L-077/L-080](https://cdck-file-uploads-us1.s3.dualstack.us-west-2.amazonaws.com/flex016/uploads/cartridgecollectors/original/3X/a/6/a6eb80e6c6e78ae788fd11e38e3344a9b06a6f87.pdf)). `Kh-58` and `PTB-3000` also compete for Stn 1, 4 and centerline `PTB-2000` is missing in vanilla v0.9.3. Zero vanilla missions reference this key. |
| `Recon` | - | `2x PTB-3000` (Stn 1, 4) + `wp_pod_kkrm_vrecon` (Stn 5) + `2x R-60MK` (Stn 7) + `wp_pod_tangazh_elint` (Stn 8) | **Removed** | `REMOVED` | Unhistorical: `SRS-14 Tangazh` belonged strictly to the dedicated unarmed `Su-24MR` (centerline station №8, never outer wing) and `KKR-M` belonged to `Su-17M3R/M4R` ([Airwar.ru Su-24MR](https://airwar.ru/enc/spy/su24mr.html); [GlobalSecurity Su-24MR](https://www.globalsecurity.org/military/world/russia/su-24mr.htm); [CombatAVIA Su-24](https://www.combatavia.info/index2su24.html)). Zero vanilla missions reference this key. |

## Vanilla Mission Compatibility Check

- Searched all vanilla `StreamingAssets/original/missions/**/*.ini` files for `wp_su-24m`.
- Only one mission references `wp_su-24m`: `original/missions/NATO/Northern Vigil.ini` (line 77 `Date=1988,6,1`, line 421 `wp_su-24m=Default,8`).
- `Default` is unchanged and `Northern Vigil.ini` is unaffected by removing `SEADLongRange` and `Recon` or adding `1980` date gates.

## Primary & Accredited Sources

1. Andrey Fomin, [Фронтовой бомбардировщик Су-24 (Frontline Bomber Su-24, 1996)](https://djvu.online/file/cEizQCb8lLOxD)
2. Viktor Markovskiy and Konstantin Perov, [Советские авиационные ракеты «воздух-земля» (Soviet Air-to-Surface Missiles, Exprint, 2005)](https://ukr.bulletpicker.com/pdf/%D0%A1%D0%BE%D0%B2%D0%B5%D1%82%D1%81%D0%BA%D0%B8%D1%85%20%D0%90%D0%B2%D0%B8%D0%B0%D1%86%D0%B8%D0%BE%D0%BD%D0%BD%D1%8B%D0%B5%20%D0%A0%D0%B0%D0%BA%D0%B5%D1%82%D1%8B%20%D0%92%D0%BE%D0%B7%D0%B4%D1%83%D1%85-%D0%B7%D0%B5%D0%BC%D0%BB%D1%8F.pdf)
3. Mikhail Pervov, [Отечественное ракетное оружие 1946–2000 (Domestic Missile Weapons 1946–2000)](https://litresp.ru/chitat/ru/%D0%9F/pervov-mihail/otechestvennoe-raketnoe-oruzhie/13)
4. 929th GLITs MO RF (State Flight Test Center), [History — Kh-29L/T Acceptance (1980)](https://niivvs.narod.ru/history10.html)
5. Krylya Rodiny (2009 No. 12), [Su-24M Development and Trials Timeline](https://archive.org/stream/krylya-rodiny-1957-2010/2009,%20N12/%D0%9A%D1%80%D1%8B%D0%BB%D1%8C%D1%8F%20%D0%A0%D0%BE%D0%B4%D0%B8%D0%BD%D1%8B%202009_12_djvu.txt)
6. Aviatsiya i Kosmonavtika (1995 No. 06), [Su-24M SUO-1-6M and Standard Loads](http://www.libma.ru/transport_i_aviacija/aviacija_i_kosmonavtika_1995_06/p35.php)
7. Moscow Aviation Institute (MAI), [Su-24M Technical Reference](https://oat.mai.ru/gal_la_2/la20_14/TXT_02.html)
8. Airwar.ru Encyclopedia, [Su-24M](https://www.airwar.ru/enc/bomber/su24m.html), [Su-24MR](https://airwar.ru/enc/spy/su24mr.html), and [Kh-58U](https://airwar.ru/weapon/avz/x58u.html)
9. Russian Aviation Museum, [Kh-25M / Kh-25MP Vyuga Pairing](https://xn--80aafy5bs.xn--p1ai/aviamuseum/dvigateli-i-vooruzhenie/aviatsionnoe-vooruzhenie/sssr/aviatsionnye-rakety/upravlyaemye-rakety/ur-vozduh-poverhnost/takticheskaya-aviatsionnaya-raketa-h-25/takticheskaya-aviatsionnaya-raketa-h-25m/)
10. TsKBA Enterprise History, [L-080/L-081 Fantasmagoria for Kh-58](https://oboron-prom.ru/page,24,predpriyatiya-351-400.html)
11. GRAU Index Tables, [L-077 PRGS-1VP and L-080 Fantasmagoria-A](https://cdck-file-uploads-us1.s3.dualstack.us-west-2.amazonaws.com/flex016/uploads/cartridgecollectors/original/3X/a/6/a6eb80e6c6e78ae788fd11e38e3344a9b06a6f87.pdf)
12. VAUL, [Afghanistan Su-24 Combat Account (3x FAB-1500)](https://vaul.ru/izdatelstvo/letchiki-o-poletakh-rasskazy/su-24-v-afganistane)
13. Project Orlan, [Kh-59 Ovod and APK-9](https://projectorlan.com/articles/kh-59.html)
14. CombatAVIA, [Su-24 / Su-24MR](https://www.combatavia.info/index2su24.html) and GlobalSecurity, [Su-24MR](https://www.globalsecurity.org/military/world/russia/su-24mr.htm)
15. AviaDejaVu, [Su-24M Ventral KAB-500L Carriage & AV-MF Service](https://aviadejavu.ru/Site/Crafts/Craft21191.htm)
16. Oruzhie.info, [Su-24M Armament & Bomb Racks](http://oruzhie.info/voennye-samolety/144-su-24), 2FLY.KZ, [Su-24 Armament](https://www.2fly.kz/bombardirovschiki/vooruzhenie-su-24), and Aviaport, [Kh-29 ASM Reference](https://www.aviaport.ru/news/749023/)

## In-Game Verification

- **Visual Verification (2026-12-28 & 2026-12-29):**
  1. **Verified:** `Source: Historical Aircraft Loadouts`, 12 selectable `AvailableLoadouts` plus `Default`, `Empty`, and `Ferry` (no `SEADLongRange`, no `Recon`, no `AS-10`/`AS-12`/`RBK-250` in armament summary).
  2. **Verified (`AKU58` front-angle fix, 2026-12-29):** Front-quarter inspection of `StrikeLongRange` initially revealed an air gap above the `PTB-3000` drop tanks when `AKU58` was added to `SubModelsToHide`. Checking `wp_su-24a.ini` and `wp_su-24m.ini` confirmed Sea Power uses `wp_su-24M_AKU-58` as the shared single-store inner-wing pylon adapter for `PTB-3000`, `FAB-1500`, and heavy missiles (hiding it only when `MBD3` or `TwinRack` adapters replace it). Restored `AKU58` visibility on `Ferry`, `StrikeLongRange`, `StrikeDemo`, and `AntiShipLongRange`; front-quarter re-check of `Strike Demolition` (`3x FAB-1500 M-54` + `2x AA-8`) and `Strike Long Range` (`2x PTB-3000` + `4x FAB-250` + `2x AA-8`) confirmed flush pylon contact with zero air gap.
  3. **Verified:** `Default`, `StrikePrecision` (`3x AS-14A` on Stn 1, 4, 6 + `2x AA-8` on Stn 7, 8), `AntiShip` (`3x AS-14B` on Stn 1, 4, 6 + `2x AA-8` on Stn 7, 8), `AntiShipPrecision` (`2x AS-13` + `APK-9` + `2x AA-8`), and `SEAD` (`2x AS-11` + `Fantasmagoria` + `2x AA-8`, with ventral `KAB-500L` removed) all align cleanly.
  4. **Verified:** `(1980)` date tags display accurately on `Strike Precision(1980)`, `Anti Ship(1980)`, `Anti Ship Precision(1980)`, and `SEAD(1980)`.
  5. **Verified:** `Strike` (`12x FAB-250` + `2x AA-8`), `Strike Heavy` (`10x FAB-500 M-62`), `Close Air Support` (`80x S-8` + `4x RBK-500` + `4x AA-8`), `AntiTank` (`6x S-25`), `Gun Only`, and `Empty` render cleanly with zero clipping or stray racks.
