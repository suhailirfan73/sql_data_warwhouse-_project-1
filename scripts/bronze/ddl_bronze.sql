/*
DDL script :create bronze tables :

script purpose:
This script creates tables in the the 'bronze' schema,dropping existing tables 
if they already exist.
run this script to re-define the ddl structure of 'bronze' tables
*/

if OBJECT_ID('bronze.crm_cust_info','u') is not null
	drop table bronze.crm_cust_info
	create table bronze.crm_cust_info(
	cst_id int,cst_key nvarchar(50),cst_firstname nvarchar(50),
	cst_lastname nvarchar(50),cst_material_status nvarchar(50),cst_gndr nvarchar(50)
	,cst_create_date date
	)
--=================================================================================
	
	if OBJECT_ID('bronze.crm_prd_info','u')is not null
	drop table bronze.crm_prd_info;
	create table bronze.crm_prd_info(
	prd_id int,prd_key nvarchar(50),prd_name nvarchar(50),
	prd_cost int,prd_line nvarchar(50),prd_startdate datetime,prd_end_date datetime
	)
--==============================================================================================

	if OBJECT_ID('bronze.crm_sales_details','u') is not null
	drop table bronze.crm_sales_details
	create table bronze.crm_sales_details(
	sales_order_num nvarchar(50),sales_prd_key nvarchar(50),sales_cust_id int,
	sales_order_dt int,sales_ship_date int,sales_due_date int,sl_sales int,sales_quantity int,
	sales_price int
	)
--=================================================================================================

	if OBJECT_ID('bronze.erp_cust_az12','u')is not null
	drop table bronze.erp_cust_az12
	create table bronze.erp_cust_az12 (
	cid nvarchar(50),birth_date date,gender nvarchar(50)
	)
--==================================================================================================	
	
	if OBJECT_ID('bronze.erp_loc_a101','u')is not null
	drop table bronze.erp_loc_a101
	create table bronze.erp_loc_a101(
	cid nvarchar(50),country nvarchar(50)
	)
--========================================================================================
	
	if OBJECT_ID('bronze.erp_px_cat_g1v22','u') is not null
	drop table bronze.erp_px_cat_g1v22
	create table bronze.erp_px_cat_g1v22(
	id nvarchar(50),category nvarchar(50),subcategory nvarchar(50),
	maintenance nvarchar(50)
	)
