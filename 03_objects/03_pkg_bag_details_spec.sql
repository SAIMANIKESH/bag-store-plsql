-- Package to get full details of a bag as per USER requirement

CREATE OR REPLACE PACKAGE pkg_bag_details AS 

  /*---------------------------------------------------------------------------------*
  | Package Name : PKG_BAG_DETAILS (SPECIFICATION)
  | Description  : Exposes bag price calculation, brand summary, bag search, invoice,
  |                and dynamic filtering operations.
  | Functions    : calculate_bag_price
  | Procedures   : show_brand_details, show_bag_details, show_tax_invoice,
  |                dynamic_bags_search
  *----------------------------------------------------------------------------------*/

  FUNCTION calculate_bag_price (p_base_price IN NUMBER,
    p_gst_rate IN NUMBER, p_discount_percent IN NUMBER
  ) RETURN NUMBER;

  PROCEDURE show_brand_details;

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
  );

  PROCEDURE show_tax_invoice (p_bag_id NUMBER, p_quantity NUMBER);

  -- Dynamic search with optional filters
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
  );
END pkg_bag_details;
/
