{{
    config(
        materialized='view',
        alias='mart_order_amount_from_active_users'
    )
}}

select 
	sum(os.order_amount) as check_amount,
	os.user_id as user,
	ou.status as user_status 
from {{ ref('ods_orders') }} os
join {{ ref('ods_users') }} ou 
	on ou.user_id = os.user_id
where 
	os.order_status = 'completed'
	and ou.status = 'active'
group by os.user_id, ou.status 