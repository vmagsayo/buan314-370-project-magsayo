# Data audit

File audited: `data/raw/SDGE_Interconnection_Applications_Dataset_Historical-Oct2026.csv` (downloaded 2026-12-17 by scripts/01_download.R). Written by scripts/02_audit.R on 2026-12-17 21:55 EST. Nothing was changed, dropped or saved as data.

Rows read: 414,579 = 414,578 data rows + 1 footer line. Columns: 122. The profile uses the 414,578 data rows.

**Scope used for problem counts:** residential PV rows (Customer Sector = Residential and Technology Type = Photovoltaic) received 2021-09-01 to 2026-08-31: 129,329 rows. All residential PV rows: 350,233.

**How to read the profile:** *Type* comes from all non-blank values: numeric = every value is a number; date = every value is YYYY-MM-DD; code (digits only) = an identifier or code made only of digits; text = anything else. Share missing counts empty cells only. Numeric columns show minimum / median / mean / maximum; date columns show earliest / median / – / latest. Text columns show the three most common values with counts. Values of installer phone, city, zip and CSLB number are withheld because those columns will be dropped at load.

## Column profile

| Column | Type | Share missing | Distinct values | Min / Median / Mean / Max (numeric) | Most common values (categorical) | Problems found |
|---|---|---|---|---|---|---|
| Application Id | text | 0.0% (0) | 414,578 |  | SDGE-INT-1 (1); SDGE-INT-10 (1); SDGE-INT-100 (1) |  |
| Preceding Id | text | 93.9% (389,352) | 25,226 |  | SDGE-INT-100001 (1); SDGE-INT-100020 (1); SDGE-INT-100030 (1) |  |
| Superceding Id | text | 93.9% (389,278) | 25,300 |  | SDGE-INT-100054 (1); SDGE-INT-100069 (1); SDGE-INT-100079 (1) | Data Key calls it "Superseding Id" |
| Location ID | code (digits only) | 0.0% (12) | 330,816 |  | 1354654 (59); 1354850 (21); 1422238 (19) | wrong type (see problem list) |
| Application Status | text | 0.0% (0) | 6 |  | Interconnected (413,121); DECOMMISSIONED-REMOVED (1,288); APPROVED (57) |  |
| Matched CSI Application Number | empty | 100.0% (414,578) | 0 |  |  | always blank |
| Utility | text | 0.0% (0) | 1 |  | SDGE (414,578) |  |
| Service City | text | 14.1% (58,621) | 72 |  | SAN DIEGO (110,083); CHULA VISTA (24,686); ESCONDIDO (22,159) |  |
| Service Zip | code (digits only) | 14.1% (58,621) | 121 |  | 92028 (9,234); 92064 (8,635); 92127 (8,076) | wrong type (see problem list) |
| Service County | text | 0.0% (0) | 2 |  | SAN DIEGO (379,192); ORANGE (35,386) |  |
| Technology Type | text | 0.0% (0) | 8 |  | Photovoltaic (356,941); Battery Energy Storage (57,432); Fuel Cell (82) |  |
| System Size DC | numeric | 0.0% (0) | 33,021 | 0.2 / 5.16 / 8.24 / 12,764 |  |  |
| System Size AC | numeric | 0.0% (0) | 19,368 | 0.2 / 5.02 / 8.06 / 12,764 |  | 382 residential rows above 50 kW |
| Storage Capacity (kWh) | numeric | 86.1% (357,146) | 478 | 0.28 / 9.6 / 12.48 / 45,000 |  |  |
| Storage Size (kW) | numeric | 86.1% (357,146) | 449 | 0.28 / 8.06 / 10.77 / 10,500 |  |  |
| Inverter Size (kW AC) | numeric | 9.4% (38,902) | 1,487 | 0 / 0.01 / 2.23 / 7,625 |  | 65 residential rows above 50; 210,767 residential PV rows below a tenth of System Size AC |
| Tilt | numeric | 23.8% (98,560) | 178 | 0 / 18 / 18.45 / 358 |  | 227 outside 0–90 |
| Azimuth | numeric | 27.4% (113,460) | 361 | 0 / 180 / 185.61 / 360 |  | 431 outside 0–359 |
| Mounting Method | text | 23.8% (98,560) | 3 |  | Rooftop (310,443); Ground (4,822); Mixed (753) |  |
| Tracking | text | 27.4% (113,460) | 4 |  | Fixed (296,298); Single-axis (2,733); Mixed (1,781) |  |
| Customer Sector | text | 0.0% (0) | 6 |  | Residential (407,062); Commercial (6,520); Educational (612) |  |
| App Received Date | date | 0.0% (74) | 7,402 | 1985-10-01 / 2020-09-24 / – / 2026-10-29 | 2023-04-13 (1,519); 2023-04-14 (1,415); 2023-04-12 (1,380) |  |
| App Complete Date | date | 0.0% (74) | 6,290 | 1985-10-01 / 2020-09-30 / – / 2026-10-30 | 2023-02-22 (691); 2023-04-28 (680); 2023-02-27 (594) |  |
| App Approved Date | date | 0.0% (0) | 5,791 | 1982-08-12 / 2020-10-20 / – / 2026-10-30 | 2023-06-30 (726); 2021-04-20 (688); 2023-06-01 (650) |  |
| Decommissioned Date | date | 99.6% (413,121) | 900 | 2004-07-21 / 2023-04-24 / – / 2026-10-21 | 2019-02-15 (62); 2026-10-12 (18); 2025-04-30 (13) |  |
| Self Installer | text | 0.0% (0) | 2 |  | No (406,644); Yes (7,934) |  |
| Installer Name | text | 0.8% (3,236) | 3,468 |  | Sunrun Inc. (49,667); SolarCity (33,575); Baker Electric, Inc. (27,522) | 193 categories spelled more than one way; placeholder text such as "None" |
| Installer Phone | code (digits only) | 2.4% (10,070) | 3,872 |  | values withheld (privacy; dropped at load) | wrong type (see problem list) |
| Installer City | text | 2.4% (9,991) | 708 |  | values withheld (privacy; dropped at load) |  |
| Installer State | text | 2.4% (9,991) | 31 |  | CA (334,174); UT (56,868); MA (11,034) |  |
| Installer Zip | code (digits only) | 2.4% (9,997) | 774 |  | values withheld (privacy; dropped at load) | wrong type (see problem list) |
| CSLB Number | code (digits only) | 23.9% (99,249) | 2,325 |  | values withheld (privacy; dropped at load) | wrong type (see problem list) |
| Third Party Owned | text | 13.9% (57,435) | 2 |  | No (255,161); Yes (101,982) |  |
| Third Party Owned Type | text | 75.4% (312,596) | 4 |  | PPA (84,817); Lease (13,200); Other (3,005) |  |
| Third Party Name | text | 75.4% (312,596) | 1,349 |  | Sunrun Inc. (19,415); Sunrun Inc (16,923); Vivint Solar (11,082) | 160 categories spelled more than one way; placeholder text such as "None" |
| Pace Financed | text | 13.9% (57,435) | 2 |  | No (351,500); Yes (5,643) |  |
| Pace Financier | text | 98.6% (408,954) | 307 |  | HERO (975); Ygrene (579); Hero (528) | 59 categories spelled more than one way |
| Electric Vehicle | text | 0.0% (0) | 2 |  | No (406,818); Yes (7,760) |  |
| Electric Vehicle Count | numeric | 13.9% (57,746) | 18 | 0 / 0 / 0.01 / 270 |  |  |
| System Output Monitoring | text | 23.8% (98,531) | 2 |  | Yes (294,185); No (21,862) |  |
| System Output Reports To Vendor? | text | 32.5% (134,861) | 2 |  | No (166,051); Yes (113,666) |  |
| System Output Monitoring Provider | text | 72.6% (300,912) | 1,060 |  | Sunrun Inc (15,260); SolarEdge Technologies (8,293); SolarCity (8,118) | 153 categories spelled more than one way |
| Total System Cost | numeric | 38.7% (160,261) | 48,124 | 1 / 24,900 / 34,132.86 / 17,561,817 |  | 589 at or below $100; 349 above $1M |
| Itc Cost Basis | numeric | 14.1% (58,452) | 32,355 | 0 / 0 / 8,407.69 / 5,511,686 |  | Data Key calls it "ITC Cost Basis" |
| Cost/Watt | numeric | 14.2% (58,974) | 256,811 | 0 / 4.53 / 4.88 / 50 |  |  |
| Interconnection Program | text | 0.0% (0) | 35 |  | NEM-ST (216,666); NEM (90,115); NBT (33,777) | 3 categories spelled more than one way; placeholder text such as "None" |
| NEM Tariff | text | 0.5% (2,165) | 3 |  | 2.0 (246,619); 1.0 (98,218); NBT (67,576) |  |
| VNEM, NEM-V, NEM-Agg | text | 0.0% (0) | 4 |  | None (410,644); NEM-Agg (3,598); VNEM (281) | placeholder text such as "None" |
| NEMPV or nonNEMPV | text | 0.0% (0) | 2 |  | NEMPV (355,957); nonNEMPV (58,621) |  |
| VNEM ID | code (digits only) | 100.0% (414,549) | 23 |  | 1000002591 (3); 1000005200 (3); 1000003080 (2) | wrong type (see problem list) |
| Project is VNEM, NEM-V, NEM-Agg? | text | 99.1% (410,644) | 1 |  | Yes (3,934) |  |
| Benefitting Accounts | empty | 100.0% (414,578) | 0 |  |  | always blank |
| Received Ca Rebate | text | 98.1% (406,552) | 1 |  | Yes (8,026) | Data Key calls it "Received CA Rebate" |
| Match Somah Application | text | 100.0% (414,549) | 22 |  | SD-SOMAH-00062 (5); SD-SOMAH-00053 (3); SD-SOMAH-00100 (2) | wrong type (see problem list); Data Key calls it "Match SOMAH App" |
| Incentive Program | text | 0.0% (0) | 162 |  | No Funding (406,553); NSHP (3,658); SGIP (2,444) | 2 categories spelled more than one way; placeholder text such as "None" |
| Rebate Amount | numeric | 98.1% (406,561) | 1,871 | 1 / 2,900 / 12,480.72 / 1,739,440 |  |  |
| Generator Model 1 | text | 10.9% (45,335) | 5,554 |  | Q.PEAKDUOBLKML-G10+400 (9,546); Q.PEAKDUOBLKML-G10+405 (5,917); JAM54S31-395/MR (5,758) | 244 categories spelled more than one way; Data Key calls it "Generator Model" |
| Generator Manufacturer 1 | text | 10.9% (45,335) | 493 |  | SunPower (44,436); HanwhaQCELLS (38,525); LG Electronics (19,912) | 79 categories spelled more than one way; Data Key calls it "Generator Manufacturer"; leading or trailing spaces |
| Generator Quantity 1 | numeric | 10.9% (45,335) | 971 | 1 / 16 / 21.88 / 16,828 |  | Data Key calls it "Generator Quantity" |
| Generator Model 2 | text | 99.6% (413,096) | 521 |  | ACPowerwall3012170-xx-y (212); 1850000-XX-Y (116); CS6P-250P (111) | 14 categories spelled more than one way; Data Key calls it "Generator Model" |
| Generator Manufacturer 2 | text | 99.6% (413,096) | 107 |  | TeslaInc. (368); Canadian Solar (239); SolarWorld (111) | 14 categories spelled more than one way; Data Key calls it "Generator Manufacturer" |
| Generator Quantity 2 | numeric | 99.6% (413,096) | 130 | 1 / 11 / 40.96 / 2,686 |  | Data Key calls it "Generator Quantity" |
| Generator Model 3 | text | 100.0% (414,535) | 42 |  | SPR-E20-327 (2); AC-270M/156-60S (1); ART230-60-3-100 (1) | wrong type (see problem list); Data Key calls it "Generator Model" |
| Generator Manufacturer 3 | text | 100.0% (414,535) | 31 |  | HanwhaQCELLS (3); LGElectronicsInc. (3); SolarWorld (3) | 1 categories spelled more than one way; wrong type (see problem list); Data Key calls it "Generator Manufacturer" |
| Generator Quantity 3 | numeric | 100.0% (414,535) | 22 | 1 / 12 / 40.58 / 366 |  | wrong type (see problem list); Data Key calls it "Generator Quantity" |
| Generator Model 4 | text | 100.0% (414,570) | 8 |  | CS6P-260P (1); JC250M-24/Bx (1); LG295N1K-A3 (1) | wrong type (see problem list); Data Key calls it "Generator Model" |
| Generator Manufacturer 4 | text | 100.0% (414,570) | 6 |  | LGElectronicsInc. (3); Canadian Solar (1); RECGroup (1) | wrong type (see problem list); Data Key calls it "Generator Manufacturer" |
| Generator Quantity 4 | numeric | 100.0% (414,570) | 5 | 1 / 5 / 6 / 12 |  | wrong type (see problem list); Data Key calls it "Generator Quantity" |
| Generator Model 5 | text | 100.0% (414,574) | 4 |  | JC245M-24/Bx (1); PS260M-20/U (1); Q.PEAKDUOXL-G10.d485 (1) | wrong type (see problem list); Data Key calls it "Generator Model" |
| Generator Manufacturer 5 | text | 100.0% (414,574) | 4 |  | HanwhaQCELLS (1); Phono Solar Technology (1); Renesola America (1) | wrong type (see problem list); Data Key calls it "Generator Manufacturer" |
| Generator Quantity 5 | numeric | 100.0% (414,574) | 3 | 2 / 10 / 15.5 / 40 |  | wrong type (see problem list); Data Key calls it "Generator Quantity" |
| Generator Model 6 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Model"; always blank |
| Generator Manufacturer 6 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Manufacturer"; always blank |
| Generator Quantity 6 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Quantity"; always blank |
| Generator Model 7 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Model"; always blank |
| Generator Manufacturer 7 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Manufacturer"; always blank |
| Generator Quantity 7 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Quantity"; always blank |
| Generator Model 8 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Model"; always blank |
| Generator Manufacturer 8 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Manufacturer"; always blank |
| Generator Quantity 8 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Quantity"; always blank |
| Generator Model 9 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Model"; always blank |
| Generator Manufacturer 9 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Manufacturer"; always blank |
| Generator Quantity 9 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Quantity"; always blank |
| Generator Model 10 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Model"; always blank |
| Generator Manufacturer 10 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Manufacturer"; always blank |
| Generator Quantity 10 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Quantity"; always blank |
| Generator Model 11 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Model"; always blank |
| Generator Manufacturer 11 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Manufacturer"; always blank |
| Generator Quantity 11 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Generator Quantity"; always blank |
| Inverter Model 1 | text | 9.4% (39,074) | 2,605 |  | SE3800H-US[240V] (21,173); IQ8PLUS-72-2-US[240V] (16,848); IQ7PLUS-72-2-US[240V] (11,760) | 477 categories spelled more than one way; Data Key calls it "Inverter Model" |
| Inverter Manufacturer 1 | text | 9.4% (39,074) | 311 |  | EnphaseEnergyInc. (75,008); SolarEdgeTechnologiesLtd. (52,108); SolarEdge Technologies Ltd. (47,079) | 48 categories spelled more than one way; Data Key calls it "Inverter Manufacturer" |
| Inverter Quantity 1 | numeric | 9.4% (39,074) | 232 | 0 / 1 / 7.89 / 7,600 |  | Data Key calls it "Inverter Quantity" |
| Inverter Model 2 | text | 98.0% (406,161) | 768 |  | SB3800TL-US-22 (240V) (353); ACPowerwall3012170-xx-y (330); SB3000TL-US-22 (240V) (280) | 106 categories spelled more than one way; Data Key calls it "Inverter Model" |
| Inverter Manufacturer 2 | text | 98.0% (406,161) | 88 |  | SMA America (2,014); SolarEdge Technologies Ltd. (1,164); TeslaInc. (941) | 10 categories spelled more than one way; Data Key calls it "Inverter Manufacturer" |
| Inverter Quantity 2 | numeric | 98.0% (406,161) | 45 | 0 / 1 / 1.62 / 157 |  | Data Key calls it "Inverter Quantity" |
| Inverter Model 3 | text | 99.9% (414,228) | 167 |  | STP20000TL-US-10 (480V) (16); CPSSCA25KTL-DO-R/US-480[480V] (15); STP12000TL-US-10 (480V) (14) | 16 categories spelled more than one way; wrong type (see problem list); Data Key calls it "Inverter Model" |
| Inverter Manufacturer 3 | text | 99.9% (414,228) | 33 |  | SMA America (139); ChintPowerSystemsAmerica (36); SolarEdgeTechnologiesLtd. (28) | 5 categories spelled more than one way; wrong type (see problem list); Data Key calls it "Inverter Manufacturer" |
| Inverter Quantity 3 | numeric | 99.9% (414,228) | 18 | 1 / 1 / 2.57 / 75 |  | wrong type (see problem list); Data Key calls it "Inverter Quantity" |
| Inverter Model 4 | text | 100.0% (414,520) | 51 |  | CPSSCA25KTL-DO-R/US-480[480V] (3); STP12000TL-US-10 (480V) (3); STP30000TL-US-10 (480V) (3) | 2 categories spelled more than one way; wrong type (see problem list); Data Key calls it "Inverter Model" |
| Inverter Manufacturer 4 | text | 100.0% (414,520) | 15 |  | SMA America (24); ChintPowerSystemsAmerica (8); SolarEdge Technologies Ltd. (4) | 4 categories spelled more than one way; wrong type (see problem list); Data Key calls it "Inverter Manufacturer" |
| Inverter Quantity 4 | numeric | 100.0% (414,520) | 10 | 1 / 1 / 4.26 / 31 |  | wrong type (see problem list); Data Key calls it "Inverter Quantity" |
| Inverter Model 5 | text | 100.0% (414,563) | 15 |  | CPS SCA28KTL-DO/US-480 (1); CPSSCA60KTL-DO/US-480[480V] (1); M36U_121 [480V] (1) | wrong type (see problem list); Data Key calls it "Inverter Model" |
| Inverter Manufacturer 5 | text | 100.0% (414,563) | 8 |  | SMA America (6); SMAAmerica (2); SolarEdge Technologies Ltd. (2) | 3 categories spelled more than one way; wrong type (see problem list); Data Key calls it "Inverter Manufacturer" |
| Inverter Quantity 5 | numeric | 100.0% (414,563) | 4 | 1 / 1 / 4.13 / 18 |  | wrong type (see problem list); Data Key calls it "Inverter Quantity" |
| Inverter Model 6 | text | 100.0% (414,575) | 3 |  | SE3000H-US [240V] (1); SE3800H-US [240V] (1); STP15000TL-US-10 [480V] [SI1] (1) | wrong type (see problem list); Data Key calls it "Inverter Model" |
| Inverter Manufacturer 6 | text | 100.0% (414,575) | 2 |  | SolarEdge Technologies Ltd. (2); SMA America (1) | wrong type (see problem list); Data Key calls it "Inverter Manufacturer" |
| Inverter Quantity 6 | numeric | 100.0% (414,575) | 2 | 1 / 15 / 10.33 / 15 |  | wrong type (see problem list); Data Key calls it "Inverter Quantity" |
| Inverter Model 7 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Model"; always blank |
| Inverter Manufacturer 7 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Manufacturer"; always blank |
| Inverter Quantity 7 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Quantity"; always blank |
| Inverter Model 8 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Model"; always blank |
| Inverter Manufacturer 8 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Manufacturer"; always blank |
| Inverter Quantity 8 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Quantity"; always blank |
| Inverter Model 9 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Model"; always blank |
| Inverter Manufacturer 9 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Manufacturer"; always blank |
| Inverter Quantity 9 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Quantity"; always blank |
| Inverter Model 10 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Model"; always blank |
| Inverter Manufacturer 10 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Manufacturer"; always blank |
| Inverter Quantity 10 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Quantity"; always blank |
| Inverter Model 11 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Model"; always blank |
| Inverter Manufacturer 11 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Manufacturer"; always blank |
| Inverter Quantity 11 | empty | 100.0% (414,578) | 0 |  |  | Data Key calls it "Inverter Quantity"; always blank |

