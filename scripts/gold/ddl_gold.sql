
drop view if exists gold_dim_customers;

create view gold_dim_customers as
select
row_number() over (order by cst_id) as customer_key,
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
;


drop view if exists gold_dim_products;

create view gold_dim_products as
select
row_number() over (order by pn.prd_start_dt, pn.prd_key) as product_key,
pn.prd_id as product_id,
pn.prd_key as product_number,
pn.prd_nm as product_name,
pn.cat_id as category_id,
pc.cat as category,
pc.subcat as subcategory,
pc.maintenance,
pn.prd_cost as cost,
pn.prd_line as product_line,
pn.prd_start_dt as start_date
from silver_crm_prd_info pn
left join silver_erp_px_cat_g1v2 as pc
on pn.cat_id = pc.id
where pn.prd_end_dt is null
;


drop view if exists gold_fact_sales;

create view gold_fact_sales as
select
sd.sls_ord_num as order_number,
pr.product_key,
cu.customer_key,
sd.sls_order_dt as order_date,
sd.sls_ship_dt as shipping_date,
sd.sls_due_dt as due_date,
sd.sls_sales as sales_value,
sd.sls_quantity as quantity,
sd.sls_price as price
from silver_crm_sales_details as sd
left join gold_dim_products as pr
on sd.sls_prd_key = pr.product_number
left join gold_dim_customers as cu
on sd.sls_cust_id = cu.customer_id
;
