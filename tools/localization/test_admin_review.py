import unittest
from admin_review import review


class AdminReviewTests(unittest.TestCase):
    def setUp(self):
        self.ref = 'code/admin/example.dm:1:dialog'
        self.en = 'Name {#0}'
        self.row = dict(en=self.en, uk='Чернетка', source='model')
        self.rule = dict(action='translate', uk='Назва {#0}', refs=[self.ref])
        self.catalog = {self.en: dict(admin=True, refs=[self.ref, 'code/game.dm:1:dialog'])}

    def apply(self):
        return review([self.row], self.catalog, {self.en: self.rule})

    def test_scope(self):
        self.rule.update(variants={self.ref: 'Ім’я {#0}'})
        self.assertEqual(self.apply()[1], [dict(ref=self.ref, en=self.en,
                                               uk='Ім’я {#0}', action='translate')])

    def test_invalid(self):
        self.rule.update(uk='Назва')
        with self.assertRaises(ValueError):
            self.apply()
        self.rule.update(uk='Назва {#0}', refs=[])
        with self.assertRaises(ValueError):
            self.apply()

    def test_pending(self):
        self.rule.update(action='manual', note='DM')
        self.assertEqual(self.apply()[1:], ([], [dict(self.row, note='DM')]))
        self.row.update(source='approved')
        self.assertEqual(self.apply(), ([], [], [self.row]))
