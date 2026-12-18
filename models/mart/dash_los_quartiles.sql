select
    age_group,
    count(*) as n,
    percentile_cont(0.25) within group (order by length_of_stay_days) as q1,
    percentile_cont(0.50) within group (order by length_of_stay_days) as median,
    percentile_cont(0.75) within group (order by length_of_stay_days) as q3
from {{ ref('core_hospital') }}
group by age_group
