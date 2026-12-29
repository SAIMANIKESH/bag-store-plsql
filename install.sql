/*---------------------------------------------------------------------------------*
| Script Name : INSTALL.SQL
| Description : Builds the Bag Store schema, loads sample data, and creates all
|               database objects in dependency order.
| Usage       : Run from the project root using SQL*Plus or SQLcl.
*----------------------------------------------------------------------------------*/
SET DEFINE OFF;

-- STOP EXECUTION WHEN AN ERROR OCCURS
WHENEVER OSERROR EXIT FAILURE ROLLBACK;
WHENEVER SQLERROR EXIT FAILURE ROLLBACK;

PROMPT === STEP 1: CREATE TABLES ===
@@01_schema/01_create_tables.sql

PROMPT === STEP 2: INSERT REFERENCE DATA ===
@@02_seed_data/01_insert_reference_data.sql

PROMPT === STEP 3: INSERT BAG DATA ===
@@02_seed_data/02_insert_bag_data.sql

PROMPT === STEP 4: INSERT STOCK DATA ===
@@02_seed_data/03_insert_stock_data.sql

PROMPT === STEP 5: CREATE BAGS VIEW ===
@@03_objects/01_create_bags_view.sql

PROMPT === STEP 6: CREATE AUDIT TRIGGER ===
@@03_objects/02_create_bags_audit_trigger.sql

PROMPT === STEP 7: CREATE PACKAGE SPECIFICATION ===
@@03_objects/03_pkg_bag_details_spec.sql

PROMPT === STEP 8: CREATE PACKAGE BODY ===
@@03_objects/04_pkg_bag_details_body.sql

SHOW ERRORS PACKAGE BODY PKG_BAG_DETAILS;

DECLARE
  v_error_count NUMBER;
BEGIN
  SELECT COUNT(*)
  INTO v_error_count
  FROM USER_ERRORS
  WHERE NAME = 'PKG_BAG_DETAILS'
    AND TYPE LIKE 'PACKAGE%';
    -- AND TYPE IN ('PACKAGE', 'PACKAGE BODY');

  IF v_error_count > 0 THEN
    RAISE_APPLICATION_ERROR(
      -20001,
      'Installation failed: Package body compilation errors detected.'
    );
  END IF;
END;
/

PROMPT === INSTALLATION COMPLETED ===
