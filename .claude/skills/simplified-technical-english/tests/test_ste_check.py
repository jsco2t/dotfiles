"""Regression checks for the local balance between style and meaning."""

import importlib.util
from pathlib import Path
import unittest


SCRIPT = Path(__file__).resolve().parents[1] / "scripts" / "ste_check.py"
SPEC = importlib.util.spec_from_file_location("ste_check", SCRIPT)
ste = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(ste)


class LocalTuningTests(unittest.TestCase):
    def check(self, text, mode="descriptive"):
        report = ste.Report()
        ste.check_text(text, mode, report, "sample", None)
        return report

    def test_procedural_length_remains_a_limit(self):
        for words in (25, 26, 30, 31):
            with self.subTest(words=words):
                report = self.check(" ".join(["data"] * words) + ".", "procedural")
                self.assertEqual(bool(report.errors), words > 25)

    def test_descriptive_length_prompts_review_without_failure(self):
        for words in (25, 26, 30, 31, 45):
            with self.subTest(words=words):
                report = self.check(" ".join(["data"] * words) + ".")
                self.assertFalse(report.errors)
                self.assertEqual(bool(report.warnings), words > 30)

    def test_mixed_mode_requests_classification(self):
        for words in (25, 26, 30, 31):
            with self.subTest(words=words):
                report = self.check(" ".join(["data"] * words) + ".", "mixed")
                self.assertFalse(report.errors)
                self.assertEqual(bool(report.warnings), words > 25)

    def test_modals_preserve_meaning_for_contextual_review(self):
        for mode in ("procedural", "descriptive", "mixed"):
            for modal in ("should", "may", "might", "could", "would"):
                with self.subTest(mode=mode, modal=modal):
                    report = self.check(f"The service {modal} fail.", mode)
                    self.assertFalse(report.errors)
                    self.assertTrue(report.warnings)

    def test_style_errors_still_apply(self):
        for text in ("Simply restart the service.", "Do not stop; wait."):
            with self.subTest(text=text):
                self.assertTrue(self.check(text).errors)

    def test_code_and_quoted_text_remain_exempt(self):
        report = self.check("```sh\nsimply; might\n```\n\nUse `simply;` as the value.\n\n> Simply stop; wait.")
        self.assertFalse(report.errors)
        self.assertFalse(report.warnings)


if __name__ == "__main__":
    unittest.main()
