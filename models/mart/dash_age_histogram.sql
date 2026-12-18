with binned as (
    select 19 + ((age - 19) / 5) * 5 as age_from
    from {{ ref('stg_patients') }}
)
select
    age_from,
    age_from::text || '–' || least(age_from + 4, 95)::text as age_interval,
    count(*) as n
from binned
group by age_from
