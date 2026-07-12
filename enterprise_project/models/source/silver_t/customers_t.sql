{{
    config(
        materialized='incremental',
        unique_key='customer_id',
        schema='silver_t'
    )
}}

SELECT *, current_timestamp() as processed_at FROM {{ source('enterprise_databricks', 'customers') }}
WHERE 1=1
{% if is_incremental() %}
    AND updated_timestamp > (SELECT COALESCE(MAX(updated_timestamp), '1900-01-01') FROM {{ this }})
{% endif %}