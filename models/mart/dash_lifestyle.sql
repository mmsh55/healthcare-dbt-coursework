select
    age_group,
    feature,
    case category
        when 'never' then 'Никогда'
        when 'former' then 'Раньше'
        when 'current' then 'Сейчас'
        when 'none' then 'Нет'
        when 'sedentary' then 'Малоподвижный'
        when 'light' then 'Низкий'
        when 'moderate' then 'Умеренный'
        when 'heavy' then 'Высокий'
        when 'vigorous' then 'Высокий'
        else category
    end as category,
    n,
    pct
from {{ ref('m2') }}
