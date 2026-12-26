# STNP Stability Update

## Сповіщення

Покладіть `stnp_sql_watch.py` у шлях імпорту збирача метрик. Для журналів із локальним київським часом перед записом health.json виконайте

```python
from stnp_sql_watch import recent, MESSAGES

sql_counts = recent(GAME, rid, now) if response.online and age > 90 else {}
alerts.extend(MESSAGES[key] for key in sorted(sql_counts))
data["sql_errors"] = sql_counts
```

Тут GAME є Path до каталогу гри, rid є номером раунду, now є часом Unix, age є часом роботи служби в секундах. Боту передавайте лише назви категорій і кількість. Вікно перевірки становить п’ять хвилин. Тест у цьому каталозі можна запустити командою `python3 -B -m unittest test_sql_watch`.

## Проксі

Для локальної ретрансляції використовуйте бан за ключем або CID. Фільтр loopback не встановлює справжню адресу гравця. Залишайте автоматичне надання прав локальному клієнту вимкненим.
