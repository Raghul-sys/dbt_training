{{ config(
    materialized='incremental',
    unique_key=['ordernumber', 'orderlinenumber'],
    on_schema_change='fail',
    tags=['staging', 'incremental']
) }}

select
    ordernumber,
    quantityordered,
    priceeach,
    orderlinenumber,
    sales,
    orderdate,
    status,
    qtr_id,
    month_id,
    year_id,
    productline,
    msrp,
    productcode,
    customername,
    phone,
    addressline1,
    addressline2,
    city,
    state,
    postalcode,
    country,
    territory,
    contactlastname,
    contactfirstname,
    dealsize,
    CURRENT_TIMESTAMP as created_timestamp,
    CURRENT_TIMESTAMP as updated_timestamp
from {{ source('raw', 'orders') }}
{% if is_incremental() %}
    where orderdate > (select max(orderdate) from {{ this }})
{% endif %}