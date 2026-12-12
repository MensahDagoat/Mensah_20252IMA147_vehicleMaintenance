# Phase 5 – PL/SQL Test Results

- Student: NISE Mensah
- Student ID: 20252IMA147
- Group: C
- Project: Vehicle Maintenance Tracking System
- PDB: `C_20252IMA147_NISE_VEHMAINT_DB`

## 1. Compilation verification

All eight PL/SQL objects (three procedures, three functions, one package specification and one package body) returned VALID. USER_ERRORS returned no rows.

## 2. Procedure tests

| Test | Expected | Actual | Result |
|---|---|---|---|
| Update status | 1 | 1 | PASS |
| Update cost | 500 | 500 | PASS |
| Adjust cost by 50 | 550 | 550 | PASS |
| Status boundary | 0 | 0 | PASS |
| Zero cost and adjustment | 0 | 0 | PASS |
| Invalid status (2) | ORA-20001 | ORA-20001 | PASS |
| Negative cost | ORA-20003 | ORA-20003 | PASS |
| Negative resulting cost | ORA-20004 | ORA-20004 | PASS |

The OUT parameter returned the previous cost of 110.16544171520889. The IN OUT parameter returned 550. Temporary changes were rolled back.

## 3. Function tests

| Test | Expected | Actual | Result |
|---|---|---|---|
| Maintenance cost lookup | 110.16544171520889 | 110.16544171520889 | PASS |
| Overload check | 1 | 1 | PASS |
| Days since maintenance | 30 | 30 | PASS |
| Zero maintenance cost | 0 | 0 | PASS |
| Load equals capacity | 0 | 0 | PASS |
| Same maintenance date | 0 | 0 | PASS |
| Invalid cost lookup | ORA-20002 | ORA-20002 | PASS |
| Invalid overload lookup | ORA-20005 | ORA-20005 | PASS |
| Invalid reference date | ORA-20006 | ORA-20006 | PASS |

Temporary boundary-test changes were rolled back.

## 4. Package tests

| Test | Expected | Actual | Result |
|---|---|---|---|
| Individual status update | 1 | 1 | PASS |
| Status boundary | 0 | 0 | PASS |
| Invalid status | ORA-20001 | ORA-20001 | PASS |
| Bulk update (threshold 0.5) | 137 | 137 | PASS |
| Threshold boundary (1) | 0 | 0 | PASS |
| Invalid threshold (1.5) | ORA-20007 | ORA-20007 | PASS |

The explicit cursor, BULK COLLECT and FORALL processed 137 records. The private threshold validation rejected invalid input. An initial test at threshold 0.9 matched zero records; threshold 0.5 was used to demonstrate actual bulk updates. Changes were rolled back.

## 5. Window function results

| Query | Expected behavior | Observed result |
|---|---|---|
| DENSE_RANK | Rank costs from highest to lowest | Vehicle 66443 ranked first, cost 5999.91 |
| LAG | Compare consecutive records | First previous cost was NULL; second difference was -56.58 |
| SUM OVER | Calculate running total | Tenth record cumulative cost was 3115.24 |

Each query returned ten displayed rows. LAG compares records across vehicles, not repeated maintenance events for one vehicle. The running total represents recorded maintenance costs ordered by date and vehicle ID.

## 6. Transaction verification

- Original cost: 110.16544171520889
- Temporary cost: 500
- Invalid cost: rejected with ORA-20003
- Final cost after ROLLBACK TO SAVEPOINT: 110.16544171520889
- Rollback verification: PASS
- COMMIT executed after rollback verification, without retaining the temporary cost change.

## 7. Screenshot evidence

Screenshots are stored in the project screenshots folder:

- `phase5_compilation_check.png`
- `phase5_procedures_normal.png`
- `phase5_procedures_boundary_invalid.png`
- `phase5_functions_normal.png`
- `phase5_functions_boundary_invalid.png`
- `phase5_package_test.png`
- `phase5_transaction_test.png`

## Conclusion

All executed Phase 5 tests produced the expected results. All eight PL/SQL objects compiled successfully, invalid inputs were rejected, bulk processing updated 137 records during testing, and the failed transaction left the original maintenance cost unchanged.
