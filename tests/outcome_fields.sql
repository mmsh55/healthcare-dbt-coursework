select patient_id from {{ ref('stg_outcomes') }}
where admission_date is null or discharge_date is null or discharge_date < admission_date
   or length_of_stay_days is null or length_of_stay_days < 1
   or icu_admission is null or icu_admission not in (0, 1)
