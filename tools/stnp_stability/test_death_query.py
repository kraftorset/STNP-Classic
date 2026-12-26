"""Catch column/value drift and missing parameter bindings without a database."""
from pathlib import Path
import re
from unittest import TestCase


class DeathQueryTest(TestCase):
    def test_active_death_query(self):
        source = (Path(__file__).resolve().parents[2] / 'code/controllers/subsystem/blackbox.dm').read_text()
        query, bindings = source.rsplit('var/datum/db_query/query_report_death = SSdbcore.NewQuery({"', 1)[1].split('"}, list(', 1)
        columns, values = query.strip().split('VALUES')
        names = columns.split('] (', 1)[1].split(')', 1)[0].split(', ')
        params = values.strip()[1:-1].split(', ')
        self.assertEqual(len(names), len(params))
        self.assertEqual(dict(zip(names, params))['staminaloss'], ':stamina')
        bound = set(re.findall(r'"(\w+)"\s*=', bindings.split('\n\t))', 1)[0]))
        self.assertEqual(set(re.findall(r':(\w+)', query)), bound)
