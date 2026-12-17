-- check duplicate customer id

select
cst_id, count(*)
from bronze_crm_cust_info
group by cst_id
having count(*) > 1 or cst_id is null
;




-- remove duplicate customer id

select
*
from
(
select
*,
row_number() over (partition by cst_id order by cst_create_date desc) as flag_last
from bronze_crm_cust_info
where cst_id != 0
)t
where flag_last != 1;

-- check for leading and trailing spaces in customer first name


select
cst_firstname
from bronze_crm_cust_info
where cst_firstname != trim(cst_firstname)
;


-- check for leading and trailing spaces in customer last name


select
cst_lastname
from bronze_crm_cust_info
where cst_lastname != trim(cst_lastname)
;


-- check for leading and trailing spaces in customer maritial status


select
cst_marital_status
from bronze_crm_cust_info
where cst_marital_status != trim(cst_marital_status)
;


-- check for leading and trailing spaces in customer gender


select
cst_gndr
from bronze_crm_cust_info
where cst_gndr != trim(cst_gndr)
;


-- convert marital status to complete form. Married for 'M' and Single for 'S' else Unknown


select
case
	when cst_marital_status = 'S' then 'Single'
    when cst_marital_status = 'M' then 'Married'
    else 'Unknown'
end as cst_martial_status
from bronze_crm_cust_info
;

-- convert gender to complete form. Male for 'M' and Female for 'F' else Unknown


select
case
	when cst_gndr = 'M' then 'Male'
    when cst_gndr = 'F' then 'Female'
    else 'Unknown'
end as cst_gndr
from bronze_crm_cust_info
;

-- 

select
cst_id, count(*)
from bronze_crm_cust_info
group by cst_id
having count(*) > 1 or cst_id is null
;


-- check duplicate product id

select
prd_id, count(*)
from bronze_crm_prd_info
group by prd_id
having count(*) > 1 or prd_id is null
;


-- extract category id from prd_key

select
replace(substring(prd_key, 1, 5), '-', '_') as cat_id
from bronze_crm_prd_info
;


-- extract product key from prd_key

select
substring(prd_key, 7, length(prd_key)) as prd_key
from bronze_crm_prd_info
;

-- check product cost is negative or null

select
prd_cost
from bronze_crm_prd_info
where prd_cost < 0 or prd_cost is null
;


-- product ine full form

select
case
	when upper(trim(prd_line)) = 'M' then 'Mountain'
    when upper(trim(prd_line)) = 'R' then 'Road'
    when upper(trim(prd_line)) = 'S' then 'Other Sales'
    when upper(trim(prd_line)) = 'T' then 'Touring'
    else 'Unknown'
end as prd_line
from bronze_crm_prd_info
;


-- check date format

select
*
from bronze_crm_prd_info
where prd_start_dt > prd_end_dt
order by prd_key
;

-- rewrite prd_end_date

select
*,
cast(prd_start_dt as date) as prd_start_dt_cast,
CAST(DATE_SUB(LEAD(prd_start_dt) OVER (PARTITION BY prd_key ORDER BY prd_start_dt), INTERVAL 1 DAY) AS DATE) AS prd_end_dt
from bronze_crm_prd_info
where prd_key = 'AC-HE-HL-U509-B' OR prd_key = 'AC-HE-HL-U509-R'
;

-- check ordner number quality

select
sls_ord_num
from bronze_crm_sales_details
where sls_ord_num is null or sls_ord_num < 0
;

-- check prd_key

select
*
from bronze_crm_sales_details
where sls_prd_key is null
;

-- check cust_id

select
*
from bronze_crm_sales_details
where sls_cust_id is null or sls_cust_id <= 0
;


-- check order dates

select
*, case
		when sls_order_dt = 0 or length(sls_order_dt) != 8 Then null
        else cast(sls_order_dt as date)
        end as sls_order_dt_new
