select age_group, count(*) as n, sum(icu_admission) as icu_n,
       100.0 * avg(icu_admission) as pct
from {{ ref('core_hospital') }}
group by age_group
