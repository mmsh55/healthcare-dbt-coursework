select disease, count(*) as n, 100.0 * avg(flag) as pct
from {{ ref('stg_patients') }}
cross join lateral (values
    ('Гипертония', dx_hypertension),
    ('Диабет 2-го типа', dx_type2_diabetes),
    ('Гиперлипидемия', dx_hyperlipidemia),
    ('Ожирение', dx_obesity),
    ('Ишемическая болезнь сердца', dx_coronary_artery_disease),
    ('Сердечная недостаточность', dx_heart_failure),
    ('Фибрилляция предсердий', dx_atrial_fibrillation),
    ('Хроническая болезнь почек', dx_chronic_kidney_disease),
    ('ХОБЛ', dx_copd),
    ('Астма', dx_asthma),
    ('Депрессия', dx_depression),
    ('Тревожное расстройство', dx_anxiety),
    ('Гипотиреоз', dx_hypothyroidism),
    ('Остеоартрит', dx_osteoarthritis),
    ('Диабет 1-го типа', dx_type1_diabetes)
) as v(disease, flag)
group by disease
