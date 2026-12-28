/*---------------------------------------------------------------------------------*
| Script Name : 01_DEMO_APPLICATION.SQL
| Description : Demonstrates brand summaries, filtered searches, and tax invoices.
| Note        : The final ROLLBACK prevents demo invoice calls from persisting
|               inventory changes or audit records.
*----------------------------------------------------------------------------------*/
SET SERVEROUTPUT ON;

-- DEMO: Show available brands/types/colors, then let user filter
BEGIN
  dbms_output.put_line('===== WELCOME TO BAG STORE DEMO APPLICATION =====');
  dbms_output.put_line(chr(10));

  dbms_output.put_line('=== STEP 1: Available Bags by Brand ===');
  dbms_output.put_line(chr(10));
  pkg_bag_details.show_brand_details;
  
  dbms_output.put_line(chr(10));
  dbms_output.put_line('=== STEP 2: Dynamic Search (User Filters) ===');
  dbms_output.put_line(chr(10));
  
  -- Example 1: Wildcraft laptop green capacity > 25 sorted by price ASC
  dbms_output.put_line('📍 Search: Wildcraft + Laptop + Green color + Capacity > 25L (sorted by price ASC)');
  pkg_bag_details.dynamic_bags_search(
    p_brand_name   => 'wildcraft',
    p_type_name    => 'laptop',
    p_color_name   => 'green',
    p_min_capacity => 25,
    p_sort_column  => 'base_price',
    p_sort_order   => 'ASC'
  );
  
  dbms_output.put_line(chr(10));
  -- Example 2: Any travel bags under price 3500, sorted by capacity DESC
  dbms_output.put_line('📍 Search: Travel bags + Price <= 3500 (sorted by capacity DESC)');
  pkg_bag_details.dynamic_bags_search(
    p_type_name    => 'travel',
    p_max_price    => 3500,
    p_sort_column  => 'capacity_litres',
    p_sort_order   => 'DESC'
  );

  dbms_output.put_line(chr(10));
  -- Example 3: School bags (any brand/color) sorted by brand name
  dbms_output.put_line('📍 Search: School bags only (sorted by brand name ASC)');
  pkg_bag_details.dynamic_bags_search(
    p_type_name    => 'school',
    p_sort_column  => 'brand_name',
    p_sort_order   => 'ASC'
  );

  dbms_output.put_line(chr(10));
  -- Example 4: Bags with capacity >= 40L and color is grey
  dbms_output.put_line('📍 Search: Bags with capacity >= 40L and color is grey');
  pkg_bag_details.dynamic_bags_search(
    p_color_name => 'grey',
    p_min_capacity => 40
  );

  dbms_output.put_line(chr(10));
  dbms_output.put_line('=== STEP 3: Show Tax Invoices for Purchases ===');
  dbms_output.put_line(chr(10));
  pkg_bag_details.show_tax_invoice(
    p_bag_id  => 14,
    p_quantity => 2
  );

  dbms_output.put_line(chr(10));
  pkg_bag_details.show_tax_invoice(
    p_bag_id  => 15,
    p_quantity => 11
  );

  dbms_output.put_line(chr(10));
  pkg_bag_details.show_tax_invoice(
    p_bag_id  => 100,
    p_quantity => 1
  );

  dbms_output.put_line(chr(10));
  dbms_output.put_line('===== END OF BAG STORE DEMO APPLICATION =====');
END;
/

SELECT * FROM bags_view WHERE bag_id IN (14, 15);
SELECT * FROM bags_audit_log;
ROLLBACK;
