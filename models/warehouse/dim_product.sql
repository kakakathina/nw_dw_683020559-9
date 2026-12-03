with products as (
    select * from {{ ref('stg_products') }}
),

supplier as (
    select
        *,
        row_number() over (
            partition by supplier_id
            order by supplier_id
        ) as rn
    from {{ ref('stg_suppliers') }}
    where supplier_id is not null
)

select
    row_number() over (order by p.product_id) as product_key,
    p.product_id,
    p.product_code,
    p.product_name,
    p.description,
    coalesce(s.supplier_company, 'N/A') as supplier_company,
    p.standard_cost,
    p.list_price,
    p.reorder_level,
    p.target_level,
    p.quantity_per_unit,
    p.discontinued,
    p.minimum_reorder_quantity,
    p.category,
    p.attachments,
    current_timestamp as insertion_timestamp
from products as p
left join supplier as s
    on s.supplier_id = p.supplier_id
    and s.rn = 1