# Reproduction tools

Sanitized scripts to re-derive everything in this repo. **No API keys are embedded** —
set your own before running:

```bash
export ETHERSCAN_KEY=<your Etherscan V2 key>   # BscScan via chainid=56
pip install eth-utils eth-abi                   # for selectors/ABI decoding
```

- `rpc.py` — public BSC RPC helpers (`call`, `getcode`, `storage`, `selector`); no key.
- `etherscan.py` — verified-source fetch via Etherscan V2 (`ETHERSCAN_KEY`).

Decompilation used **heimdall-rs v0.9.2** (`heimdall decompile <bytecode> --include-sol`).
Integrity diffs compare against OpenZeppelin and Safe sources fetched from their GitHub
release tags. All live-state numbers were read at BSC block ≈ 116,597,075.
