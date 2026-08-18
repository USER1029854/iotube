"""Minimal BSC JSON-RPC helpers (no API key needed). Public dataseed endpoints."""
import json, urllib.request, time
RPCS = ["https://bsc-dataseed.binance.org","https://bsc.publicnode.com","https://bsc-dataseed1.defibit.io"]
def _post(url, payload):
    req=urllib.request.Request(url, data=json.dumps(payload).encode(), headers={"Content-Type":"application/json"})
    with urllib.request.urlopen(req, timeout=20) as r: return json.loads(r.read())
def rpc(method, params, _id=1):
    last=None
    for url in RPCS:
        try:
            r=_post(url, {"jsonrpc":"2.0","method":method,"params":params,"id":_id})
            if "result" in r: return r["result"]
            last=r.get("error")
        except Exception as e: last=str(e); time.sleep(0.3)
    raise RuntimeError(f"rpc {method} failed: {last}")
def call(to,data,frm=None,tag="latest"):
    p={"to":to,"data":data}
    if frm: p["from"]=frm
    return rpc("eth_call",[p,tag])
def getcode(a,tag="latest"): return rpc("eth_getCode",[a,tag])
def storage(a,slot,tag="latest"): return rpc("eth_getStorageAt",[a,hex(slot) if isinstance(slot,int) else slot,tag])
def addr_from_word(w): w=w.replace("0x","").rjust(64,"0"); return "0x"+w[24:]
def selector(sig):
    from eth_utils import keccak; return "0x"+keccak(text=sig).hex()[:8]
