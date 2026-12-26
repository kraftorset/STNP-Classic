import unittest
import audit


class AuditTests(unittest.TestCase):
    def fix(self,en,uk,source='model',terms=None):
        row=dict(en=en,uk=uk,source=source,issues=[])
        return audit.fix(row,terms or {})[0]

    def test_noise(self):
        self.assertEqual(self.fix('Nugget','НагетсCity in Germany'),'Нагетс')
        self.assertEqual(self.fix('storm','Буряweather condition'),'Буря')
        self.assertEqual(self.fix('Earth','Земляfrance. kgm'),'Земля')
        self.assertEqual(self.fix('City in Germany','Місто в Німеччині'),'Місто в Німеччині')

    def test_markers(self):
        self.assertEqual(self.fix('Shuttle {#0}', 'Шаттл {#0}'),'Шатл {#0}')
        self.assertEqual(self.fix('Shuttle {#0}', 'Шаттл {#1}'),'Shuttle {#0}')
        self.assertEqual(self.fix('Text [Shuttle]', 'Текст [Shuttle]'),'Текст [Shuttle]')

    def test_safety(self):
        self.assertEqual(self.fix('Nanotrasen','Nanotrasen','approved'),'Nanotrasen')
        self.assertEqual(self.fix('[flag ? "', 'прапор'),'[flag ? "')
        self.assertEqual(self.fix('Airlock','Airlock',terms={'Airlock':'Шлюз'}),'Шлюз')
        self.assertEqual(self.fix('Airlock','Шлюзи',terms={'Air':'Повітря'}),'Шлюзи')

    def test_qa(self):
        row=dict(en='Do not set 10',issues=[])
        self.assertTrue({'numbers','negation'}.issubset(audit.flags(row,'Задати 20','')))
        self.assertIn('russian',audit.flags(row,'Выберите 10',''))
