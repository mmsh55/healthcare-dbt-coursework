select case sex when 'F' then 'Женщины' when 'M' then 'Мужчины' end as sex_label, count(*) as n
from {{ ref('stg_patients') }}
group by sex_label
