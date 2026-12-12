# Dataset Card — Logistics Vehicle Maintenance History Dataset

## Dataset identity
- **Project:** Vehicle Maintenance Tracking System
- **Dataset title:** Logistics Vehicle Maintenance History Dataset
- **Publisher/uploader:** Dataset Engineer (as cited in the project's Phase 0 research log)
- **Source:** [Kaggle dataset page](https://www.kaggle.com/datasets/datasetengineer/logistics-vehicle-maintenance-history-dataset)
- **Format:** CSV (comma-separated values), UTF-8-compatible text
- **File:** `logistics_dataset_with_maintenance_required.csv`
- **Size:** 25,068,210 bytes (23.91 MiB)
- **Records:** 92,000 data rows (plus one header row)
- **Columns:** 27
- **Date collected/downloaded:** 13 November 2026, 8:40:51 AM (recorded from the Windows file Properties timestamp checked by the project owner). This is a file timestamp used as supporting evidence; it is not an independent server-side download receipt.
- **Licence:** CC0 1.0 Universal. The project owner confirmed this by opening the licence link from the Kaggle dataset page. [CC0 1.0 Universal deed](https://creativecommons.org/publicdomain/zero/1.0/).
- **Personal data:** The 27 supplied fields contain vehicle, operational, maintenance and condition values; no direct personal identifiers such as person names, phone numbers or personal ID numbers were found in the column list. This is a field-level inspection, not proof of the dataset's original collection/anonymisation process.

## What one record represents
One row represents one vehicle identified by `Vehicle_ID`, with its vehicle description, operating context, condition indicators and one maintenance-related snapshot/assessment. The supplied file contains one row per distinct `Vehicle_ID`; it does not provide multiple dated maintenance events for each vehicle.

## Measurement units and field interpretation
The CSV does not provide a separate data dictionary or unit metadata. The only unit explicitly stated in a field name is `Usage_Hours` (hours). Do not assume units for the other numeric measures. In particular, load capacity and actual load units, maintenance-cost currency, engine-temperature scale, tire-pressure unit, fuel-consumption unit, battery-status scale, vibration unit, delivery-time unit/meaning, maintenance-downtime unit and efficiency-impact scale are **not specified** in the supplied file. These must remain documented as unspecified until confirmed from authoritative dataset documentation.

## Data quality inspection (raw file was not changed)
The inspection was performed on the original CSV. No missing-value filling, row deletion, spelling correction, value replacement or type conversion was applied to the raw file.

| Check | Result |
|---|---:|
| Data rows | 92,000 |
| Columns | 27 |
| Missing cells | 0 |
| Exact duplicate rows | 0 |
| Duplicate `Vehicle_ID` values | 0 |
| `Last_Maintenance_Date` values that fail date parsing | 0 |
| `Last_Maintenance_Date` range | 2023-01-01 to 2024-06-30 |
| Constant columns | Engine_Temperature (value 120.0 in all rows) |
| `Actual_Load` greater than `Load_Capacity` | 36,568 (39.75%) |
| `Maintenance_Required = 0` | 21,345 |
| `Maintenance_Required = 1` | 70,655 |

### Categorical values and counts

**Make_and_Model:** Ford F-150: 45,917; Chevy Silverado: 27,711; Tesla Semi: 9,284; Volvo FH: 9,088

**Vehicle_Type:** Van: 50,850; Truck: 41,150

**Maintenance_Type:** Oil Change: 41,488; Tire Rotation: 32,053; Engine Overhaul: 18,459

**Brake_Condition:** Good: 45,938; Poor: 27,613; Fair: 18,449

**Route_Info:** Highway: 46,052; Rural: 23,037; Urban: 22,911

**Weather_Conditions:** Clear: 73,482; Rainy: 13,926; Snowy: 2,775; Windy: 1,817

**Road_Conditions:** Highway: 36,861; Rural: 32,294; Urban: 22,845

### Quality observations to carry into Phase IV
1. `Engine_Temperature` is constant at 120.0 in all 92,000 records. It has no variation and should be checked against the source's intended meaning during cleaning/validation.
2. `Actual_Load` exceeds `Load_Capacity` in 36,568 records (39.75%). This may represent overloading, a unit/definition mismatch, or a data-generation issue; do not change these values in Phase II.
3. `Last_Maintenance_Date` is stored as text in the CSV even though every value parsed successfully as a date. Phase IV should convert it to a date representation after validation.
4. The dataset has no missing cells, exact duplicate rows, or repeated `Vehicle_ID` values in this file.
5. Several fields are categorical labels and will be represented through reference tables in the logical design. Their observed values and counts are listed above.

## Field list
- `Vehicle_ID`
- `Make_and_Model`
- `Year_of_Manufacture`
- `Vehicle_Type`
- `Usage_Hours`
- `Route_Info`
- `Load_Capacity`
- `Actual_Load`
- `Last_Maintenance_Date`
- `Maintenance_Type`
- `Maintenance_Cost`
- `Engine_Temperature`
- `Tire_Pressure`
- `Fuel_Consumption`
- `Battery_Status`
- `Vibration_Levels`
- `Oil_Quality`
- `Brake_Condition`
- `Failure_History`
- `Anomalies_Detected`
- `Predictive_Score`
- `Maintenance_Required`
- `Weather_Conditions`
- `Road_Conditions`
- `Delivery_Times`
- `Downtime_Maintenance`
- `Impact_on_Efficiency`

## Source and provenance note
The project research log identifies Dataset Engineer as the Kaggle uploader and describes this dataset as 92,000 records and 27 columns. The dataset appears to contain generated/simulated records according to the project's Phase 0 research note; its real-world provenance has not been independently established. The raw CSV is preserved exactly as downloaded for Phase II.

## Phase IV cleaning checklist (do not perform in Phase II)
- [ ] Confirm and convert `Last_Maintenance_Date` from text to a date value.
- [ ] Investigate constant `Engine_Temperature = 120.0`.
- [ ] Investigate the 36,568 load-over-capacity records and confirm units/business meaning.
- [ ] Validate numeric precision and acceptable ranges with documented business rules.
- [ ] Create controlled reference values for the categorical fields without altering this raw file.
