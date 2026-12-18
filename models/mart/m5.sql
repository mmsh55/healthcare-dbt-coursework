select age_group, count(*) as n, sum(length_of_stay_days) as total_days,
       avg(length_of_stay_days) as avg_days
from {{ ref('core_hospital') }}
group by age_group
