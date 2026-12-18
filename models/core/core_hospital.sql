select o.*, p.age_group, p.disease_group
from {{ ref('stg_outcomes') }} o
join {{ ref('core_patients') }} p using (patient_id)
