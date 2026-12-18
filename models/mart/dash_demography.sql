select age_group,
       case sex when 'F' then 'Женщины' when 'M' then 'Мужчины' end as sex_label,
       n,
       pct
from {{ ref('m1') }}
