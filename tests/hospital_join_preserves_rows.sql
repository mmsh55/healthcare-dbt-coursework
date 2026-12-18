select raw.n as expected, joined.n as actual
from (select count(*) as n from {{ ref('stg_outcomes') }}) raw
cross join (select count(*) as n from {{ ref('core_hospital') }}) joined
where raw.n <> joined.n
