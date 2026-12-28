/*---------------------------------------------------------------------------------*
| Script Name : 03_INSERT_STOCK_DATA.SQL
| Description : Inserts stock quantities and commits all seed data.
*----------------------------------------------------------------------------------*/

-- stock records
INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (1, 1, 'WC-LAP-15-Black-001', 20, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (2, 2, 'WC-SCH-Blue-002', 35, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (3, 3, 'WC-TRK-Red-003', 10, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (4, 4, 'LV-LAP-Grey-004', 15, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (5, 5, 'LV-LAP-Black-005', 8, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (6, 6, 'SF-TRL-Blue-006', 12, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (7, 7, 'SF-TRL-Grey-007', 5, 'hyd_store_3');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (8, 8, 'AT-TRL-Black-008', 7, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (9, 9, 'AT-CAS-Green-009', 25, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (10, 10, 'SB-SCH-Red-010', 30, 'hyd_store_1');

-- more stock records (continue stock_id from 11)
INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (11, 11, 'WC-CAS-Blue-011', 18, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (12, 12, 'WC-TRV-Grey-012', 9, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (13, 13, 'WC-SCH-Black-013', 22, 'hyd_store_3');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (14, 14, 'WC-LAP-Green-014', 7, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (15, 15, 'LV-LAP-Blue-015', 11, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (16, 16, 'LV-OFF-Black-016', 6, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (17, 17, 'LV-CAS-Grey-017', 14, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (18, 18, 'LV-GAM-Red-018', 5, 'hyd_store_3');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (19, 19, 'SF-TRL-Black-019', 8, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (20, 20, 'SF-TRK-Green-020', 10, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (21, 21, 'SF-SCH-Blue-021', 19, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (22, 22, 'SF-CAS-Grey-022', 13, 'hyd_store_3');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (23, 23, 'AT-TRL-Blue-023', 6, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (24, 24, 'AT-TRL-Red-024', 9, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (25, 25, 'AT-CAS-Black-025', 17, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (26, 26, 'AT-LAP-Grey-026', 8, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (27, 27, 'SB-SCH-Blue-027', 21, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (28, 28, 'SB-CAS-Red-028', 15, 'hyd_store_3');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (29, 29, 'SB-TRV-Black-029', 12, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (30, 30, 'SB-SCH-Grey-030', 24, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (31, 31, 'WC-TRV-Black-031', 9, 'hyd_store_2');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (32, 32, 'LV-SCH-Blue-032', 16, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (33, 33, 'SF-OFF-Grey-033', 7, 'hyd_store_3');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (34, 34, 'AT-SCH-Red-034', 18, 'hyd_store_1');

INSERT INTO bag_stock (stock_id, bag_id, sku_code, quantity, location)
VALUES (35, 35, 'SB-LAP-Black-035', 0, 'hyd_store_2');

COMMIT;
/