## Problems found

Counts are for the whole file unless the scope above is named. Each problem shows up to three example rows; *File row* is the line number in the CSV (line 1 is the header). Nothing has been fixed.

### 1. Duplicated Application Id

**Count:** 0 duplicated Ids (0 rows involved); 0 rows with no Application Id

Example rows:

No example rows (count is 0 or the problem is not about rows).

### 2. Footer line at the end of the file

**Count:** 1 line, file line 414,580 of 414,580

Text: `Generated 2026-12-02T18:25:04.737311+00:00`. It has a value in the first column only. It is not counted in the profile above, which uses the 414,578 data rows.

Example rows:

| File row | Application Id (first column) | Every other column |
|---|---|---|
| 414580 | Generated 2026-12-02T18:25:04.737311+00:00 | (blank) |

### 3. Total System Cost at or below $100

**Count:** 589 rows in the whole file; 80 residential PV rows received Sep 2021–Aug 2026

Smallest value: $1.

Example rows:

| File row | Application Id | Customer Sector | Technology Type | System Size AC | Total System Cost | Cost/Watt | Third Party Owned | App Received Date |
|---|---|---|---|---|---|---|---|---|
| 174207 | SDGE-INT-324049 | Residential | Photovoltaic | 5.119 | 16.0 | 0.003125 | No | 2021-11-03 |
| 181691 | SDGE-INT-332669 | Residential | Photovoltaic | 4.131 | 1.0 | 0.000242 | No | 2021-11-05 |
| 185459 | SDGE-INT-336523 | Residential | Photovoltaic | 87.329 | 1.0 | 0.000011 | No | 2021-12-07 |