from bronze_crm_sales_details
where sls_order_dt = 0
-- where sls_order_dt <= 0 or sls_order_dt is null
;


-- check ship dates

select
*, case
		when sls_ship_dt = 0 or length(sls_ship_dt) != 8 Then null
        else cast(sls_ship_dt as date)
        end as sls_ship_dt_new
from bronze_crm_sales_details
where sls_ship_dt = 0
-- where sls_order_dt <= 0 or sls_order_dt is null
;

-- check due dates

select
*, case
		when sls_due_dt = 0 or length(sls_due_dt) != 8 Then null
        else cast(sls_due_dt as date)
        end as sls_due_dt_new
from bronze_crm_sales_details
where sls_due_dt = 0
-- where sls_order_dt <= 0 or sls_order_dt is null
;


-- check sales, quantity, price details

select
*
from bronze_crm_sales_details
where sls_quantity is null or sls_quantity <= 0
;

select
*, cast(
		round(
			case
				when sls_price < 0 then abs(sls_price)
                when (sls_price = 0 or sls_price is null) and sls_sales > 0 then sls_sales / nullif(sls_quantity, 0)
                else sls_price
			end
		, 0)
	as signed) as new_sls_price
from bronze_crm_sales_details
-- where sls_price is null or sls_price <= 0
;


select
*, case
		when sls_sales is null or sls_sales <= 0 then sls_quantity * abs(sls_price)
        when sls_price > 0 and sls_sales != sls_quantity * sls_price then sls_quantity * sls_price
        else sls_sales
	end as new_sls_sales
from bronze_crm_sales_details
-- where sls_sales is null or sls_sales <= 0 or sls_sales != sls_quantity * abs(sls_price)
;

-- remove NAS prefix if available in cid

select
*,
case when cid like 'NAS%' then substring(cid, 4, length(cid))
	else cid
end as cid_new
from bronze_erp_cust_az12
;


-- check bdate data

select
*,
case when bdate > now() then Null
	else bdate
end as bdate_new
from bronze_erp_cust_az12
where bdate > now()
;


-- check gender data

select distinct
gen,
case when upper(trim(gen)) in ('MALE', 'M') then 'Male'
	 when upper(trim(gen)) in ('FEMALE', 'F') then 'Female'
     else 'Unknown'
end as gen_new
from bronze_erp_cust_az12
;

-- fix cid by removing '-'

select
cid,
replace(cid, '-', '') as cid_new
from bronze_erp_loc_a101
;


-- fix cntry column data
select
*,
case when trim(cntry) in ('US', 'USA') then 'Uniten States'
	 when trim(cntry) = 'DE' then 'Germany'
     when trim(cntry) = '' or trim(cntry) is null then 'Unknown'
     else trim(cntry)
end as cntry_new
from bronze_erp_loc_a101
;


-- check quality of both gender col in gold dim customer



select distinct
ci.cst_gndr,
ca.gen,
case when cst_gndr != 'Unknown' then cst_gndr
	 else ca.gen
end as gndr_new
from silver_crm_cust_info as ci
left join silver_erp_cust_az12 as ca
on ci.cst_key = ca.cid
left join silver_erp_loc_a101 as la
on ci.cst_key = la.cid;
-- where ci.cst_gndr != ca.gen;


-- check duplicate data in gold dim customer
select customer_number, count(*) from (

select
ci.cst_id as customer_id,
ci.cst_key as customer_number,
ci.cst_firstname as first_name,
ci.cst_lastname as last_name,
la.cntry as country,
ci.cst_marital_status as marital_status,
case when cst_gndr != 'Unknown' then cst_gndr
	 else ca.gen
end as gender,
ci.cst_create_date as create_date,
ca.bdate as birthdate
from silver_crm_cust_info as ci
left join silver_erp_cust_az12 as ca
on ci.cst_key = ca.cid
left join silver_erp_loc_a101 as la
on ci.cst_key = la.cid
)t group by customer_number having count(*) > 1

;
