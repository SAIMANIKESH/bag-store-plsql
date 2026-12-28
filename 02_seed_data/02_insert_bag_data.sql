/*---------------------------------------------------------------------------------*
| Script Name : 02_INSERT_BAG_DATA.SQL
| Description : Inserts the sample bag records for all configured brands.
*----------------------------------------------------------------------------------*/

-- wildcraft bags
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (1, 1, 1, 1, 2, 'wildcraft warp laptop 15.6', 'Y', 'office', 2500.00, 18.00, 10.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (2, 1, 4, 2, 5, 'wildcraft campus school backpack', 'Y', 'school', 1800.00, 12.00, 5.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (3, 1, 2, 3, 3, 'wildcraft trek travel backpack 45l', 'Y', 'tourism', 3200.00, 18.00, 15.00, 'Y' );

-- lenovo laptop bags
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag)
VALUES (4, 2, 1, 4, 1, 'lenovo slim laptop backpack 14 inch', 'N', 'office', 2200.00, 18.00, 0.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (5, 2, 1, 1, 2, 'lenovo legion gaming backpack', 'Y', 'office', 3800.00, 18.00, 5.00, 'Y');

-- safari travel / trolley bags
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (6, 3, 2, 2, 4, 'safari turbo trolley 65cm', 'Y', 'tourism', 4500.00, 18.00, 20.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (7, 3, 2, 4, 3, 'safari cabin trolley 55cm', 'N', 'tourism', 3500.00, 18.00, 0.00, 'Y');

-- american tourister
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (8, 4, 2, 1, 4, 'american tourister hardshell trolley', 'Y', 'tourism', 5800.00, 18.00, 10.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (9, 4, 3, 5, 5, 'american tourister casual daypack', 'N', 'casual', 1600.00, 12.00, 0.00, 'Y');

-- skybag
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (10, 5, 4, 3, 5, 'skybag neo school backpack', 'Y', 'school', 1500.00, 12.00, 5.00, 'Y');

-- wildcraft extra bags
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (11, 1, 3, 2, 5, 'wildcraft casual daypack 20l', 'Y', 'casual', 1300.00, 12.00, 5.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (12, 1, 2, 4, 3, 'wildcraft cabin travel 40l', 'Y', 'tourism', 2800.00, 18.00, 10.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (13, 1, 4, 1, 5, 'wildcraft school plus 3comp', 'N', 'school', 1600.00, 12.00, 0.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (14, 1, 1, 5, 2, 'wildcraft pro laptop 16 inch', 'Y', 'office', 3100.00, 18.00, 8.00, 'Y');

-- lenovo extra bags
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (15, 2, 1, 2, 2, 'lenovo business laptop backpack', 'Y', 'office', 2600.00, 18.00, 12.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (16, 2, 5, 1, 1, 'lenovo classic office bag', 'N', 'office', 2400.00, 18.00, 5.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (17, 2, 3, 4, 5, 'lenovo street casual backpack', 'N', 'casual', 1500.00, 12.00, 0.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (18, 2, 1, 3, 2, 'lenovo gaming pro rgb', 'Y', 'office', 4200.00, 18.00, 10.00, 'Y');

-- safari extra bags
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (19, 3, 2, 1, 4, 'safari expedition trolley 70cm', 'Y', 'tourism', 5200.00, 18.00, 15.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (20, 3, 2, 5, 3, 'safari trekker backpack 50l', 'Y', 'tourism', 3400.00, 18.00, 5.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (21, 3, 4, 2, 5, 'safari school gear 3comp', 'N', 'school', 1400.00, 12.00, 0.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (22, 3, 3, 4, 5, 'safari urban casual 22l', 'N', 'casual', 1350.00, 12.00, 5.00, 'Y');

-- american tourister extra bags
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (23, 4, 2, 2, 4, 'american tourister spinner 4w', 'Y', 'tourism', 6100.00, 18.00, 12.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (24, 4, 2, 3, 3, 'american tourister soft trolley', 'Y', 'tourism', 4300.00, 18.00, 10.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (25, 4, 3, 1, 5, 'american tourister city daypack', 'N', 'casual', 1700.00, 12.00, 0.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (26, 4, 1, 4, 2, 'american tourister laptop pro 15.6', 'Y', 'office', 2900.00, 18.00, 7.00, 'Y');

-- skybag extra bags
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (27, 5, 4, 2, 5, 'skybag campus plus backpack', 'Y', 'school', 1550.00, 12.00, 5.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (28, 5, 3, 3, 5, 'skybag casual vibe 24l', 'N', 'casual', 1450.00, 12.00, 0.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (29, 5, 2, 1, 3, 'skybag travel duffel 40l', 'Y', 'tourism', 2600.00, 18.00, 10.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (30, 5, 4, 4, 5, 'skybag school pro 3comp', 'N', 'school', 1650.00, 12.00, 3.00, 'Y');

-- mixed extra variants to cross brands / types / colors
INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (31, 1, 2, 1, 3, 'wildcraft overnighter 35l', 'Y', 'tourism', 3000.00, 18.00, 8.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (32, 2, 4, 2, 5, 'lenovo student backpack', 'N', 'school', 1400.00, 12.00, 0.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (33, 3, 1, 4, 2, 'safari office laptop 15.6', 'Y', 'office', 2700.00, 18.00, 5.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (34, 4, 4, 3, 5, 'american tourister college pack', 'N', 'school', 1750.00, 12.00, 0.00, 'Y');

INSERT INTO 
bags (bag_id, brand_id, type_id, color_id, size_id, bag_name, is_waterproof, usage_category, base_price, gst_rate, discount_percent, active_flag) 
VALUES (35, 5, 1, 1, 2, 'skybag laptop essential 15.6', 'Y', 'office', 2300.00, 18.00, 6.50, 'N');

COMMIT;
/

-- INSERT INTO bags_view 
-- VALUES (36, 'wildcraft', 'wildcraft laptop backpack with padded compartment', 'laptop', 'office', 'Y', 'black', '30x15x45', 25, 3000, 15, 25, 1, 'small laptop', 9, 'Y'); -- gives error as main key (36)