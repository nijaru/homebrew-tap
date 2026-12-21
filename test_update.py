import unittest
from unittest.mock import patch

from update import render

URL = "https://github.com/nijaru/tool/releases/download/v#{version}/tool.tar.gz"
TEXT = '  version "1.9.0"\n  url "' + URL + '"\n  sha256 "' + "0" * 64 + '"\n'
RELEASE = {
    "tag_name": "v1.10.0",
    "draft": False,
    "prerelease": False,
    "assets": [
        {
            "browser_download_url": URL.replace("#{version}", "1.10.0"),
            "digest": "sha256:" + "1" * 64,
        }
    ],
}


class UpdateTest(unittest.TestCase):
    @patch("update.download_hash", return_value="1" * 64)
    def test_upgrade_then_noop(self, download):
        result = render("tool", TEXT, RELEASE)
        self.assertEqual(
            result, TEXT.replace("1.9.0", "1.10.0").replace("0" * 64, "1" * 64)
        )
        self.assertEqual(render("tool", result, RELEASE), result)
        download.assert_called_once()

    @patch("update.download_hash", return_value="2" * 64)
    def test_digest_mismatch(self, _):
        with self.assertRaises(ValueError):
            render("tool", TEXT, RELEASE)

    @patch("update.download_hash", return_value="1" * 64)
    def test_reject_invalid_releases(self, _):
        for change in (
            {"assets": []},
            {"tag_name": "v1.8.0"},
            {"prerelease": True},
            {"draft": True},
            {"tag_name": "latest"},
        ):
            with self.subTest(change=change), self.assertRaises(ValueError):
                render("tool", TEXT, RELEASE | change)

    @patch("update.download_hash", return_value="1" * 64)
    def test_incomplete_platform_set(self, _):
        with self.assertRaises(ValueError):
            render("tool", TEXT + '  url "missing"\n', RELEASE)
