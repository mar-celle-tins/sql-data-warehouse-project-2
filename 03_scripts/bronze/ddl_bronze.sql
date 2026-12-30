/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping existing tables
    if they already exist.
      Run this script to re-define the DDL structure of 'bronze' Tables
Column Comments:
    The comment beside each column is its original name in the source file.
Note on Data Types:
    Many columns are defined as NVARCHAR on purpose. The bronze layer stores
    the source data as received, without cleaning or converting it.

    - ecom_international_sales_report: the source file stacks three blocks
      with different layouts, so one column can hold dates, codes or names.
    - ecom_cloud_warehouse_compersion_chart: mixes headings, prices and free
      text in the same columns.
    - ecom_may_2022, ecom_p_l_march_2021, ecom_sale_report and
      ecom_amazon_sale_report: defined as text as a precaution, to avoid
      load failures from unexpected values. These files have not been
      fully profiled.

    Cleaning, validation and conversion to numeric and date types will be
    handled in the silver layer.
===============================================================================
*/

IF OBJECT_ID('bronze.ecom_expense_iigf', 'U') IS NOT NULL
    DROP TABLE bronze.ecom_expense_iigf;
GO

CREATE TABLE bronze.ecom_expense_iigf (
    row_index           INT,           -- index
    received_particular NVARCHAR(50),  -- Recived Amount
    received_amount     INT,           -- Unnamed: 1
    expense_particular  NVARCHAR(100), -- Expance
    expense_amount      INT            -- Unnamed: 3
);
GO

IF OBJECT_ID('bronze.ecom_international_sales_report', 'U') IS NOT NULL
    DROP TABLE bronze.ecom_international_sales_report;
GO

CREATE TABLE bronze.ecom_international_sales_report (
    row_index  NVARCHAR(100), -- index
    sales_date NVARCHAR(100), -- DATE
    months     NVARCHAR(50),  -- Months
    customer   NVARCHAR(100), -- CUSTOMER
    style      NVARCHAR(50),  -- Style
    sku        NVARCHAR(50),  -- SKU
    size       NVARCHAR(50),  -- Size
    pcs        NVARCHAR(100), -- PCS
    rate       NVARCHAR(100), -- RATE
    gross_amt  NVARCHAR(100)  -- GROSS AMT
);
GO

IF OBJECT_ID('bronze.ecom_may_2022', 'U') IS NOT NULL
    DROP TABLE bronze.ecom_may_2022;
GO

CREATE TABLE bronze.ecom_may_2022 (
    row_index          NVARCHAR(255),  -- index
    sku                NVARCHAR(255),  -- Sku
    style_id           NVARCHAR(255),  -- Style Id
    catalog_name       NVARCHAR(255),  -- Catalog
    category           NVARCHAR(255),  -- Category
    weight             NVARCHAR(255),  -- Weight
    tp                 NVARCHAR(255),  -- TP
    mrp_old            NVARCHAR(255),  -- MRP Old
    final_mrp_old      NVARCHAR(255),  -- Final MRP Old
    ajio_mrp           NVARCHAR(255),  -- Ajio MRP
    amazon_mrp         NVARCHAR(255),  -- Amazon MRP
    amazon_fba_mrp     NVARCHAR(255),  -- Amazon FBA MRP
    flipkart_mrp       NVARCHAR(255),  -- Flipkart MRP
    limeroad_mrp       NVARCHAR(255),  -- Limeroad MRP
    myntra_mrp         NVARCHAR(255),  -- Myntra MRP
    paytm_mrp          NVARCHAR(255),  -- Paytm MRP
    snapdeal_mrp       NVARCHAR(255)   -- Snapdeal MRP
);
GO

IF OBJECT_ID('bronze.ecom_p_l_march_2021', 'U') IS NOT NULL
    DROP TABLE bronze.ecom_p_l_march_2021;
GO

