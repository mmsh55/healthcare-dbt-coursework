# Анализ социально-демографических и клинических характеристик пациентов

Практическая часть курсовой по дисциплине «Технологии хранения больших данных». Инструменты соответствуют примеру курсовой: Docker Compose, PostgreSQL, dbt и Apache Superset. В seeds находятся три предоставленных синтетических CSV.

## Запуск в Windows

Установите и запустите Docker Desktop с движком Linux-контейнеров. Распакуйте весь архив, откройте PowerShell в папке healthcare_dbt и выполните команды по очереди.

```powershell
docker compose up -d db
docker compose run --rm dbt build
docker compose up -d superset
docker compose exec superset superset db upgrade
docker compose exec superset superset fab create-admin --username admin --firstname Course --lastname Admin --email admin@example.com --password course_admin_local
docker compose exec superset superset init
```

Команда create-admin нужна один раз. После инициализации откройте http://localhost:8088. Вход: admin / course_admin_local. При повторном запуске достаточно запустить сервисы. После изменения CSV повторите сборку командой `docker compose run --rm dbt build --full-refresh`.

## Импорт готового дашборда

После построения витрин откройте Dashboards → Import dashboards и выберите `superset_dashboard.zip` из папки проекта. Архив содержит подключение Healthcare PostgreSQL, семь наборов данных и девять графиков. Если Superset спросит пароль базы, введите `course_local`. Откройте дашборд «Характеристики пациентов и госпитализаций». Ниже приведены параметры для ручной сборки и объяснения на защите.

## Подключение Superset к PostgreSQL

В меню Settings → Database Connections добавьте базу PostgreSQL с SQLAlchemy URI:

```text
postgresql+psycopg2://course:course_local@db:5432/healthcare
```

Имя db — имя сервиса PostgreSQL внутри Docker Compose. В меню Datasets добавьте таблицы m1–m7 из схемы healthcare. Каждая строка уже агрегирована на уровне нужного графика. Параметр метрики SUM корректен при полном наборе измерений из таблицы ниже, поскольку на точку графика приходится одна строка витрины.

| Витрина | Тип | Измерения | Значение |
|---|---|---|---|
| m1 | Bar Chart, со стеком | X age_group, цвет sex | SUM(n) |
| m2 | Bar Chart, со стеком | X age_group, цвет category | SUM(pct) |
| m3 | Line Chart | X age_group, цвет disease | SUM(pct) |
| m4 | Bar Chart, со стеком | X age_group, цвет disease_group | SUM(pct) |
| m5 | Bar Chart | X age_group | SUM(avg_days) |
| m6 | Bar Chart | X age_group | SUM(pct) |
| m7 | Bar Chart, без стека | X age_group, цвет disease_group | SUM(median_days) |

Для m2 создайте три графика и на каждом задайте фильтр feature: smoking_status, alcohol_use или exercise_level. В m3 возраст — категориальная ось. У всех графиков задайте сортировку X по возрастанию age_group. Проценты записаны числами от 0 до 100, поэтому для них используйте числовой формат и укажите «%» в подписи оси. Сохраните диаграммы на одном дашборде «Характеристики пациентов и госпитализаций».

## Что показывать на защите

1. **Хранение.** dbt загружает CSV из seeds в таблицы PostgreSQL. В staging находятся представления, которые приводят выбранные поля к нужным типам. В core хранятся таблицы пациентов и госпитализаций. В mart находятся семь агрегированных таблиц.
2. **Ключи.** В пациентах и исходах patient_id уникален. В диагнозах одному пациенту могут соответствовать несколько записей. Таблица диагнозов включена в загрузку и тесты. Расчёты заболеваний используют 15 готовых признаков dx_ из карточки пациента.
3. **Воспроизводимость.** Выполните `docker compose run --rm dbt test`. Тесты проверяют ключи, связи, допустимость выбранных полей и число строк после соединения.
4. **Контрольный расчёт.** В SQL Lab выполните запрос ниже. Для группы 19–44 лет должно получиться 3 / 435 × 100 = 0,69%.

```sql
select age_group, n, icu_n, round(pct, 2) as icu_pct
from healthcare.m6
order by age_group;
```

Чтобы остановить сервисы и сохранить данные, выполните `docker compose down`.
