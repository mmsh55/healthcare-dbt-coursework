select age_group, disease, count(*) as n, 100.0 * avg(flag) as pct
from {{ ref('core_patients') }}
cross join lateral (values
    ('Гипертония', dx_hypertension),
    ('Диабет 2-го типа', dx_type2_diabetes),
    ('Ожирение', dx_obesity),
    ('ИБС', dx_coronary_artery_disease)
) as v(disease, flag)
group by age_group, disease
