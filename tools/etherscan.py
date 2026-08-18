"""Etherscan V2 (BscScan) source fetch. Requires ETHERSCAN_KEY in the environment."""
import os, json, urllib.request, time
KEY=os.environ.get("ETHERSCAN_KEY","")   # export ETHERSCAN_KEY=... (do NOT commit keys)
CHAIN=56
def getsourcecode(addr):
    assert KEY, "set ETHERSCAN_KEY"
    url=f"https://api.etherscan.io/v2/api?chainid={CHAIN}&module=contract&action=getsourcecode&address={addr}&apikey={KEY}"
    for i in range(5):
        with urllib.request.urlopen(url,timeout=30) as r: j=json.loads(r.read())
        res=j.get("result")
        if isinstance(res,str) and "rate limit" in res.lower(): time.sleep(1+i); continue
        return j
    return j