### 4. Total System Cost above $1 million

**Count:** 349 rows in the whole file; 53 residential PV rows received Sep 2021–Aug 2026

Largest value: $17,561,817.

Example rows:

| File row | Application Id | Customer Sector | Technology Type | System Size AC | Total System Cost | Cost/Watt | Third Party Owned | App Received Date |
|---|---|---|---|---|---|---|---|---|
| 180319 | SDGE-INT-331284 | Residential | Photovoltaic | 98.8 | 1526808.0 | 15.453522 | No | 2021-11-24 |
| 184108 | SDGE-INT-335118 | Residential | Photovoltaic | 113.018 | 1526808.0 | 13.509423 | No | 2021-11-24 |
| 184361 | SDGE-INT-335359 | Residential | Photovoltaic | 111.699 | 1526808.0 | 13.668949 | No | 2021-11-29 |

### 5. Residential systems above 50 kW AC

**Count:** 382 residential rows (all technologies); 364 residential PV; 179 residential PV received Sep 2021–Aug 2026

Largest residential System Size AC: 992.72 kW.

Example rows:

| File row | Application Id | Customer Sector | Technology Type | System Size DC | System Size AC | Inverter Size (kW AC) | Total System Cost |
|---|---|---|---|---|---|---|---|
| 136651 | SDGE-INT-275671 | Residential | Photovoltaic | 203.877 | 200.819 | 0.0333 | 527364.0 |
| 175026 | SDGE-INT-324908 | Residential | Photovoltaic | 57.655 | 57.655 | 0.029 | 139588.0 |
| 175712 | SDGE-INT-325584 | Residential | Photovoltaic | 325.482 | 325.482 | 0.1125 | 457380.0 |

