from collections import defaultdict
import unittest

from loadout import active_source, color_variant, loadout_issues, resolve, render_dm


class LoadoutLocalizationTests(unittest.TestCase):
    def test_color_variants_agree_with_ukrainian_nouns(self):
        self.assertEqual(color_variant("Black Jacket"), "Чорна куртка")
        self.assertEqual(color_variant("Black Coat"), "Чорне пальто")
        self.assertEqual(color_variant("Black Boots"), "Чорні чоботи")
        self.assertEqual(color_variant("Hat (Black)"), "Чорний капелюх")
        self.assertEqual(color_variant("Blue Jacket (Colorable)"), "Синя куртка (можна змінювати колір)")
        self.assertIsNone(color_variant("Black Company Prototype"))

    def test_inheritance_and_explicit_parent(self):
        fields = defaultdict(dict, {
            "/obj/item": {"name": ("item", "item.dm")},
            "/obj/item/clothing": {"name": ("clothing", "clothing.dm")},
            "/obj/item/borrowed": {"parent_type": ("/obj/item/clothing", "custom.dm")},
        })
        self.assertEqual(resolve(fields, "/obj/item/borrowed", "name"), ("clothing", "clothing.dm"))

    def test_comment_mask_keeps_source_offsets_and_nested_comments(self):
        source = '/obj/item/hat\n\tdesc = "A // B"\n/* comment /* nested */ ignored */\n'
        result = active_source(source)
        self.assertEqual(len(source), len(result))
        self.assertIn('"A // B"', result)
        self.assertNotIn("ignored", result)

    def test_linguistic_suffixes_do_not_hide_changed_numerals(self):
        self.assertEqual(loadout_issues("On March 21st 2181", "21 березня 2181 року")[0], [])
        self.assertEqual(loadout_issues("1940s fashion", "Мода 1940-х")[0], [])
        self.assertIn("numbers", loadout_issues("On March 21st 2181", "22 березня 2181 року")[0])

    def test_generated_keys_are_paths_and_dm_interpolation_is_escaped(self):
        text = render_dm({"/obj/item/hat": {"name": 'Шолом [1] "Луна"'}})
        self.assertIn("catalog[/obj/item/hat]", text)
        self.assertIn(r'Шолом \[1\] \"Луна\"', text)
        with self.assertRaises(ValueError):
            render_dm({"/datum/other": {"name": "invalid"}})


if __name__ == "__main__":
    unittest.main()
