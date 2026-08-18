# Live configuration state

Parameters the code's correctness depends on, read from chain state. Flagged where a
value is inconsistent with what the code assumes.

## Validator pairs & routing (`TransferValidatorWithPayload` `0x95c6…794a`)
`getMinter(token)` iterates `tokenLists` and returns the minter of the **first** list
whose `isAllowed(token)` is true; if none match it returns **`minters[0]`**.

| index | tokenList | minter | subsystem |
|---:|---|---|---|
| 0 | `0x0d79…3b34` (target sibling) | `0xFBe9…CE4B` **TokenSafe** | custody / unlock |
| 1 | `0xa6ae…1ee3` | `0xf72c…29be` MinterPool | mint / wrapped |

**Behavioural flags for the auditor**
- The **default fallthrough is `minters[0]` = TokenSafe.** A witness-signed release for a
  token in neither list, or removed from list 0, is paid out of the safe's balance of
  that token. Routing precedence therefore favours the custody vault.
- `submit()` does **not** consult the `TokenList` min/max amounts at all — it only uses
  `isAllowed` for routing. The min/max values below constrain the **deposit (cash-in)**
  side, not releases. Do not assume min/max caps a withdrawal.

## Target `TokenList` (pair[0]) `0x0d79…3b34` — allowlist + per-token min/max
`count` = 4, `numOfActive` = 4.

| Token | Address | min (raw) | min | max (raw) | max |
|---|---|---:|---:|---:|---:|
| WBNB | `0xbb4c…c095c` | `10000000000000000` | 0.01 | `1000000000000000000000` | 1,000 |
| BUSD | `0xe9e7…7d56` | `1000000000000000000` | 1 | `400000000000000000000000` | 400,000 |
| USDT | `0x55d3…7955` | `1000000000000000000` | 1 | `1000000000000000000000000` | 1,000,000 |
| USDC | `0x8ac7…580d` | `1000000000000000000` | 1 | `1000000000000000000000000` | 1,000,000 |

Consistent with 18-decimal tokens; no incoherent parameter detected. (All four held
tokens use 18 decimals on BSC, including USDC/USDT — unlike their 6-decimal Ethereum
counterparts.)

## pair[1] `TokenList` `0xa6ae…1ee3`
`count` = 12, `numOfActive` = 11. 11 active wrapped-token addresses (minted by
MinterPool) — listed in [`../contracts/pair1_tokens/`](../contracts/pair1_tokens/) and
[`../docs/addresses.json`](addresses.json). This list is byte-identical contract code to
the target TokenList; only its data differs.

## Proxy / implementation pointers
| Proxy | Points to | Confirmed by |
|---|---|---|
| Gnosis Safe `0x39d5…44b6` | `0x29fcb43b…c762` (Safe v1.4.1 SafeL2) | proxy storage slot 0 == Etherscan impl == canonical address |
| USDC `0x8ac7…580d` (BEP20UpgradeableProxy) | `0xba5fe23f…0b5c` (BEP20TokenImplementation) | Etherscan proxy resolution; saved in `contracts/tokens/USDC_impl.sol` |

## Unverified sibling token config (CIOSHIB `0x5270…2fde`)
`name`=Crosschain IoTexShiba, `symbol`=CIOSHIB, `decimals`=9, `totalSupply`=55,854.033…,
`minter`=`0xf72c…29be` (MinterPool), `coToken`=`0x0` (unset ⇒ deposit/withdraw inert).
Full recovery in [`../recovered/CIOSHIB_0x52702a73/`](../recovered/CIOSHIB_0x52702a73/).
