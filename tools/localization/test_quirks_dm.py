import json
from pathlib import Path
import unittest

import quirks_dm


class QuirkLocalizationTest(unittest.TestCase):
    def test_parameters_can_move_without_evaluating_translation_code(self):
        fallback, ukrainian, values = quirks_dm.templates(
            r"\The [item] costs [amount()] credits.",
            r"[amount()] кредитів коштує \The [item].",
        )
        self.assertEqual(fallback, "{#1} costs {#2} credits.")
        self.assertEqual(ukrainian, "{#2} кредитів коштує {#1}.")
        self.assertEqual(values, [r'"\The [item]"', '"[amount()]"'])

    def test_translation_cannot_change_the_expression_or_drop_it(self):
        for translation in ("[side_effect()]", "нічого"):
            with self.subTest(translation=translation), self.assertRaises(ValueError):
                quirks_dm.templates("Number: [original()]", translation)

    def test_nested_dm_strings_and_comments(self):
        source = '''
/datum/example/proc/report(mob/viewer)
	/* dormant /* nested comment */ to_chat(viewer, "still dormant") */
	to_chat(viewer, span_notice("Result: [values["nested"][1]]."))
'''
        literals = list(quirks_dm.literals(source))
        self.assertEqual([hit.raw for hit in literals], ['Result: [values["nested"][1]].'])
        self.assertEqual(quirks_dm.classify(literals[0], source), "chat")
        self.assertEqual(quirks_dm.receiver(literals[0], source), "viewer")

    def test_display_wrappers_do_not_translate_css_or_logs(self):
        source = '''/datum/example/proc/report(mob/viewer)
	to_chat(viewer, fieldset_block("Heading", "Body", "css_class"))
	to_chat(viewer, log_game("Log"))
'''
        results = [quirks_dm.classify(hit, source) for hit in quirks_dm.literals(source)]
        self.assertEqual(results, ["chat", "chat", "fieldset_block", "technical"])

    def test_broadcast_preserves_the_role_and_wrapper(self):
        source = 'target.visible_message(span_notice("Witness"), "Self", "Blind")'
        hits = list(quirks_dm.literals(source))
        self.assertEqual([quirks_dm.classify(hit, source) for hit in hits],
                         ["visible", "visible-self", "visible-blind"])
        start, end, span = quirks_dm.broadcast_wrapper(hits[0], source)
        self.assertEqual((source[start:end], span), ('span_notice("Witness")', 'span_notice'))

    def test_generated_catalog_matches_live_bindings(self):
        root = quirks_dm.ROOT
        expected, report = quirks_dm.generate(root)
        self.assertEqual(expected, (root / quirks_dm.OUTPUT).read_text(encoding="utf-8"))
        catalog = json.loads((root / quirks_dm.CATALOG).read_text(encoding="utf-8"))
        self.assertEqual(set(catalog), set(report))
        self.assertFalse(any(hit["status"] == "pending_call_site"
                             for hits in report.values() for hit in hits))


if __name__ == "__main__":
    unittest.main()
