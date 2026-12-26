"""Count recent BYOND query failures locally. Do not forward query text or player IDs."""
from datetime import datetime
from zoneinfo import ZoneInfo
import json
from pathlib import Path

KYIV = ZoneInfo("Europe/Kyiv")
MESSAGES = {
    "connect": "Гра не підключається до БД. Перевірте адресу MariaDB та порт 3306.",
    "schema": "Грі бракує таблиці або колонки БД. Звірте SQL-міграції.",
    "death": "Статистика смертей не записується. Перевірте INSERT у blackbox.dm.",
    "other": "Помилки запитів гри до БД. Перевірте debug.log.json поточного раунду.",
    "log": "Журнал SQL недоступний. Перевірте доступ до журналів раунду.",
}


def recent(game: Path, rid, now: float):
    if not rid:
        return {}
    paths = list((game / 'data/logs').glob(f'*/*/*/round-{int(rid)}/debug.log.json'))
    if not paths:
        return {"log": 1}
    counts = {}
    try:
        with max(paths, key=lambda p:p.stat().st_mtime).open('rb') as stream:
            # Read backwards so an old error storm cannot dominate the monitor.
            pos = stream.seek(0, 2)
            tail = b''
            while pos:
                start = max(0, pos-65536)
                stream.seek(start)
                lines = (stream.read(pos-start)+tail).split(b'\n')
                tail = lines.pop(0) if start else b''
                pos = start
                for line in reversed(lines):
                    if not line:
                        continue
                    try:
                        r = json.loads(line)
                        ts = datetime.fromisoformat(r['ts']).replace(tzinfo=KYIV).timestamp()
                    except (ValueError, KeyError, TypeError):
                        continue
                    if now-ts > 300:
                        return counts
                    if r.get('msg') != 'sql query failed' or ts>now+5:
                        continue
                    data = r.get('data') or {}
                    error = str(data.get('error',''))
                    if 'DriverError' in error or 'connect' in error.lower():
                        kind = 'connect'
                    elif 'ERROR 1146' in error or 'ERROR 1054' in error:
                        kind = 'schema'
                    elif 'ERROR 1136' in error and 'death' in str(data.get('query','')).lower():
                        kind = 'death'
                    else:
                        kind = 'other'
                    counts[kind] = counts.get(kind,0)+1
    except OSError:
        return {"log": 1}
    return counts
