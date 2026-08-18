# Extracted constants — CIOSHIB `0x52702a7301be185cc97bf3fe6d497a83e7772fde`

Runtime bytecode: 4884 bytes. keccak256 = `0xcd68e614d8480602...` (full in bytecode.hex).
Extraction method: full PUSH-operand scan of runtime bytecode (see scratch/recover_unv.py).

## PUSH20 (candidate hardcoded addresses)
**NONE.** No addresses are embedded in the bytecode. All configuration (minter,
coToken, name, symbol) is held in storage and set at construction — there is no
hardcoded address, key, or secret in the deployed code.

## PUSH32 words (hashes / big constants)
| word | meaning |
|---|---|
| `0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef` | `Transfer(address,address,uint256)` event topic (standard) |
| `0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925` | `Approval(address,address,uint256)` event topic (standard) |
| `0x726b590ef91a8c76ad05bbe91a57ef84605276528f49cd47d787f558a4e755b6` | `MinterSet(address)` event topic (ioTube CrosschainERC20) |
| `0x45524332303a20...` (×10) | ASCII "ERC20: ..." revert strings (OpenZeppelin ERC20) |
| `0x5361666545524332303a...` (×2) | ASCII "SafeERC20: ..." revert strings |
| `0x416464726573733a...` (×2) | ASCII "Address: ..." revert strings |

**Finding:** no secret/key material and no hardcoded authority address. The single
authority is the storage variable `minter` (see simulation.md), read at runtime.
