select
    (select count(*) from {{ ref('core_patients') }}) as patient_n,
    (select count(*) from {{ ref('core_hospital') }}) as hospital_n
