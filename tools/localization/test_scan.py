import unittest
from scan import clean, dm, valid, validate, metrics

class Inventory(unittest.TestCase):
    def test_dm(self):
        text = '''// name = "comment"
icon_state = "not_visible"
name = "Emergency shuttle"
to_chat(user, span_notice("Hello [user.name]!"))
query = SSdbcore.NewQuery({"
WHERE expire > NOW() OR expire IS NULL
"})
'''
        self.assertEqual([clean(t) for _,_,t in dm(text,True)],
                         ['Emergency shuttle','Hello {#0}!'])

    def test_protection(self):
        self.assertEqual(clean('<b>[user]</b> says [msg]'),'{#0} says {#1}')
        validate('Show {#0} to {#1}', 'Для {#1} показати {#0}')
        for bad in ['','Показати','Показати {#1}','{#0} {#0}']:
            with self.assertRaises(ValueError): validate('Show {#0}',bad)

    def test_filters(self):
        for t in ('Готово','/obj/item','ban_id','{#0}','icon.dmi'):
            self.assertFalse(valid(t))

    def test_cost(self):
        rows=[dict(en='Hello',refs=['a','b'])]
        self.assertEqual(metrics(rows,0)['cost'],0)
        self.assertEqual(metrics(rows,0)['chars'],5)
        self.assertEqual(metrics(rows,0)['locations'],2)
