select length_of_stay_days as days, count(*) as n
from {{ ref('core_hospital') }}
group by length_of_stay_days
