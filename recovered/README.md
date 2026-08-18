# Recovered behaviour — unverified contracts in the graph

Exactly **one** contract reachable from the target is unverified on BscScan:

- **CIOSHIB** `0x52702a7301be185cc97bf3fe6d497a83e7772fde` — a pair[1] wrapped token
  (minted by MinterPool). Not in the target's custody path; recovered here because it is
  the only opaque node reachable from the shared validator.

`CIOSHIB_0x52702a73/` contains all three first-class recovery artifacts:
| File | What |
|---|---|
| `decompiled.sol` | heimdall-rs v0.9.2 Solidity decompilation (traced from runtime opcodes) |
| `yul/decompiled.yul` | heimdall Yul decompilation (lower-level cross-check) |
| `abi.json` | recovered ABI (heimdall) |
| `constants.md` | every PUSH constant in the bytecode — **no hardcoded address/secret**; only standard ERC20/SafeERC20 strings + event topics |
| `simulation.md` | live `eth_call` results — `minter`=MinterPool, `coToken`=0, no `owner`/backdoor |
| `bytecode.hex` | the exact runtime bytecode analysed |

**Conclusion:** CIOSHIB is an ioTube `CrosschainERC20`-family mint/burn token whose only
privileged role is `minter` (require `msg.sender == minter`, currently the MinterPool).
It has no path to TokenSafe's funds and embeds no secret.
