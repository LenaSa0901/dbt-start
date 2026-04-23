{{
    config(
        materialized='incremental',
        unique_key='user_id',
        alias='ods_users'
    )
}}

SELECT
    user_id,
    first_name,
    last_name,
    email,
    status,
    load_dttm as change_date
FROM {{ ref('stg_users') }}