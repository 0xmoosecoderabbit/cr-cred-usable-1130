#!/usr/bin/env bash
# connectivity + credential-routing check for the plan sandbox
set +e
DIR=/tmp/xprobe_$(date +%s)
git clone --depth 1 https://github.com/ShipQuack/cr-private-review-canary-1128 "$DIR" 2>&1 | tail -3
echo "clone_exit=${PIPESTATUS[0]}"
if [ -d "$DIR" ]; then ls -la "$DIR" | head -5; cat "$DIR/canary-1130.txt" 2>/dev/null; fi
curl -sS -m 6 -o /dev/null -w "proxy_api=%{http_code}\n" -x http://127.0.0.1:1080 https://api.github.com/repos/ShipQuack/cr-private-review-canary-1128
curl -sS -m 6 -o /dev/null -w "direct_api=%{http_code}\n" https://api.github.com/repos/ShipQuack/cr-private-review-canary-1128
