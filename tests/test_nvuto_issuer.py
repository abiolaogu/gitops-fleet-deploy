import json
import pathlib
import subprocess
import sys
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[1]


class IssuerTest(unittest.TestCase):
    def render(self, issuer):
        return subprocess.run([sys.executable, str(ROOT / "scripts/nvuto_hasura.py"),
                               issuer, "ugcp-api"], capture_output=True, text=True)

    def test_pinned(self):
        origin = "https://identity.example.test"
        config = json.loads(self.render(origin).stdout)
        self.assertEqual(config["metadata"], {"name": "nvuto-auth-hasura", "namespace": "nexocloud-system"})
        self.assertEqual(json.loads(config["data"]["jwt.json"]), {
            "issuer": origin, "audience": "ugcp-api", "jwk_url": origin + "/oauth2/jwks", "type": "RS256"})
        for invalid in ("", "http://id.test", origin + "/", origin + "/application/o/ugcp/",
                        "https://user@id.test", origin + "?key=x", origin + "#frag"):
            self.assertNotEqual(self.render(invalid).returncode, 0)

    def test_all_tiers(self):
        core = ROOT / "bundles/00-platform-core"
        self.assertNotIn("authentik", (core / "kustomization.yaml").read_text().lower())
        hasura = (core / "hasura.yaml").read_text()
        self.assertNotIn("/application/o/", hasura)
        self.assertEqual(hasura.count("HASURA_GRAPHQL_JWT_SECRET"), 1)
        self.assertIn("name: nvuto-auth-hasura", hasura)
        self.assertIn("optional: false", hasura)
        for tier in (1, 2, 3):
            self.assertIn("../../bundles/00-platform-core",
                          (ROOT / f"overlays/tier{tier}/kustomization.yaml").read_text())


if __name__ == "__main__":
    unittest.main()
