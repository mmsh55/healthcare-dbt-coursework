select patient_id, visit_date::date as visit_date, visit_type,
       primary_diagnosis, primary_icd10, secondary_diagnoses, secondary_icd10s,
       provider_specialty
from {{ ref('raw_diagnoses') }}
