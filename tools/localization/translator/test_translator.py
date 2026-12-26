import unittest
from pathlib import Path
import tempfile
from unittest.mock import patch

import app


class TranslatorTest(unittest.TestCase):
    def test_protected(self):
        seen=[]
        def fake(texts):
            seen.extend(texts)
            return ['Вітаю' for _ in texts]
        text='Hello {#0} [target_mob] <b>Hello</b> %s'
        _,value,flags=next(app.drafts([text],{},fake))
        self.assertEqual(value,'Вітаю {#0} [target_mob] <b>Вітаю</b> %s')
        self.assertEqual(seen,['Hello'])
        self.assertIn('fragment',flags)

    def test_apostrophe(self):
        self.assertEqual(app.normalize("з' єднання з об' єктом"),"з’єднання з об’єктом")

    def test_glossary(self):
        text='Emergency Shuttle'
        _,value,_=next(app.drafts([text],{text:'Евакуаційний шатл'},self.fail))
        self.assertEqual(value,'Евакуаційний шатл')

    def test_bad_output(self):
        _,value,flags=next(app.drafts(['Hello'],{},lambda xs:['Вітаю {#1}']))
        self.assertEqual(value,'Hello')
        self.assertIn('markers',flags)
        with self.assertRaises(ValueError):
            app.validate('Hello {#0}','Вітаю')

    def test_recovery(self):
        with tempfile.TemporaryDirectory() as folder, patch.object(app,'BASE',Path(folder)):
            def fail_second(xs):
                if xs==['Two']: raise KeyboardInterrupt
                return ['Один']
            db=app.connect()
            with self.assertRaises(KeyboardInterrupt):
                app.batch_run(db,'v1',['One','Two'],{},fail_second,1)
            db.close()
            db=app.connect()
            self.assertEqual(db.execute('SELECT en,uk FROM drafts').fetchall(),[('One','Один')])
            db.close()

    def test_approval(self):
        with tempfile.TemporaryDirectory() as folder, patch.object(app,'BASE',Path(folder)):
            rows=[dict(en='Cancel',uk='Скасувати',issues=[]),dict(en='Yes',uk='Так',issues=[])]
            with patch('builtins.input',side_effect=['т','']):
                app.review(rows,{})
            self.assertEqual(app.read(app.BASE/'uk.json'),{'Cancel':'Скасувати'})


class TermsTest(unittest.TestCase):
    def setUp(self):
        self.g = app.Glossary(app.read(app.BASE/'phrases.json'))

    def test_boundaries(self):
        text = 'repair paid paired PAI_key [pAI] <pAI> pAI!'
        self.assertEqual(self.g.hits(text, app.TOKEN), ['pAI'])

    def test_sample(self):
        sample = app.read(app.BASE/'sample.json')
        self.assertEqual([x['id'] for x in sample if 'pAI' in self.g.hits(x['en'], app.TOKEN)], [188])
        self.assertEqual(sum(x['control'] for x in sample), 5)

    def test_priority(self):
        self.assertEqual(self.g.hits('Deathclaw meat', app.TOKEN), ['Deathclaw meat'])
        self.assertEqual(self.g.label('{#0} Security Break Room!', app.TOKEN),
                         '{#0} Кімната відпочинку служби безпеки!')
        self.assertIsNone(self.g.label('You see a Watcher.', app.TOKEN))

    def test_flags(self):
        text = 'You see a Watcher and 22 other creatures on this level.'
        _, _, issues = next(app.drafts([text], {}, lambda xs: ['Ви бачите 2.'], self.g))
        self.assertEqual(issues, ['check-term', 'check-numbers', 'check-short'])
        with self.assertRaises(ValueError):
            app.validate('%SPOOKY%', '% SPOOKY%')
