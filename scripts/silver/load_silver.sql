-- table silver_crm_cust_info
TRUNCATE TABLE silver_crm_cust_info;

insert into silver_crm_cust_info (
	cst_id, 
	cst_key, 
	cst_firstname, 
	cst_lastname, 
	cst_marital_status, 
	cst_gndr,
	cst_create_date
)
	select
		cst_id,
		cst_key,
		trim(cst_firstname) as cst_firstname,
		trim(cst_lastname) as cst_lastname,
		case
			when upper(trim(cst_marital_status)) = 'S' then 'Single'
			when upper(trim(cst_marital_status)) = 'M' then 'Married'
			else 'Unknown'
		end as cst_martial_status,
		case
			when upper(trim(cst_gndr)) = 'M' then 'Male'
			when upper(trim(cst_gndr)) = 'F' then 'Female'
			else 'Unknown'
		end as cst_gndr,
		cst_create_date
	from
		(
		select
				*,
				row_number() over (partition by cst_id order by cst_create_date desc) as flag_last
		from bronze_crm_cust_info
		where cst_id != 0
		)t
	where flag_last = 1;
    
    

-- table silver_crm_prd_info
TRUNCATE TABLE silver_crm_prd_info;

    
    insert into silver_crm_prd_info (
    prd_id,
			cat_id,
			prd_key,
			prd_nm,
			prd_cost,
			prd_line,
			prd_start_dt,
			prd_end_dt
		)
    select
    prd_id,
    replace(substring(prd_key, 1, 5), '-', '_') as cat_id,
    substring(prd_key, 7, length(prd_key)) as prd_key,
    prd_nm,
    prd_cost,
    case
		when upper(trim(prd_line)) = 'M' then 'Mountain'
		when upper(trim(prd_line)) = 'R' then 'Road'
		when upper(trim(prd_line)) = 'S' then 'Other Sales'
		when upper(trim(prd_line)) = 'T' then 'Touring'
		else 'Unknown'
	end as prd_line,
    cast(prd_start_dt as date) as prd_start_dt,
    CAST(DATE_SUB(LEAD(prd_start_dt) OVER (PARTITION BY prd_key ORDER BY prd_start_dt), INTERVAL 1 DAY) AS DATE) AS prd_end_dt
    from bronze_crm_prd_info
    ;

-- TABLE silver_crm_sales_details

TRUNCATE TABLE silver_crm_sales_details;
    
 insert into silver_crm_sales_details(
 sls_ord_num,
			sls_prd_key,
			sls_cust_id,
			sls_order_dt,
			sls_ship_dt,
			sls_due_dt,
			sls_sales,
			sls_quantity,
			sls_price
		)
select
sls_ord_num,
sls_prd_key,
sls_cust_id,
case
		when sls_order_dt = 0 or length(sls_order_dt) != 8 Then null
        else cast(sls_order_dt as date)
        end as sls_order_dt,
case
		when sls_ship_dt = 0 or length(sls_ship_dt) != 8 Then null
        else cast(sls_ship_dt as date)
        end as sls_ship_dt,
case
		when sls_due_dt = 0 or length(sls_due_dt) != 8 Then null
        else cast(sls_due_dt as date)
        end as sls_due_dt,
case
		when sls_sales is null or sls_sales <= 0 then sls_quantity * abs(sls_price)
        when sls_price > 0 and sls_sales != sls_quantity * sls_price then sls_quantity * sls_price
        else sls_sales
	end as sls_sales,
sls_quantity,
cast(
		round(
			case
				when sls_price < 0 then abs(sls_price)
                when (sls_price = 0 or sls_price is null) and sls_sales > 0 then sls_sales / nullif(sls_quantity, 0)
                else sls_price
			end
		, 0)
	as signed) as sls_price
from bronze_crm_sales_details
;

-- TABLE silver_erp_cust_az12

TRUNCATE TABLE silver_erp_cust_az12;

insert into silver_erp_cust_az12 (
cid,
			bdate,
			gen
		)
select
case when cid like 'NAS%' then substring(cid, 4, length(cid))
	else cid
end as cid,
case when bdate > now() then Null
	else bdate
end as bdate,
case when upper(trim(gen)) in ('MALE', 'M') then 'Male'
	 when upper(trim(gen)) in ('FEMALE', 'F') then 'Female'
     else 'Unknown'
end as gen
from bronze_erp_cust_az12
;

-- TABLE silver_erp_loc_a101

TRUNCATE TABLE silver_erp_loc_a101;

insert into silver_erp_loc_a101 (
cid,
cntry
)
select
replace(cid, '-', '') as cid,
case when trim(cntry) in ('US', 'USA') then 'Uniten States'
	 when trim(cntry) = 'DE' then 'Germany'
     when trim(cntry) = '' or trim(cntry) is null then 'Unknown'
     else trim(cntry)
end as cntry
from bronze_erp_loc_a101
;


-- TABLE silver_erp_px_cat_g1v2

TRUNCATE TABLE silver_erp_px_cat_g1v2;

insert into silver_erp_px_cat_g1v2 (
id,
cat,
subcat,
maintenance
)
select
id,
cat,
subcat,
maintenance
from bronze_erp_px_cat_g1v2
;
