{{
    config(
        materialized='incremental',
        unique_key='product_id',
        alias='ods_products'
    )
}}

SELECT
    product_id,
    product_name,
    product_category,
    product_price,
    load_dttm as change_date
FROM {{ ref('stg_products') }}