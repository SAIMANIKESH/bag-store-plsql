/*---------------------------------------------------------------------------------*
| Script Name : 01_CREATE_TABLES.SQL
| Description : Creates the audit log, lookup, bag master, and stock tables.
| Execution   : Run before loading seed data.
*----------------------------------------------------------------------------------*/

-- audit log table for bags master
CREATE TABLE bags_audit_log (
  log_id NUMBER(10) GENERATED ALWAYS AS IDENTITY 
    (START WITH 1 INCREMENT BY 1) PRIMARY KEY,
  bag_id        NUMBER(10),
  action_type   VARCHAR2(10), -- INSERT, UPDATE, DELETE
  action_date   DATE DEFAULT SYSDATE,
  old_base_price       NUMBER(10,2),
  new_base_price       NUMBER(10,2),
  old_gst_rate         NUMBER(5,2),
  new_gst_rate         NUMBER(5,2),
  old_discount_percent NUMBER(5,2),
  new_discount_percent NUMBER(5,2),
  old_active_flag      VARCHAR2(1),
  new_active_flag      VARCHAR2(1),
  changed_by    VARCHAR2(50) DEFAULT USER
);

-- bag brands: wildcraft, lenovo, safari, etc.
CREATE TABLE bag_brand (
  brand_id       NUMBER(10) PRIMARY KEY,
  brand_name     VARCHAR2(50) NOT NULL UNIQUE,
  country        VARCHAR2(50),
  warranty_years NUMBER(2) DEFAULT 1
);

-- bag type: laptop, travel, casual, office, school
CREATE TABLE bag_type (
  type_id     NUMBER(10) PRIMARY KEY,
  type_name   VARCHAR2(30) NOT NULL UNIQUE,
  description VARCHAR2(200)
);

-- color lookups
CREATE TABLE bag_color (
  color_id   NUMBER(10) PRIMARY KEY,
  color_name VARCHAR2(30) NOT NULL UNIQUE
);

-- size table (length x breadth x height in cm)
CREATE TABLE bag_size (
  size_id         NUMBER(10) PRIMARY KEY,
  length_cm       NUMBER(5,2) NOT NULL,
  breadth_cm      NUMBER(5,2) NOT NULL,
  height_cm       NUMBER(5,2) NOT NULL,
  capacity_litres NUMBER(5,2),
  size_label      VARCHAR2(30) -- e.g. small, medium, large, cabin, check-in
);

-- MASTER bags table
CREATE TABLE bags (
  bag_id NUMBER(10) PRIMARY KEY,
  brand_id NUMBER(10) NOT NULL,
  type_id NUMBER(10) NOT NULL,
  color_id NUMBER(10) NOT NULL,
  size_id NUMBER(10) NOT NULL,
  bag_name VARCHAR2(100) NOT NULL,
  is_waterproof CHAR(1) DEFAULT 'N' CHECK (is_waterproof IN ('Y','N')),
  usage_category VARCHAR2(30), -- tourism, office, college, school, trekking
  base_price NUMBER(10,2) NOT NULL,
  gst_rate NUMBER(5,2) NOT NULL, -- e.g. 18.00
  discount_percent NUMBER(5,2) DEFAULT 0, -- e.g. 10.00
  active_flag CHAR(1) DEFAULT 'Y' CHECK (active_flag IN ('Y','N')),
  created_on DATE DEFAULT SYSDATE,

  CONSTRAINT fk_bags_brand FOREIGN KEY (brand_id) 
    REFERENCES bag_brand(brand_id) ON DELETE CASCADE,
  CONSTRAINT fk_bags_type FOREIGN KEY (type_id) 
    REFERENCES bag_type(type_id) ON DELETE CASCADE,
  CONSTRAINT fk_bags_color FOREIGN KEY (color_id) 
    REFERENCES bag_color(color_id) ON DELETE CASCADE,
  CONSTRAINT fk_bags_size FOREIGN KEY (size_id) 
    REFERENCES bag_size(size_id) ON DELETE CASCADE
);

-- stock table (per bag)
CREATE TABLE bag_stock (
  stock_id     NUMBER(10) PRIMARY KEY,
  bag_id       NUMBER(10) NOT NULL,
  sku_code     VARCHAR2(50) NOT NULL UNIQUE,
  quantity     NUMBER(10) DEFAULT 0,
  location     VARCHAR2(50), -- e.g. hyderabad_store_1
  last_updated DATE DEFAULT SYSDATE,
  CONSTRAINT fk_stock_bag FOREIGN KEY ( bag_id )
    REFERENCES bags ( bag_id ) ON DELETE CASCADE
);
