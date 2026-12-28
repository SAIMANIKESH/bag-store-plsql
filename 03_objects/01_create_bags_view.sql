/*---------------------------------------------------------------------------------*
| Object Name : BAGS_VIEW
| Description : Combines bag, brand, type, color, size, and stock details into a
|               single view for reporting and package-level operations.
*----------------------------------------------------------------------------------*/
-- DROP VIEW bags_view;

CREATE OR REPLACE VIEW bags_view AS
  SELECT
    b.bag_id, br.brand_name, b.bag_name, bt.type_name, b.usage_category, b.is_waterproof,
    bc.color_name, s.length_cm || 'x' || s.breadth_cm || 'x' || s.height_cm AS size_lxbxh_cm,
    s.capacity_litres, b.base_price, b.gst_rate, b.discount_percent,
    br.warranty_years, s.size_label,
    st.quantity AS stock_qty, b.active_flag AS available
  FROM
    bags b, bag_brand br, 
    bag_type bt, bag_color bc,
    bag_size s, bag_stock st
  WHERE b.brand_id = br.brand_id
    AND b.type_id = bt.type_id
    AND b.color_id = bc.color_id
    AND b.size_id = s.size_id
    AND b.bag_id = st.bag_id(+)
  ORDER BY b.bag_id;

-- SELECT * FROM bags_view;
