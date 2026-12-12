  Phase 5 – PL/SQL Development

  Student:    NISE Mensah  
  Student ID:   20252IMA147  
  Group:   C  
  Project:   Vehicle Maintenance Tracking System

   1. Business Logic

    Procedures

- `pr_update_maintenance_status` – Updates whether a vehicle requires maintenance using IN parameters.
- `pr_update_maintenance_cost` – Updates maintenance costs and returns the previous cost using an OUT parameter.
- `pr_adjust_maintenance_cost` – Adjusts maintenance costs and returns the updated amount using an IN OUT parameter.

    Functions

- `fn_get_maintenance_cost` – Retrieves the maintenance cost of a vehicle.
- `fn_is_overloaded` – Checks whether the actual load exceeds the vehicle's load capacity.
- `fn_days_since_maintenance` – Calculates the number of days since the last maintenance date.

    Package

`pkg_vehicle_maintenance` groups related maintenance operations and includes a private validation subprogram. An explicit cursor, BULK COLLECT and FORALL will support bulk maintenance status updates.

These operations belong in the database to ensure consistent business rules and data integrity across applications.

   2. Data Type Compatibility

The %TYPE and %ROWTYPE attributes will be used where appropriate to keep PL/SQL declarations compatible with database column definitions.

   3. Avoiding Hard-Coded Values

Adjustable values, including maintenance thresholds and cost adjustments, will be supplied through parameters. Existing database tables will provide reference information.

   4. Exception Handling

Each subprogram will handle relevant exceptions, including NO_DATA_FOUND, invalid input and constraint violations. User-defined exceptions and RAISE_APPLICATION_ERROR will provide understandable error messages.

Unexpected errors will be propagated rather than silently ignored.

   5. Transaction Management

The calling program will control COMMIT and ROLLBACK. SAVEPOINT will allow failed operations to be reversed without affecting unrelated changes.

Transaction tests will demonstrate that unsuccessful operations leave the original data unchanged.

   6. Window Functions

- DENSE_RANK – Ranks vehicles according to maintenance costs to identify expensive vehicles.
- LAG – Compares maintenance costs between consecutive records ordered by maintenance date.
- SUM OVER – Calculates cumulative maintenance expenditure for financial monitoring.

   7. Compilation Verification

USER_OBJECTS and USER_ERRORS will be queried to verify that all PL/SQL objects compile successfully. Normal, boundary and invalid inputs will be tested and documented.

   8. Naming Conventions

- Procedures: pr_
- Functions: fn_
- Packages: pkg_
- Cursors: cur_
- Exceptions: e_
- Parameters: p_
- Local variables: v_
- Constants: c_

Consistent naming improves readability, maintenance and debugging.