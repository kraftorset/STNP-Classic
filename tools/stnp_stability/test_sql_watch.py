import json
from datetime import datetime
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from stnp_sql_watch import KYIV, recent


class MonitorTest(TestCase):
    def test_window_and_privacy(self):
        now = datetime(2026, 12, 21, 0, 1, tzinfo=KYIV).timestamp()
        with TemporaryDirectory() as tmp:
            root = Path(tmp)
            log = root / 'data/logs/2026/12/20/round-42/debug.log.json'
            self.assertEqual(recent(root, 42, now), {'log': 1})
            log.parent.mkdir(parents=True)
            with log.open('w') as stream:
                for age, error in [(301, 'old'), (300, 'DriverError'), (20, 'ERROR 1146'),
                                   (5, 'ERROR 1136'), (4, 'ERROR 1054'), (0, 'unknown')]:
                    row = {'ts': datetime.fromtimestamp(now-age, KYIV).strftime('%Y-%m-%d %H:%M:%S'),
                           'msg': 'sql query failed', 'data': {'error': error, 'query': 'INSERT INTO death ' + 'x'*14000}}
                    print(json.dumps(row), file=stream)
                stream.write('{"unfinished"')
            self.assertEqual(recent(root, 42, now), {'connect': 1, 'schema': 2, 'death': 1, 'other': 1})
            self.assertEqual(recent(root, 42, now+301), {})
