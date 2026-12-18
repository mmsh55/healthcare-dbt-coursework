with counted as (
    select *,
           case when age between 19 and 44 then '19–44'
                when age between 45 and 64 then '45–64'
                when age between 65 and 79 then '65–79'
                when age between 80 and 95 then '80–95' end as age_group,
           dx_hypertension + dx_type2_diabetes + dx_hyperlipidemia + dx_obesity + dx_coronary_artery_disease + dx_heart_failure + dx_atrial_fibrillation + dx_chronic_kidney_disease + dx_copd + dx_asthma + dx_depression + dx_anxiety + dx_hypothyroidism + dx_osteoarthritis + dx_type1_diabetes as disease_count
    from {{ ref('stg_patients') }}
)
select *, case when disease_count >= 2 then '2+' else disease_count::text end as disease_group
from counted
