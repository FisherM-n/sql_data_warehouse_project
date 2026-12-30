/*
	This is a DDL script to create the tables for the bronze layer.
	It first checks for the existence of the tab;les before creating new ones.
	If they already exist, it first drops them.
	Otherwise, it just creates a new table.

	WARNING: This table will clear any table in the bronze layer and its contents so be careful when running it
*/
IF OBJECT_ID('bronze.crm_cust_info','U') IS NOT NULL
	DROP bronze.crm_cust_info
CREATE TABLE bronze.crm_cust_info(
	cst_id INT,
	cst_key VARCHAR(20),
	cst_firstname NVARCHAR(50),
	cst_lastname NVARCHAR(50),
	cst_marital_status VARCHAR(10),
	cst_gndr VARCHAR(10),
	cst_create_date DATETIME
)
GO

IF OBJECT_ID('bronze.crm_prd_info','U') IS NOT NULL
	DROP bronze.crm_prd_info
CREATE TABLE bronze.crm_prd_info(
	prd_id INT,
	prd_key VARCHAR(50),
	prd_nm VARCHAR(50),
	prd_cost INT,
	prd_line VARCHAR(10),
	prd_start_dt DATETIME,
	prd_end_dt DATETIME
)
GO

IF OBJECT_ID('bronze.crm_sales_details','U') IS NOT NULL
	DROP bronze.crm_sales_details
CREATE TABLE bronze.crm_sales_details(
	sls_ord_num VARCHAR(20),
	sls_prd_key VARCHAR(20),
	sls_cust_id INT,
	sls_order_dt INT,
	sls_ship_dt INT,
	sls_due_dt INT,
	sls_sales INT,
	sls_quantity INT,
	sls_price INT
)
GO

IF OBJECT_ID('bronze.erp_cust_az12','U') IS NOT NULL
	DROP bronze.erp_cust_az12
CREATE TABLE bronze.erp_cust_az12(
	cid VARCHAR(20),
	bdate DATE,
	gender VARCHAR(10)
)
GO

IF OBJECT_ID('bronze.erp_loc_a101','U') IS NOT NULL
	DROP bronze.erp_loc_a101
CREATE TABLE bronze.erp_loc_a101(
	cid VARCHAR(20),
	cntry VARCHAR(30)
)
GO

IF OBJECT_ID('bronze.erp_px_cat_g1v2','U') IS NOT NULL
	DROP bronze.erp_px_cat_g1v2
CREATE TABLE bronze.erp_px_cat_g1v2(
	id VARCHAR(10),
	cat VARCHAR(20),
	subcat VARCHAR(30),
	maintenance VARCHAR(10)
)
