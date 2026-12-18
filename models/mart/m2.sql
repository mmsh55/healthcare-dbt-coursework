with categories as (
    select age_group, feature, category
    from {{ ref('core_patients') }}
    cross join lateral (values
        ('smoking_status', smoking_status),
        ('alcohol_use', alcohol_use),
        ('exercise_level', exercise_level)
    ) as v(feature, category)
)
select age_group, feature, category, count(*) as n,
       100.0 * count(*) / sum(count(*)) over (partition by age_group, feature) as pct
from categories
where category is not null
group by age_group, feature, category
