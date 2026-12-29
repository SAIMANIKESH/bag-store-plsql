# Bag Store Management System (PL/SQL)

A sample Oracle PL/SQL application for managing bag catalogue data, calculating prices, searching inventory, generating purchase invoices, updating stock, and auditing changes to bag records.

## Project structure

```text
bag-store-plsql/
├── 01_schema/
│   ├── 00_optional_cleanup.sql
│   ├── 01_create_tables.sql
|   └── Bag Store Schema.pdf
|
├── 02_seed_data/
│   ├── 01_insert_reference_data.sql
│   ├── 02_insert_bag_data.sql
│   └── 03_insert_stock_data.sql
|
├── 03_objects/
│   ├── 01_create_bags_view.sql
│   ├── 02_create_bags_audit_trigger.sql
│   ├── 03_pkg_bag_details_spec.sql
│   └── 04_pkg_bag_details_body.sql
|
├── 04_demo/
|   ├── 01_demo_application.sql
│   └── demo_app_output.txt
|
├── 05_validation/
│   └── 01_validation_queries.sql
|
└── install.sql
```

## Requirements
- [Oracle Database 19c or later](https://www.oracle.com/in/database/free/)
- [Oracle SQL Developer for VSCode Extension](https://marketplace.visualstudio.com/items?itemName=Oracle.sql-developer)

## Installation

The scripts target Oracle Database and use SQL*Plus/SQLcl script commands such as `@@` and `PROMPT`.

1. Connect to the intended Oracle schema.
2. Open a terminal in the project root directory.
3. Run:

   ```sql
   @install.sql
   ```

4. Review compilation status and run `05_validation/01_validation_queries.sql`.
5. Run `04_demo/01_demo_application.sql` to see the sample application output.

In VS Code, use the Oracle SQL extension's script-running workflow with an active database connection. If the extension does not process nested `@@` commands in `install.sql`, execute the numbered scripts individually in the order shown above.

## Execution order

| Order | Script | Purpose |
|---:|---|---|
| 1 | `01_schema/01_create_tables.sql` | Creates all required tables. |
| 2 | `02_seed_data/01_insert_reference_data.sql` | Loads brands, types, colors, and sizes. |
| 3 | `02_seed_data/02_insert_bag_data.sql` | Loads sample bag records. |
| 4 | `02_seed_data/03_insert_stock_data.sql` | Loads stock records and commits the seed data. |
| 5 | `03_objects/01_create_bags_view.sql` | Creates the consolidated bag view. |
| 6 | `03_objects/02_create_bags_audit_trigger.sql` | Creates the bag audit trigger. |
| 7 | `03_objects/03_pkg_bag_details_spec.sql` | Creates the package specification. |
| 8 | `03_objects/04_pkg_bag_details_body.sql` | Creates the package implementation. |
| 9 | `04_demo/01_demo_application.sql` | Runs the demo use cases. |
| 10 | `05_validation/01_validation_queries.sql` | Runs read-only validation queries. |

## Package routines

| Routine | Description |
|---|---|
| `calculate_bag_price` | Calculates the final price using base price, GST, and discount. |
| `show_brand_details` | Displays brand-wise bag types, colors, and capacities. |
| `show_bag_details` | Displays bag details using brand and optional filters. |
| `show_tax_invoice` | Generates an invoice and deducts the purchased quantity from stock. |
| `dynamic_bags_search` | Applies optional filters and validated sorting to a dynamic search. |

Each routine is documented in the package body using the boxed `Procedure Name`, `Description`, and `TL;DR` comment style.

## Resetting the schema

`01_schema/00_optional_cleanup.sql` contains commented `DROP TABLE` statements. Review the statements and dependencies before uncommenting and running them. This operation is destructive and removes the existing tables and their data.

## Notes

- The demo invokes `show_tax_invoice`, which updates stock and may change a bag's active flag. Its trailing `ROLLBACK` keeps those demo changes from being persisted.
- The seed scripts use fixed IDs and are intended for a fresh schema. Do not rerun them on top of existing records without first resetting the schema.
- The scripts have been organized and documented; they have not been executed against your Oracle database in this session.

## Review items before production use

The current organization pass preserves the existing application logic. Before treating the project as production-ready, review these points in the package body:

- `show_tax_invoice`: `calculate_bag_price` already returns a value with GST and discount applied, but `total_amount` applies GST and discount to that value again. Confirm the intended invoice calculation to avoid double-counting.
- `show_bag_details`: `ORDER BY p_sort_column` does not dynamically choose a column based on the parameter; use a safe `CASE`-based ordering or validated dynamic SQL if selectable sorting is required.
- `show_brand_details`: `LISTAGG(... WITHIN GROUP (ORDER BY 'type_name'))` orders by a string literal, not the `type_name` column.
- `dynamic_bags_search`: string filter values are concatenated into dynamic SQL. Use bind variables for filter values to protect against malformed input and SQL injection.
- `trg_bags_audit`: comparisons using `<>` do not detect transitions to or from `NULL` for nullable columns such as `discount_percent` and `active_flag`.

These items are intentionally documented rather than changed in this file-segregation pass.
