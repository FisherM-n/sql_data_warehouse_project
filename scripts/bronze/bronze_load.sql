CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN
BEGIN TRY
	DECLARE @starttime DATETIME, @endtime DATETIME, @batchstarttime DATETIME, @batchendtime DATETIME

	PRINT '======================================================='
	PRINT 'Loading the bronze layer'
	PRINT '======================================================='
	
	SET @batchstarttime=GETDATE()

	-- LOADING FROM SOURCE SYSTEM CRM
	PRINT '-------------------------------------------------------'
	PRINT 'Loading from source system CRM'
	PRINT '-------------------------------------------------------'

	-- Loading the table bronze.crm_cust_info
	SET @starttime=GETDATE()
	PRINT '>> Loading table bronze.crm_cust_info....';
	TRUNCATE TABLE bronze.crm_cust_info
	BULK INSERT bronze.crm_cust_info
	FROM 'C:\Users\User-PC\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	)
	SET @endtime=GETDATE()
	PRINT 'Loading table bronze.crm_cust_info took ' + CAST(DATEDIFF(second,@starttime,@endtime) AS VARCHAR) + ' seconds'

	-- Loading the table bronze.crm_prd_info
	SET @starttime=GETDATE()
	PRINT '>> Loading table bronze.crm_prd_info....';
	TRUNCATE TABLE bronze.crm_prd_info
	BULK INSERT bronze.crm_prd_info
	FROM 'C:\Users\User-PC\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	)
	SET @endtime=GETDATE()
	PRINT 'Loading table bronze.crm_prd_info took ' + CAST(DATEDIFF(second,@starttime,@endtime) AS VARCHAR) + ' seconds'

	-- Loading the table bronze.crm_sales_details
	SET @starttime=GETDATE()
	PRINT '>> Loading table bronze.crm_sales_details....';
	TRUNCATE TABLE bronze.crm_sales_details
	BULK INSERT bronze.crm_sales_details
	FROM 'C:\Users\User-PC\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	)
	SET @endtime=GETDATE()
	PRINT 'Loading table bronze.crm_sales_details took ' + CAST(DATEDIFF(second,@starttime,@endtime) AS VARCHAR) + ' seconds'

	-- LOADING FROM SOURCE SYSTEM ERP
	PRINT '-------------------------------------------------------'
	PRINT 'Loading from source system ERP'
	PRINT '-------------------------------------------------------'

	-- Loading the table bronze.erp_cust_az12
	SET @starttime=GETDATE()
	PRINT '>> Loading table bronze.erp_cust_az12....';
	TRUNCATE TABLE bronze.erp_cust_az12
	BULK INSERT bronze.erp_cust_az12
	FROM 'C:\Users\User-PC\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
	WITH (
		FIRSTROW = 3,
		FIELDTERMINATOR = ',',
		TABLOCK
	)
	SET @endtime=GETDATE()
	PRINT 'Loading table bronze.erp_cust_az12 took ' + CAST(DATEDIFF(second,@starttime,@endtime) AS VARCHAR) + ' seconds'


	-- Loading the table bronze.erp_loc_a101
	SET @starttime=GETDATE()
	PRINT '>> Loading table bronze.erp_loc_a101....';
	TRUNCATE TABLE bronze.erp_loc_a101
	BULK INSERT bronze.erp_loc_a101
	FROM 'C:\Users\User-PC\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	)
	SET @endtime=GETDATE()
	PRINT 'Loading table bronze.erp_loc_a101 took ' + CAST(DATEDIFF(second,@starttime,@endtime) AS VARCHAR) + ' seconds'

	-- Loading the table bronze.erp_px_cat_g1v2
	SET @starttime=GETDATE()
	PRINT '>> Loading table bronze.erp_px_cat_g1v2....';
	TRUNCATE TABLE bronze.erp_px_cat_g1v2
	BULK INSERT bronze.erp_px_cat_g1v2
	FROM 'C:\Users\User-PC\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	)
	SET @endtime=GETDATE()
	SET @batchendtime=GETDATE()
	PRINT 'Loading table bronze.erp_px_cat_g1v2 took ' + CAST(DATEDIFF(second,@starttime,@endtime) AS VARCHAR) + ' seconds'
	PRINT 'Loading the bronze layer took ' + CAST(DATEDIFF(second,@batchstarttime,@batchendtime) AS VARCHAR) + ' seconds'
END TRY

BEGIN CATCH
	PRINT 'The bronze layer could not be loaded successfully'
	PRINT 'ERROR MESSAGE: ' + ERROR_MESSAGE()
	PRINT 'ERROR NUMBER: ' + CAST(ERROR_NUMBER() AS VARCHAR)
	PRINT 'ERROR STATE: ' + CAST(ERROR_STATE() AS VARCHAR)
END CATCH
END

bronze.load_bronze