CREATE TABLE bronze.ecom_p_l_march_2021 (
    row_index          NVARCHAR(255),  -- index
    sku                NVARCHAR(255),  -- Sku
    style_id           NVARCHAR(255),  -- Style Id
    catalog_name       NVARCHAR(255),  -- Catalog
    category           NVARCHAR(255),  -- Category
    weight             NVARCHAR(255),  -- Weight
    tp_1               NVARCHAR(255),  -- TP 1
    tp_2               NVARCHAR(255),  -- TP 2
    mrp_old            NVARCHAR(255),  -- MRP Old
    final_mrp_old      NVARCHAR(255),  -- Final MRP Old
    ajio_mrp           NVARCHAR(255),  -- Ajio MRP
    amazon_mrp         NVARCHAR(255),  -- Amazon MRP
    amazon_fba_mrp     NVARCHAR(255),  -- Amazon FBA MRP
    flipkart_mrp       NVARCHAR(255),  -- Flipkart MRP
    limeroad_mrp       NVARCHAR(255),  -- Limeroad MRP
    myntra_mrp         NVARCHAR(255),  -- Myntra MRP
    paytm_mrp          NVARCHAR(255),  -- Paytm MRP
    snapdeal_mrp       NVARCHAR(255)   -- Snapdeal MRP
);
GO

IF OBJECT_ID('bronze.ecom_sale_report', 'U') IS NOT NULL
    DROP TABLE bronze.ecom_sale_report;
GO

CREATE TABLE bronze.ecom_sale_report (
    row_index          NVARCHAR(255),  -- index
    sku_code           NVARCHAR(255),  -- SKU Code
    design_no          NVARCHAR(255),  -- Design No.
    stock              NVARCHAR(255),  -- Stock
    category           NVARCHAR(255),  -- Category
    size               NVARCHAR(255),  -- Size
    color              NVARCHAR(255)   -- Color
);
GO

IF OBJECT_ID('bronze.ecom_amazon_sale_report', 'U') IS NOT NULL
    DROP TABLE bronze.ecom_amazon_sale_report;
GO

CREATE TABLE bronze.ecom_amazon_sale_report (
    row_index          NVARCHAR(255),  -- index
    order_id           NVARCHAR(255),  -- Order ID
    order_date         NVARCHAR(255),  -- Date
    order_status       NVARCHAR(255),  -- Status
    fulfilment         NVARCHAR(255),  -- Fulfilment
    sales_channel      NVARCHAR(255),  -- Sales Channel 
    ship_service_level NVARCHAR(255),  -- ship-service-level
    style              NVARCHAR(255),  -- Style
    sku                NVARCHAR(255),  -- SKU
    category           NVARCHAR(255),  -- Category
    size               NVARCHAR(255),  -- Size
    asin               NVARCHAR(255),  -- ASIN
    courier_status     NVARCHAR(255),  -- Courier Status
    qty                NVARCHAR(255),  -- Qty
    currency           NVARCHAR(255),  -- currency
    amount             NVARCHAR(255),  -- Amount
    ship_city          NVARCHAR(255),  -- ship-city
    ship_state         NVARCHAR(255),  -- ship-state
    ship_postal_code   NVARCHAR(255),  -- ship-postal-code
    ship_country       NVARCHAR(255),  -- ship-country
    promotion_ids      NVARCHAR(MAX),  -- promotion-ids
    b2b                NVARCHAR(255),  -- B2B
    fulfilled_by       NVARCHAR(255),  -- fulfilled-by
    unnamed_22         NVARCHAR(255)   -- Unnamed: 22
);
GO

IF OBJECT_ID('bronze.ecom_cloud_warehouse_compersion_chart', 'U') IS NOT NULL
    DROP TABLE bronze.ecom_cloud_warehouse_compersion_chart;
GO

CREATE TABLE bronze.ecom_cloud_warehouse_compersion_chart (
    row_index        INT,           -- index
    shiprocket_heads NVARCHAR(100), -- Shiprocket
    shiprocket_price NVARCHAR(500), -- Unnamed: 1
    increff_price    NVARCHAR(500)  -- INCREFF
);
GO
