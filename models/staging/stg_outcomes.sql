select patient_id, admission_date::date as admission_date,
       discharge_date::date as discharge_date,
       length_of_stay_days::integer as length_of_stay_days,
       case lower(icu_admission::text)
           when 'true' then 1 when 'false' then 0
           else icu_admission::integer end as icu_admission
from {{ ref('raw_outcomes') }}