### 6. System Size AC at or below 0

**Count:** 0 rows; 0 in scope

The Data Key says some SDG&E applications before 2011 that were decommissioned may show 0.

Example rows:

No example rows (count is 0 or the problem is not about rows).

### 7. Residential Inverter Size (kW AC) above 50

**Count:** 65 rows; 0 in scope

Largest: 7,625. Compare with System Size AC in the examples.

Example rows:

| File row | Application Id | Customer Sector | Technology Type | System Size AC | Inverter Size (kW AC) | Inverter Quantity 1 | App Received Date |
|---|---|---|---|---|---|---|---|
| 501 | SDGE-INT-10048 | Residential | Photovoltaic | 1.3 | 100.0 | 1 | 2009-12-21 |
| 1671 | SDGE-INT-101593 | Residential | Battery Energy Storage | 4.0 | 258.519 | 1 | 2016-02-05 |
| 4603 | SDGE-INT-104745 | Residential | Photovoltaic | 15.104 | 2079.0 | 2 | 2016-03-01 |

### 8. Residential PV Inverter Size (kW AC) less than one tenth of System Size AC

**Count:** 210,767 rows; 127,870 in scope

Values like these may be in a different unit or per-inverter rather than total; the Data Key does not say. Reported only, not interpreted.

Example rows:

