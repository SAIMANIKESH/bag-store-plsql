/*---------------------------------------------------------------------------------*
| Script Name : 01_INSERT_REFERENCE_DATA.SQL
| Description : Inserts the brand, bag type, color, and size lookup records.
*----------------------------------------------------------------------------------*/

-- brands
INSERT INTO bag_brand (brand_id, brand_name, country, warranty_years) VALUES (1, 'wildcraft', 'india', 5);
INSERT INTO bag_brand (brand_id, brand_name, country, warranty_years) VALUES (2, 'lenovo', 'china', 3);
INSERT INTO bag_brand (brand_id, brand_name, country, warranty_years) VALUES (3, 'safari', 'india', 5);
INSERT INTO bag_brand (brand_id, brand_name, country, warranty_years) VALUES (4, 'american tourister', 'usa', 5);
INSERT INTO bag_brand (brand_id, brand_name, country, warranty_years) VALUES (5, 'skybag', 'india', 3);

-- bag types
INSERT INTO bag_type (type_id, type_name, description) VALUES (1, 'laptop', 'laptop backpack with padded compartment');
INSERT INTO bag_type (type_id, type_name, description) VALUES (2, 'travel', 'travel trolley or duffel bag');
INSERT INTO bag_type (type_id, type_name, description) VALUES (3, 'casual', 'casual daypack for daily use');
INSERT INTO bag_type (type_id, type_name, description) VALUES (4, 'school', 'school or college backpack');
INSERT INTO bag_type (type_id, type_name, description) VALUES (5, 'office', 'formal office laptop bag');

-- colors
INSERT INTO bag_color (color_id, color_name) VALUES (1, 'black');
INSERT INTO bag_color (color_id, color_name) VALUES (2, 'blue');
INSERT INTO bag_color (color_id, color_name) VALUES (3, 'red');
INSERT INTO bag_color (color_id, color_name) VALUES (4, 'grey');
INSERT INTO bag_color (color_id, color_name) VALUES (5, 'green');

-- sizes
INSERT INTO bag_size (size_id, length_cm, breadth_cm, height_cm, capacity_litres, size_label)
VALUES (1, 30, 15, 45, 25, 'small laptop');

INSERT INTO bag_size (size_id, length_cm, breadth_cm, height_cm, capacity_litres, size_label)
VALUES (2, 35, 20, 50, 32, 'medium laptop');

INSERT INTO bag_size (size_id, length_cm, breadth_cm, height_cm, capacity_litres, size_label)
VALUES (3, 40, 25, 55, 40, 'large travel');

INSERT INTO bag_size (size_id, length_cm, breadth_cm, height_cm, capacity_litres, size_label)
VALUES (4, 45, 30, 65, 60, 'check-in trolley');

INSERT INTO bag_size (size_id, length_cm, breadth_cm, height_cm, capacity_litres, size_label)
VALUES (5, 28, 15, 40, 18, 'daypack / school');

COMMIT;
/