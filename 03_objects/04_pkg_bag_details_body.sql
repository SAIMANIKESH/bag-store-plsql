CREATE OR REPLACE PACKAGE BODY pkg_bag_details AS 
  /*---------------------------------------------------------------------------------*
  | Package Name : PKG_BAG_DETAILS (BODY)
  | Description  : Implements bag price calculation, catalogue display, bag search,
  |                invoice generation, stock updates, and dynamic filtering.
  *----------------------------------------------------------------------------------*/

  /*---------------------------------------------------------------------------------*
  | Function Name : calculate_bag_price
  | Description   : Calculates the final bag price by adding GST to the base price
  |                 and subtracting the discount amount. Returns the value rounded
  |                 to two decimal places.
  | TL;DR         : Final price calculation
  *----------------------------------------------------------------------------------*/
  FUNCTION calculate_bag_price (
    p_base_price       IN NUMBER,
    p_gst_rate         IN NUMBER,
    p_discount_percent IN NUMBER
  ) RETURN NUMBER IS
    v_total_price NUMBER(10,2);
  BEGIN
    v_total_price := p_base_price + (p_base_price * NVL(p_gst_rate, 0) / 100)
      - (p_base_price * NVL(p_discount_percent, 0) / 100);
    RETURN round(v_total_price, 2);
  END calculate_bag_price;

  /*---------------------------------------------------------------------------------*
  | Procedure Name : show_brand_details
  | Description    : Displays a brand-wise summary of available bag types, colors,
  |                  and capacities by aggregating the records from BAGS_VIEW.
  | TL;DR          : Brand-wise catalogue summary
  *----------------------------------------------------------------------------------*/
  PROCEDURE show_brand_details AS
    CURSOR details_cur IS
      SELECT brand_name,
        LISTAGG(DISTINCT type_name, ', ') WITHIN GROUP (ORDER BY 'type_name') types,
        LISTAGG(DISTINCT color_name, ', ') WITHIN GROUP (ORDER BY color_name) colors,
        LISTAGG(DISTINCT capacity_litres, ', ') WITHIN GROUP (ORDER BY capacity_litres) caps
      FROM bags_view
      GROUP BY brand_name
      ORDER BY brand_name;
  BEGIN
    dbms_output.put_line(
      RPAD('Brand',20) || ' | ' || RPAD('Types',30) || ' | ' || 
      RPAD('Colors',30) || ' | ' || 'Capacity (L)'
    );
    dbms_output.put_line(RPAD('-',106,'-'));

    FOR rec IN details_cur LOOP
      dbms_output.put_line(
        RPAD(rec.brand_name,20) || ' | ' || RPAD(NVL(rec.types,'-'),30) || ' | ' || 
        RPAD(NVL(rec.colors,'-'),30) || ' | ' || NVL(rec.caps,'-')
      );
    END LOOP;
  END show_brand_details;

  /*---------------------------------------------------------------------------------*
  | Procedure Name : show_bag_details
  | Description    : Displays bag details for the supplied brand and optional bag,
  |                  type, and color filters. It also calculates the final price
  |                  for each matching bag and displays the available stock.
  | TL;DR          : Brand-based bag details
  *----------------------------------------------------------------------------------*/
  PROCEDURE show_bag_details (
    p_brand_name VARCHAR2,
    p_bag_name VARCHAR2 DEFAULT NULL,
    p_type_name VARCHAR2 DEFAULT NULL,
    p_color_name VARCHAR2 DEFAULT NULL,
    -- p_min_capacity number default null,
    -- p_max_capacity number default null,
    -- p_min_price number default null,
    -- p_max_price number default null,
    p_sort_column VARCHAR2 DEFAULT 'base_price'
    -- p_sort_order varchar2 default 'ASC'
  ) IS
    CURSOR bag_details_cur IS
      SELECT bv.*,
        pkg_bag_details.calculate_bag_price(base_price, gst_rate, discount_percent) 
          AS total_price
      FROM bags_view bv
      WHERE lower(brand_name) LIKE '%' || lower(p_brand_name) || '%'
        AND lower(bag_name) LIKE '%' || lower(p_bag_name) || '%'
        AND lower(type_name) LIKE '%' || lower(p_type_name) || '%'
        AND lower(color_name) LIKE '%' || lower(p_color_name) || '%'
        /* and 
          (case
            when p_min_capacity is not null and p_max_capacity is not null then
              capacity_litres between least(p_min_capacity, p_max_capacity)
                and greatest(p_max_capacity, p_min_capacity)
            when p_min_capacity is not null then
              capacity_litres >= p_min_capacity
            when p_max_capacity is not null then
              capacity_litres <= p_max_capacity
            else 1=1
          end)
        and ( (p_min_price is null) or (base_price >= p_min_price) )
        and ( (p_max_price is null) or (base_price <= p_max_price) ) */
      ORDER BY p_sort_column; --p_sort_order;
  BEGIN
    dbms_output.put_line(
      RPAD('Bag ID',6) || ' | ' || RPAD('Bag Name',35) || ' | ' ||
      RPAD('Type',7) || ' | ' || RPAD('Usage',10) || ' | ' || RPAD('Color',10) || ' | ' ||
      RPAD('Size (LxBxH cm)',15) || ' | ' || RPAD('Base Price',10) || ' | ' ||
      RPAD('GST Rate',8) || ' | ' || RPAD('Discount %',10) || ' | ' ||
      RPAD('Total Price',12) || ' | ' || RPAD('Stock Qty',9)
    );
    dbms_output.put_line(RPAD('-',164,'-'));

    FOR rec IN bag_details_cur LOOP
      dbms_output.put_line(
        RPAD(rec.bag_id,6) || ' | ' || RPAD(rec.bag_name,35) || ' | ' ||
        RPAD(rec.type_name,7) || ' | ' || RPAD(rec.usage_category,10) || ' | ' ||
        RPAD(rec.color_name,10) || ' | ' || RPAD(rec.size_lxbxh_cm,15) || ' | ' || 
        RPAD(rec.base_price,10) || ' | ' || RPAD(rec.gst_rate,8) || ' | ' || 
        RPAD(NVL(rec.discount_percent,0),10) || ' | ' || RPAD(rec.total_price,12) || ' | ' || 
        RPAD(NVL(rec.stock_qty,0),9)
      );
    END LOOP;
  END show_bag_details;

  /*---------------------------------------------------------------------------------*
  | Procedure Name : show_tax_invoice
  | Description    : Validates the bag ID and requested quantity, calculates and
  |                  displays invoice details, reduces the available stock, and
  |                  marks the bag unavailable when its stock reaches zero.
  | TL;DR          : Invoice generation and stock deduction
  *----------------------------------------------------------------------------------*/
  PROCEDURE show_tax_invoice (p_bag_id NUMBER, p_quantity NUMBER) IS
    v_bag_record bags_view%ROWTYPE;
    v_unit_price NUMBER(10,2);

    total_amount NUMBER(10,2);
    bag_id_exception EXCEPTION;
  BEGIN
    IF p_bag_id IS NULL THEN
      raise bag_id_exception;
    END IF;

    SELECT * INTO v_bag_record FROM bags_view WHERE bag_id = p_bag_id;

    IF p_quantity <= 0 THEN
      dbms_output.put_line('Bag ID: ' || p_bag_id || ' Quantity: ' || p_quantity);
      dbms_output.put_line('Error: Quantity must be greater than 0. Available quantity: ' 
        || NVL(v_bag_record.stock_qty, 0));
      RETURN;
    ELSIF p_quantity > v_bag_record.stock_qty THEN
      dbms_output.put_line('Error: Insufficient stock for Bag ID: ' || p_bag_id 
        || '. Available quantity: ' || NVL(v_bag_record.stock_qty, 0) 
        || ', Requested quantity: ' || p_quantity);
      RETURN;
    END IF;

    v_unit_price := calculate_bag_price(
      v_bag_record.base_price,
      v_bag_record.gst_rate,
      v_bag_record.discount_percent
    );
    dbms_output.put_line('Bag ID: ' || p_bag_id || ' Quantity: ' || p_quantity);
    dbms_output.put_line('=== TAX INVOICE ===');
    dbms_output.put_line('Bag Name       : ' || v_bag_record.bag_name);
    dbms_output.put_line('Brand          : ' || v_bag_record.brand_name);
    dbms_output.put_line('Colour         : ' || v_bag_record.color_name);
    dbms_output.put_line('Capacity       : ' || v_bag_record.capacity_litres || ' Litres');
    dbms_output.put_line('Size Label     : ' || v_bag_record.size_label || ' bag');
    dbms_output.put_line('Base Price ₹   : ' || v_bag_record.base_price || '₹');
    dbms_output.put_line('GST ₹ (%)      : ' || v_unit_price * NVL(v_bag_record.gst_rate, 0) / 100 
      || '₹ (' || NVL(v_bag_record.gst_rate, 0) || '%)');
    dbms_output.put_line(
      'Discount ₹ (%) : ' || v_unit_price * NVL(v_bag_record.discount_percent, 0) / 100
      || '₹ (' || NVL(v_bag_record.discount_percent, 0) || '%)');
    
    dbms_output.put_line('Unit Price ₹   : ' || v_unit_price || '₹');  
    dbms_output.put_line('Quantity       : ' || p_quantity);
    dbms_output.put_line('Total Price    : ' || v_unit_price * p_quantity || '₹');

    UPDATE bag_stock 
    SET quantity = quantity - p_quantity,
      last_updated = sysdate
    WHERE bag_id = p_bag_id;
    
    IF v_bag_record.stock_qty - p_quantity = 0 THEN
      UPDATE bags SET active_flag = 'N' WHERE bag_id = p_bag_id;
    END IF;
  EXCEPTION 
    WHEN bag_id_exception THEN
      dbms_output.put_line('Error: Bag ID cannot be null.');
    WHEN no_data_found THEN
      dbms_output.put_line('Error: Invalid Bag ID: ' || p_bag_id);
    WHEN OTHERS THEN
      dbms_output.put_line('❌ Error in Tax Invoice: ' || SQLERRM);
  END show_tax_invoice;

  /*---------------------------------------------------------------------------------*
  | Procedure Name : dynamic_bags_search
  | Description    : Builds a dynamic query using the supplied optional brand, type,
  |                  color, capacity, and final-price filters. Validates the requested
  |                  sort column and direction, bulk-collects matching rows, and
  |                  displays the results.
  | TL;DR          : Dynamic bag search with filters and sorting
  *----------------------------------------------------------------------------------*/
  PROCEDURE dynamic_bags_search (
    p_brand_name    IN VARCHAR2 DEFAULT NULL,
    p_type_name     IN VARCHAR2 DEFAULT NULL,
    p_color_name    IN VARCHAR2 DEFAULT NULL,
    p_min_capacity  IN NUMBER   DEFAULT NULL,
    p_max_capacity  IN NUMBER   DEFAULT NULL,
    p_min_price     IN NUMBER   DEFAULT NULL,
    p_max_price     IN NUMBER   DEFAULT NULL,
    p_sort_column   IN VARCHAR2 DEFAULT 'base_price',
    p_sort_order    IN VARCHAR2 DEFAULT 'ASC'
  ) IS
    v_sql           VARCHAR2(4000);
    v_where_clause  VARCHAR2(2000) := '';
    v_sort_order    VARCHAR2(10)   := upper(NVL(p_sort_order, 'ASC'));
    v_sort_col      VARCHAR2(100)  := lower(NVL(p_sort_column, 'base_price'));
    TYPE bag_rec_type IS RECORD (
      bag_id              NUMBER,
      bag_name            VARCHAR2(100),
      brand_name          VARCHAR2(50),
      type_name           VARCHAR2(30),
      usage_category      VARCHAR2(30),
      color_name          VARCHAR2(30),
      size_lxbxh_cm       VARCHAR2(50),
      capacity_litres     NUMBER,
      base_price          NUMBER,
      gst_rate            NUMBER,
      discount_percent    NUMBER,
      stock_qty           NUMBER,
      total_price         NUMBER
    );
    TYPE bag_table_type IS TABLE OF bag_rec_type;
    v_bags bag_table_type;

    /* using record in nested array because here query gives 0 to N rows to store those
       each row in a single record is not possible so by using nested array we can 
       store all N rows in each individual record.
    */

  BEGIN
    -- Build WHERE clause dynamically (only add conditions for non-NULL params)
    IF p_brand_name IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND lower(brand_name) LIKE ''%' || lower(p_brand_name) || '%'''; 
      -- (' and lower(brand_name) like ('('%') || lower(p_brand_name) || ('%')')')
    END IF;
    IF p_type_name IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND lower(type_name) LIKE ''%' || lower(p_type_name) || '%''';
    END IF;
    IF p_color_name IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND lower(color_name) LIKE ''%' || lower(p_color_name) || '%''';
    END IF;
    
    IF p_min_capacity IS NOT NULL AND p_max_capacity IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND capacity_litres BETWEEN ' || least(p_min_capacity, p_max_capacity)
        || ' AND ' || greatest(p_max_capacity, p_min_capacity);
    ELSIF p_min_capacity IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND capacity_litres >= ' || p_min_capacity;
    ELSIF p_max_capacity IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND capacity_litres <= ' || p_max_capacity;
    END IF;

    IF p_min_price IS NOT NULL AND p_max_price IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND base_price BETWEEN ' || least(p_min_price, p_max_price) 
        || ' AND ' || greatest(p_max_price, p_min_price);
    ELSIF p_min_price IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND base_price >= ' || p_min_price;
    ELSIF p_max_price IS NOT NULL THEN
      v_where_clause := v_where_clause || ' AND base_price <= ' || p_max_price;
    END IF;

    -- Validate sort column (whitelist safe columns)
    IF v_sort_col NOT IN ('bag_id','bag_name','brand_name','base_price','capacity_litres','gst_rate') THEN
      v_sort_col := 'base_price'; -- default if invalid
    END IF;
    IF v_sort_order NOT IN ('ASC','DESC') THEN
      v_sort_order := 'ASC'; -- default if invalid
    END IF;

    -- Build dynamic SQL
    v_sql := 'SELECT bag_id, bag_name, brand_name, type_name, usage_category, color_name, '
      || 'size_lxbxh_cm, capacity_litres, base_price, gst_rate, discount_percent, stock_qty, '
      || 'pkg_bag_details.calculate_bag_price(base_price, gst_rate, discount_percent) total_price '
      || 'FROM bags_view '
      || 'WHERE 1=1 ' || v_where_clause || ' '
      || 'ORDER BY ' || v_sort_col || ' ' || v_sort_order;

    -- Execute and fetch into collection
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_bags;

    -- Display results header
    dbms_output.put_line('');
    dbms_output.put_line('🔍 Dynamic Search Results (Sorted by ' || v_sort_col || ' ' || v_sort_order || ')');
    dbms_output.put_line(RPAD('Bag ID',6) || ' | ' || RPAD('Bag Name',25) || ' | ' || RPAD('Brand',15) || ' | ' ||
      RPAD('Type',10) || ' | ' || RPAD('Color',10) || ' | ' || RPAD('Capacity (L)',12) || ' | ' || 
      RPAD('Price',11) || ' | ' || RPAD('Stock Qty',12)
    );
    dbms_output.put_line(RPAD('-',121,'-'));

    -- Print results
    IF v_bags.COUNT = 0 THEN
      dbms_output.put_line('❌ No bags found matching your criteria.');
    ELSE
      FOR i IN v_bags.FIRST .. v_bags.LAST LOOP
        dbms_output.put_line(
          RPAD(v_bags(i).bag_id, 6) || ' | ' || RPAD(v_bags(i).bag_name, 25) || ' | ' ||
          RPAD(v_bags(i).brand_name, 15) || ' | ' || RPAD(v_bags(i).type_name, 10) || ' | ' ||
          RPAD(v_bags(i).color_name, 10) || ' | ' || RPAD(to_char(v_bags(i).capacity_litres), 12) || ' | ' ||
          RPAD(to_char(v_bags(i).base_price), 11) || ' | ' || RPAD(to_char(v_bags(i).stock_qty), 12)
        );
      END LOOP;
      dbms_output.put_line('');
      dbms_output.put_line('✅ Found ' || v_bags.COUNT || ' bag(s) matching your filters.');
    END IF;
  EXCEPTION
    WHEN OTHERS THEN
      dbms_output.put_line('❌ Error in Dynamic Bags Search: ' || SQLERRM);
  END dynamic_bags_search;

END pkg_bag_details;
/