| File row | Application Id | System Size AC | Inverter Size (kW AC) | Inverter Quantity 1 | Inverter Model 1 |
|---|---|---|---|---|---|
| 122635 | SDGE-INT-254111 | 9.555 | 0.24 | 28 | IQ7-60-x-ACM-US [240V] |
| 130832 | SDGE-INT-267778 | 9.011 | 0.0002 | 28 | IQ7PD-72-2-US[240V] |
| 133383 | SDGE-INT-272227 | 9.59 | 0.01 | 1 | SB3.0-1SP-US-41[240V] |

### 9. Tilt outside 0–90 degrees or Azimuth outside 0–359 degrees

**Count:** 227 rows with Tilt out of range; 431 rows with Azimuth out of range

Ranges taken from the Data Key's description of the application forms (tilt 0 to 90, azimuth 0 to 359).

Example rows:

| File row | Application Id | Technology Type | Tilt | Azimuth |
|---|---|---|---|---|
| 89 | SDGE-INT-100079 | Photovoltaic | 18.0 | 360.0 |
| 235 | SDGE-INT-100221 | Photovoltaic | 23.0 | 360.0 |
| 387 | SDGE-INT-100369 | Photovoltaic | 23.0 | 360.0 |

### 10. App Approved Date earlier than App Received Date

**Count:** 0 rows; 0 in scope

Example rows:

No example rows (count is 0 or the problem is not about rows).

### 11. Dates after the download date (2026-12-17)

**Count:** 0 rows

Example rows:

No example rows (count is 0 or the problem is not about rows).

### 12. Categories spelled more than one way

**Count:** 20 columns; 1,593 categories; 271,420 rows use a less common spelling

Matched ignoring case, spaces and punctuation. Example rows: three spellings of the most common Third Party Name.

| Column | Categories with more than one spelling | Rows using a less common spelling |
|---|---|---|
| Inverter Manufacturer 1 | 48 | 72376 |
| Inverter Model 1 | 477 | 62883 |
| Generator Manufacturer 1 | 79 | 48928 |
| Third Party Name | 160 | 34293 |
| System Output Monitoring Provider | 153 | 27153 |
| Interconnection Program | 3 | 12462 |
| Generator Model 1 | 244 | 6941 |
| Pace Financier | 59 | 2161 |
| Installer Name | 193 | 1901 |
| Inverter Manufacturer 2 | 10 | 1222 |
| Inverter Model 2 | 106 | 833 |
| Generator Manufacturer 2 | 14 | 99 |
| Inverter Manufacturer 3 | 5 | 68 |
| Inverter Model 3 | 16 | 38 |
| Incentive Program | 2 | 23 |
| Generator Model 2 | 14 | 23 |
| Inverter Manufacturer 4 | 4 | 9 |
| Inverter Manufacturer 5 | 3 | 4 |
| Inverter Model 4 | 2 | 2 |
| Generator Manufacturer 3 | 1 | 1 |

Examples of the variants (up to three per column, for the eight columns with the most rows affected):

