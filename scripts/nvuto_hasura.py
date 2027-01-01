"""Render non-secret Hasura trust settings. No cluster access."""
import argparse
import json
import re
from urllib.parse import urlsplit

parser = argparse.ArgumentParser()
parser.add_argument("issuer")
parser.add_argument("audience")
args = parser.parse_args()
origin = urlsplit(args.issuer)
if (origin.scheme != "https" or not origin.hostname or
        not re.fullmatch(r"[a-z0-9.-]+(:[0-9]{1,5})?", origin.netloc) or
        origin.port == 0 or args.issuer != "https://" + origin.netloc):
    parser.error("expected the exact HTTPS NVUTO Auth issuer origin without a trailing slash")
if not args.audience or any(c.isspace() for c in args.audience):
    parser.error("a single resource audience is required")
policy = {"type": "RS256", "issuer": args.issuer, "audience": args.audience,
          "jwk_url": args.issuer + "/oauth2/jwks"}
print(json.dumps({"apiVersion": "v1", "kind": "ConfigMap",
                  "metadata": {"name": "nvuto-auth-hasura", "namespace": "nexocloud-system"},
                  "data": {"jwt.json": json.dumps(policy)}}, indent=2))
