select age_group, sex, count(*) as n,
       100.0 * count(*) / sum(count(*)) over (partition by age_group) as pct
from {{ ref('core_patients') }}
group by age_group, sex