- **Inverter Manufacturer 1**: "SolarEdgeTechnologiesLtd." (52,108) vs "SolarEdge Technologies Ltd." (47,079) vs "SolaredgeTechnologiesLtd." (114) vs "SolarEdge Technologies Ltd" (3) vs "Solar Edge Technologies Ltd" (1) vs "Solaredge Technologies Ltd." (1) vs "Solaredge Technologies, Ltd." (1) vs "SolarEdge Technologies, Ltd." (1)
- **Inverter Manufacturer 1**: "EnphaseEnergyInc." (75,008) vs "Enphase Energy Inc." (15,275) vs "EnphaseEnergy,Inc." (4,981) vs "EnphaseEnergyInc" (29) vs "Enphase Energy, Inc." (1)
- **Inverter Manufacturer 1**: "TeslaInc." (35,164) vs "Tesla Inc" (21) vs "Tesla Inc." (15)
- **Inverter Model 1**: "SE3800H-US[240V]" (21,173) vs "SE3800H-US [240V]" (7,645) vs "SE3800H-US{240V}" (642)
- **Inverter Model 1**: "IQ8PLUS-72-2-US[240V]" (16,848) vs "IQ8PLUS-72-2-US{240V}" (646)
- **Inverter Model 1**: "SE7600H-US[240V]" (8,323) vs "SE7600H-US [240V]" (5,344) vs "SE7600H-US{240V}" (197) vs "SE7600H-US (240V)" (1)
- **Generator Manufacturer 1**: "HanwhaQCELLS" (38,525) vs "Hanwha Q CELLS" (16,581) vs "Hanwha Q-Cells" (883) vs "Hanwha Q Cells" (17)
- **Generator Manufacturer 1**: "LG Electronics Inc." (14,497) vs "LGElectronicsInc." (11,058)
- **Generator Manufacturer 1**: "TeslaInc." (17,423) vs "Tesla Inc." (29)
- **Third Party Name**: "Sunrun Inc." (19,415) vs "Sunrun Inc" (16,923) vs "SUNRUN INC" (2,361) vs "Sunrun INC" (1,032) vs "Sunrun inc." (667) vs "SunrunInc" (334) vs "SunRun Inc" (161) vs "SUNRUN INC." (32) vs "Sunrun inc" (14) vs "Sunrun.Inc" (13) vs "sunrun inc" (9) vs "SunRun INC" (9) vs "SunRun Inc." (4) vs "Sunrun. Inc" (4) vs "SUnrun Inc" (3) vs "SUnrun INC" (3) vs "Sun Run INC" (2) vs "Sunrun.INC" (2) vs "Sunrun  Inc." (1) vs "sunrun INC" (1) vs "Sunrun INc" (1) vs "Sunrun Inc.." (1) vs "SunRun.Inc" (1) vs "SUNRUN.INC" (1)
- **Third Party Name**: "Vivint Solar" (11,082) vs "VIVINT SOLAR" (1,930) vs "Vivint solar" (119) vs "vivint solar" (49) vs "VivintSolar" (28) vs "vivint Solar" (5) vs "Vivint  Solar" (2) vs "Vivint SOlar" (1) vs "Vivint SOLAR" (1) vs "Vivintsolar" (1) vs "VIVINTSOLAR" (1)
- **Third Party Name**: "Sunrun" (4,011) vs "sunrun" (1,505) vs "SunRun" (1,341) vs "SUNRUN" (973) vs "Sun Run" (58) vs "sunRun" (2) vs "sun run" (1) vs "Sun run" (1) vs "SunRUn" (1) vs "SUnrun" (1) vs "SUnRun" (1)
- **System Output Monitoring Provider**: "Sunrun Inc" (15,260) vs "SUNRUN INC" (7,780) vs "Sunrun INC" (1,229) vs "SunrunInc" (431) vs "Sunrun  Inc" (184) vs "Sunrun inc" (99) vs "SunRun Inc" (24) vs "sunrun inc" (15) vs "SUN RUN INC" (13) vs "Sun Run Inc" (5) vs "SunRun INC" (4) vs "Sunrun INc" (2) vs "sunrun Inc" (1) vs "sunrun INC" (1) vs "sUNRUN iNC" (1) vs "SUnrun Inc" (1) vs "SUNRUN iNC" (1)
- **System Output Monitoring Provider**: "Sunrun" (7,589) vs "sunrun" (2,664) vs "SunRun" (1,813) vs "SUNRUN" (494) vs "Sun Run" (69) vs "SunRUn" (3) vs "SUnrun" (2) vs "Sun RUn" (1)
- **System Output Monitoring Provider**: "SolarEdge Technologies" (8,293) vs "Solar Edge Technologies" (1,126) vs "SOLAREDGE TECHNOLOGIES" (484) vs "SolarEdgeTechnologies" (16) vs "solar edge technologies" (8) vs "solaredge technologies" (6) vs "Solaredge Technologies" (4) vs "Solar Edge technologies" (1) vs "SOLAR EDGE TECHNOLOGIES" (1)
- **Interconnection Program**: "NBT/PRD-" (28,866) vs "NBT/PRD" (1,794)
- **Interconnection Program**: "NEM/PRD-" (15,264) vs "NEM/PRD" (10,667)
- **Interconnection Program**: "RES-BCT" (3) vs "RES-BCT-" (1)
- **Generator Model 1**: "Q.PEAKDUOBLKML-G10+400" (9,546) vs "Q.PEAKDUOBLKML-G10400" (1,440)
- **Generator Model 1**: "Q.PEAKDUOBLKML-G10+405" (5,917) vs "Q.PEAKDUOBLKML-G10405" (101)
- **Generator Model 1**: "Q.PEAK DUO BLK-G5 315" (4,264) vs "Q.PEAKDUOBLK-G5315" (312)
- **Pace Financier**: "HERO" (975) vs "Hero" (528) vs "hero" (292) vs "hERO" (1)
- **Pace Financier**: "Ygrene" (579) vs "YGRENE" (213) vs "ygrene" (206) vs "YGrene" (31) vs "Y Grene" (1) vs "yGrene" (1)
- **Pace Financier**: "sunpower" (316) vs "Sun Power" (152) vs "Sunpower" (85) vs "SunPower" (44) vs "SUNPOWER" (1)

Example rows:

| File row | Application Id | Third Party Owned | Third Party Name | App Received Date |
|---|---|---|---|---|
| 4570 | SDGE-INT-104707 | Yes | Sunrun Inc. | 2016-01-29 |
| 63 | SDGE-INT-100054 | Yes | Sunrun Inc | 2015-12-17 |
| 14094 | SDGE-INT-115146 | Yes | SUNRUN INC | 2016-05-05 |

### 13. Residential PV rows received outside September 2021 – August 2026

**Count:** Of 350,233 residential PV rows: 220,108 received before 2021-09-01; 795 after 2026-08-31; 1 with no received date; 129,329 inside the period

The file covers all years, so most out-of-period rows are older applications, not errors.

Example rows:

| File row | Application Id | Customer Sector | Technology Type | App Received Date | App Approved Date |
|---|---|---|---|---|---|
| 2 | SDGE-INT-1 | Residential | Photovoltaic | 1998-07-10 | 1999-01-20 |
| 360230 | SDGE-INT-552777 | Residential | Photovoltaic | 2026-10-02 | 2026-10-07 |
| 137983 | SDGE-INT-27797 | Residential | Photovoltaic | (blank) | 2012-02-02 |

