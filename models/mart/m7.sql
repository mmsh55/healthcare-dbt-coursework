select age_group, disease_group, count(*) as n,
       percentile_cont(0.5) within group (order by length_of_stay_days) as median_days
from {{ ref('core_hospital') }}
group by age_group, disease_group
