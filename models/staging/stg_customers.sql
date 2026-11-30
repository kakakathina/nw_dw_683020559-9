-- ไฟล์ค้นทางมีเเถวซํ้ากันทั้งเเถว 1 เเถว (30 เเถว เเต่มีลูกค้าจริง 29 ราย)
-- select distinct ตัดเเถวที่เหมือนกันทุกคอลัมน์ให้เหลือเเถวเดียว

select distinct
    id as customer_id,
    company,
    last_name,
    first_name,
    email_address,
    job_title,
    business_phone,
    home_phone,
    mobile_phone,
    fax_number,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region,
    web_page,
    notes,
    attachments
from {{ source('raw', 'customer')}}