### 14. Columns stored as the wrong type

**Count:** 28 columns

readr's default reading guesses each column's type from its first 1,000 rows. The type in the profile comes from all rows.

| column | issue |
|---|---|
| Location ID | identifier or code made of digits; would be read as a number (leading zeros and exact digits can be lost) |
| Service Zip | identifier or code made of digits; would be read as a number (leading zeros and exact digits can be lost) |
| Installer Phone | identifier or code made of digits; would be read as a number (leading zeros and exact digits can be lost) |
| Installer Zip | identifier or code made of digits; would be read as a number (leading zeros and exact digits can be lost) |
| CSLB Number | identifier or code made of digits; would be read as a number (leading zeros and exact digits can be lost) |
| VNEM ID | identifier or code made of digits; would be read as a number (leading zeros and exact digits can be lost) |
| Match Somah Application | readr's default guess is logical because the first 1,000 rows are blank |
| Generator Model 3 | readr's default guess is logical because the first 1,000 rows are blank |
| Generator Manufacturer 3 | readr's default guess is logical because the first 1,000 rows are blank |
| Generator Quantity 3 | all values are numbers but readr's default guess is logical |
| Generator Model 4 | readr's default guess is logical because the first 1,000 rows are blank |
| Generator Manufacturer 4 | readr's default guess is logical because the first 1,000 rows are blank |
| Generator Quantity 4 | all values are numbers but readr's default guess is logical |
| Generator Model 5 | readr's default guess is logical because the first 1,000 rows are blank |
| Generator Manufacturer 5 | readr's default guess is logical because the first 1,000 rows are blank |
| Generator Quantity 5 | all values are numbers but readr's default guess is logical |
| Inverter Model 3 | readr's default guess is logical because the first 1,000 rows are blank |
| Inverter Manufacturer 3 | readr's default guess is logical because the first 1,000 rows are blank |
| Inverter Quantity 3 | all values are numbers but readr's default guess is logical |
| Inverter Model 4 | readr's default guess is logical because the first 1,000 rows are blank |
| Inverter Manufacturer 4 | readr's default guess is logical because the first 1,000 rows are blank |
| Inverter Quantity 4 | all values are numbers but readr's default guess is logical |
| Inverter Model 5 | readr's default guess is logical because the first 1,000 rows are blank |
| Inverter Manufacturer 5 | readr's default guess is logical because the first 1,000 rows are blank |
| Inverter Quantity 5 | all values are numbers but readr's default guess is logical |
| Inverter Model 6 | readr's default guess is logical because the first 1,000 rows are blank |
| Inverter Manufacturer 6 | readr's default guess is logical because the first 1,000 rows are blank |
| Inverter Quantity 6 | all values are numbers but readr's default guess is logical |

Example rows:

| File row | Application Id | Service Zip | Match Somah Application | Generator Quantity 3 |
|---|---|---|---|---|
| 2 | SDGE-INT-1 | 92086 | (blank) | (blank) |
| 138670 | SDGE-INT-278680 | 92078 | SD-SOMAH-00016 | (blank) |
| 7472 | SDGE-INT-107861 | 92037 | (blank) | 14 |

### 15. Blank Third Party Owned

**Count:** 57,435 rows in the whole file; 54,806 residential PV; 955 residential PV received Sep 2021–Aug 2026 (of 129,329)

In scope, blanks by received date: 0 on or before 2023-04-14 and 955 after.

Example rows:

| File row | Application Id | Customer Sector | Technology Type | Third Party Owned | Third Party Owned Type | Total System Cost | App Received Date |
|---|---|---|---|---|---|---|---|
| 303072 | SDGE-INT-478815 | Residential | Photovoltaic | (blank) | (blank) | (blank) | 2024-05-16 |
| 303075 | SDGE-INT-478818 | Residential | Photovoltaic | (blank) | (blank) | (blank) | 2024-05-21 |
| 303078 | SDGE-INT-478820 | Residential | Photovoltaic | (blank) | (blank) | (blank) | 2024-05-20 |

### 16. Columns the Data Key does not explain

**Count:** 0 columns have no Data Key entry under any spelling; 70 columns match a Data Key field only under a different spelling, a shortened name or without their number; 1 Data Key fields are not in the file

Different spelling, e.g.: Superceding Id → Superseding Id; Itc Cost Basis → ITC Cost Basis; Received Ca Rebate → Received CA Rebate; Match Somah Application → Match SOMAH App. Data Key fields not in the file: Generator Fuel Type. Column names are covered, but some values are not: the NEM Tariff value "NBT" and the Interconnection Program codes are not defined in the Data Key (35 distinct codes in this file).

