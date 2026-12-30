/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None.
      This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;

Note:
    The BULK INSERT paths point to 'C:\Users\data_analysis\dwh_project_2\01_dataset\'.
    Change them to the folder where you saved the datasets.
    FORMAT = 'CSV' requires SQL Server 2017 or later.
===============================================================================
*/
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
    -- Source dates are MM-DD-YY
    SET DATEFORMAT mdy;

    BEGIN TRY
        SET @batch_start_time = GETDATE();
        PRINT '================================================';
        PRINT 'Loading Bronze Layer';
        PRINT '================================================';

        PRINT '------------------------------------------------';
        PRINT 'Loading ECOM Tables';
        PRINT '------------------------------------------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.ecom_expense_iigf';
        TRUNCATE TABLE bronze.ecom_expense_iigf;
        PRINT '>> Inserting Data Into: bronze.ecom_expense_iigf';
        BULK INSERT bronze.ecom_expense_iigf
        FROM 'C:\Users\data_analysis\dwh_project_2\01_dataset\expense_IIGF.csv'
        WITH (
            -- Skips both header rows
            FIRSTROW = 3,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.ecom_international_sales_report';
        TRUNCATE TABLE bronze.ecom_international_sales_report;
        PRINT '>> Inserting Data Into: bronze.ecom_international_sales_report';
        BULK INSERT bronze.ecom_international_sales_report
        FROM 'C:\Users\data_analysis\dwh_project_2\01_dataset\international_sale_report.csv'
        WITH (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.ecom_may_2022';
        TRUNCATE TABLE bronze.ecom_may_2022;
        PRINT '>> Inserting Data Into: bronze.ecom_may_2022';
        BULK INSERT bronze.ecom_may_2022
        FROM 'C:\Users\data_analysis\dwh_project_2\01_dataset\may_2022.csv'
        WITH (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.ecom_p_l_march_2021';
        TRUNCATE TABLE bronze.ecom_p_l_march_2021;
        PRINT '>> Inserting Data Into: bronze.ecom_p_l_march_2021';
        BULK INSERT bronze.ecom_p_l_march_2021
        FROM 'C:\Users\data_analysis\dwh_project_2\01_dataset\p_l_march_2021.csv'
        WITH (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.ecom_sale_report';
        TRUNCATE TABLE bronze.ecom_sale_report;
        PRINT '>> Inserting Data Into: bronze.ecom_sale_report';
        BULK INSERT bronze.ecom_sale_report
        FROM 'C:\Users\data_analysis\dwh_project_2\01_dataset\sale_report.csv'
        WITH (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.ecom_amazon_sale_report';
        TRUNCATE TABLE bronze.ecom_amazon_sale_report;
        PRINT '>> Inserting Data Into: bronze.ecom_amazon_sale_report';
        BULK INSERT bronze.ecom_amazon_sale_report
        FROM 'C:\Users\data_analysis\dwh_project_2\01_dataset\amazon_sale_report.csv'
        WITH (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.ecom_cloud_warehouse_compersion_chart';
        TRUNCATE TABLE bronze.ecom_cloud_warehouse_compersion_chart;
        PRINT '>> Inserting Data Into: bronze.ecom_cloud_warehouse_compersion_chart';
        BULK INSERT bronze.ecom_cloud_warehouse_compersion_chart
        FROM 'C:\Users\data_analysis\dwh_project_2\01_dataset\cloud_warehouse_compersion_chart.csv'
        WITH (
            FIRSTROW = 2,
            FORMAT = 'CSV',
            FIELDQUOTE = '"',
            ROWTERMINATOR = '0x0a',
            CODEPAGE = '65001',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        SET @batch_end_time = GETDATE();
        PRINT '=========================================='
        PRINT 'Loading Bronze Layer is Completed';
        PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '=========================================='
    END TRY
    BEGIN CATCH
        PRINT '=========================================='
        PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER'
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State: ' + CAST (ERROR_STATE() AS NVARCHAR);
        PRINT '=========================================='
    END CATCH
END
