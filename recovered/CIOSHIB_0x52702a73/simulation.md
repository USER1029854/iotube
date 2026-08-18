# Simulation & guard analysis — CIOSHIB `0x52702a7301be185cc97bf3fe6d497a83e7772fde`

Empirical `eth_call` against current BSC chain state (block ~116.6M).

## Read state (unprivileged view calls)
| call | result |
|---|---|
| `name()` | `Crosschain IoTexShiba` |
| `symbol()` | `CIOSHIB` |
| `decimals()` | `9` |
| `totalSupply()` | `55854033179624` (= 55,854.033179624 at 9 decimals) |
| `minter()` | `0xf72cfb704d49ac7bb7ffa420ae5f084c671a29be` (**= MinterPool, pair[1]**) |
| `coToken()` | `0x0000000000000000000000000000000000000000` (**unset**) |
| `owner()` | reverts — there is no `owner()` function |

## Authority (from decompilation + simulation)
- `mint(address,uint256)` and `transferMintership(address)` both enforce
  `require(msg.sender == minter, "not the minter")`. The **only** privileged
  role is `minter`, currently the MinterPool `0xf72c…29be`, which is owned by
  the TransferValidatorWithPayload `0x95c6…794a` (→ 3-of-5 Gnosis Safe).
- `deposit/depositTo/withdraw/withdrawTo` require a non-zero `coToken`. Because
  `coToken()==0`, these paths revert today: the token is a pure mint/burn
  representation with no locally-locked backing asset.
- No `owner`, no pause, no upgrade, no hidden admin, no hardcoded address.

## Relation to the target
CIOSHIB is **not** held by, and has no authority over, TokenSafe. It is one of
the 11 minted assets of the sibling pair[1] subsystem (minter = MinterPool). It
is included because it is the single unverified contract reachable from the
shared validator; recovering it confirms it introduces no path to TokenSafe's
custody.

## ABI (recovered by heimdall + evmole) — matches ioTube `CrosschainERC20V2`
name, symbol, decimals, totalSupply, balanceOf, allowance, approve, transfer,
transferFrom, increaseAllowance, decreaseAllowance, mint, burn, burnFrom,
deposit, depositTo, withdraw, withdrawTo, minter, coToken, transferMintership.
Event: `MinterSet(address)` (+ ERC20 Transfer/Approval).