| column | status | field |
|---|---|---|
| Superceding Id | different spelling | Superseding Id |
| Itc Cost Basis | different spelling | ITC Cost Basis |
| Received Ca Rebate | different spelling | Received CA Rebate |
| Match Somah Application | shortened name in Data Key | Match SOMAH App |
| Generator Model 1 | different spelling | Generator Model |
| Generator Manufacturer 1 | different spelling | Generator Manufacturer |
| Generator Quantity 1 | different spelling | Generator Quantity |
| Generator Model 2 | different spelling | Generator Model |
| Generator Manufacturer 2 | different spelling | Generator Manufacturer |
| Generator Quantity 2 | different spelling | Generator Quantity |
| Generator Model 3 | different spelling | Generator Model |
| Generator Manufacturer 3 | different spelling | Generator Manufacturer |
| Generator Quantity 3 | different spelling | Generator Quantity |
| Generator Model 4 | different spelling | Generator Model |
| Generator Manufacturer 4 | different spelling | Generator Manufacturer |
| Generator Quantity 4 | different spelling | Generator Quantity |
| Generator Model 5 | different spelling | Generator Model |
| Generator Manufacturer 5 | different spelling | Generator Manufacturer |
| Generator Quantity 5 | different spelling | Generator Quantity |
| Generator Model 6 | different spelling | Generator Model |
| Generator Manufacturer 6 | different spelling | Generator Manufacturer |
| Generator Quantity 6 | different spelling | Generator Quantity |
| Generator Model 7 | different spelling | Generator Model |
| Generator Manufacturer 7 | different spelling | Generator Manufacturer |
| Generator Quantity 7 | different spelling | Generator Quantity |
| Generator Model 8 | different spelling | Generator Model |
| Generator Manufacturer 8 | different spelling | Generator Manufacturer |
| Generator Quantity 8 | different spelling | Generator Quantity |
| Generator Model 9 | different spelling | Generator Model |
| Generator Manufacturer 9 | different spelling | Generator Manufacturer |
| Generator Quantity 9 | different spelling | Generator Quantity |
| Generator Model 10 | different spelling | Generator Model |
| Generator Manufacturer 10 | different spelling | Generator Manufacturer |
| Generator Quantity 10 | different spelling | Generator Quantity |
| Generator Model 11 | different spelling | Generator Model |
| Generator Manufacturer 11 | different spelling | Generator Manufacturer |
| Generator Quantity 11 | different spelling | Generator Quantity |
| Inverter Model 1 | different spelling | Inverter Model |
| Inverter Manufacturer 1 | different spelling | Inverter Manufacturer |
| Inverter Quantity 1 | different spelling | Inverter Quantity |
| Inverter Model 2 | different spelling | Inverter Model |
| Inverter Manufacturer 2 | different spelling | Inverter Manufacturer |
| Inverter Quantity 2 | different spelling | Inverter Quantity |
| Inverter Model 3 | different spelling | Inverter Model |
| Inverter Manufacturer 3 | different spelling | Inverter Manufacturer |
| Inverter Quantity 3 | different spelling | Inverter Quantity |
| Inverter Model 4 | different spelling | Inverter Model |
| Inverter Manufacturer 4 | different spelling | Inverter Manufacturer |
| Inverter Quantity 4 | different spelling | Inverter Quantity |
| Inverter Model 5 | different spelling | Inverter Model |
| Inverter Manufacturer 5 | different spelling | Inverter Manufacturer |
| Inverter Quantity 5 | different spelling | Inverter Quantity |
| Inverter Model 6 | different spelling | Inverter Model |
| Inverter Manufacturer 6 | different spelling | Inverter Manufacturer |
| Inverter Quantity 6 | different spelling | Inverter Quantity |
| Inverter Model 7 | different spelling | Inverter Model |
| Inverter Manufacturer 7 | different spelling | Inverter Manufacturer |
| Inverter Quantity 7 | different spelling | Inverter Quantity |
| Inverter Model 8 | different spelling | Inverter Model |
| Inverter Manufacturer 8 | different spelling | Inverter Manufacturer |
| Inverter Quantity 8 | different spelling | Inverter Quantity |
| Inverter Model 9 | different spelling | Inverter Model |
| Inverter Manufacturer 9 | different spelling | Inverter Manufacturer |
| Inverter Quantity 9 | different spelling | Inverter Quantity |
| Inverter Model 10 | different spelling | Inverter Model |
| Inverter Manufacturer 10 | different spelling | Inverter Manufacturer |
| Inverter Quantity 10 | different spelling | Inverter Quantity |
| Inverter Model 11 | different spelling | Inverter Model |
| Inverter Manufacturer 11 | different spelling | Inverter Manufacturer |
| Inverter Quantity 11 | different spelling | Inverter Quantity |

Example rows:

No example rows (count is 0 or the problem is not about rows).

### 17. Placeholder text used instead of a blank

**Count:** 5 columns

Values such as "None", "N/A" or "Unknown" are stored as text, so they are not counted as missing above.

| column | values |
|---|---|
| Installer Name | "None" (2,932) |
| Third Party Name | "n/a" (5); "N/A" (11); "NA" (2); "Unknown" (1) |
| Interconnection Program | "UNK" (86) |
| VNEM, NEM-V, NEM-Agg | "None" (410,644) |
| Incentive Program | "UNKNOWN" (1) |

Example rows:

| File row | Application Id | Installer Name | Third Party Name | Interconnection Program |
|---|---|---|---|---|
| 2 | SDGE-INT-1 | None | (blank) | NEM |
| 11078 | SDGE-INT-111776 | None | NA | NEM-ST |
| 2732 | SDGE-INT-102740 | SolarCity | (blank) | UNK |

### 18. Leading or trailing spaces

**Count:** 1 columns; 1 cells

Columns: Generator Manufacturer 1 (1).

Example rows:

| File row | Application Id | Generator Manufacturer 1 |
|---|---|---|
| 363505 | SDGE-INT-557710 | LONGi Green Energy  |

## Residential PV applications by received month (2025–2026)

Residential PV rows (all received dates in these months, no period filter). Shown so recent months can be compared with earlier ones; the data set is current as of Oct. 31, 2026.

| Received month | Residential PV applications |
|---|---|
| 2025-01 | 1,171 |
| 2025-02 | 1,026 |
| 2025-03 | 976 |
| 2025-04 | 1,089 |
| 2025-05 | 954 |
| 2025-06 | 942 |
| 2025-07 | 952 |
| 2025-08 | 1,175 |
| 2025-09 | 1,472 |
| 2025-10 | 1,732 |
| 2025-11 | 1,301 |
| 2025-12 | 1,322 |
| 2026-01 | 1,033 |
| 2026-02 | 851 |
| 2026-03 | 875 |
| 2026-04 | 912 |
| 2026-05 | 828 |
| 2026-06 | 927 |
| 2026-07 | 896 |
| 2026-08 | 660 |
| 2026-09 | 519 |
| 2026-10 | 276 |

