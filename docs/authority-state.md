# Live authority state

Read directly from BSC chain state (public RPC `eth_call` / `eth_getStorageAt`) at
block ≈ 116,597,075. Everything here is "who holds power **right now**", to be re-read at
audit time as it can change.

## Custody & holdings (TokenSafe `0xFBe9…CE4B`)
| Token | Address | Decimals | Balance (raw) | Balance |
|---|---|---:|---:|---:|
| USDC (Binance-Peg) | `0x8AC76a51cc950d9822D68b83fE1Ad97B32Cd580d` | 18 | `15202032897249946170881` | 15,202.0329 |
| USDT (Binance-Peg) | `0x55d398326f99059fF775485246999027B3197955` | 18 | `98219519518351445424149` | 98,219.5195 |
| WBNB | `0xbb4CdB9CBd36B01bD1cBaEBF2De08d9173bc095c` | 18 | `108103765027796763127` | 108.1038 |
| BUSD (Binance-Peg) | `0xe9e7cea3dedca5984780bafc599bd69add087d56` | 18 | `0` | 0 |
| native BNB | — | 18 | `0` | 0 |

Total ≈ **$178k** at current prices. The safe holds tokens directly; it is not a
share/accounting pool, so "real vs. claimed balance" is simply the balances above.

## The authority chain (each row can seize or move the safe's funds)
| # | Authority | Address | Type | Power over the safe |
|---|---|---|---|---|
| 1 | `TransferValidatorWithPayload` | `0x95c6f6af2c0fa069768203fda963d7626efc794a` | contract | **Direct owner.** `submit()` releases funds (witness-gated); `upgrade()` hands the safe to a new owner |
| 2 | Witness set (via `WitnessList`) | `0x8119411f5a78f73784a1b87de43d452da4a1ee3f` | registry | **3-of-4** valid signatures make `submit()` pay out |
| 3 | Gnosis Safe (3-of-5) | `0x39d5529a46443f197222b4251241dcb1292b44b6` | multisig | Owns #1 and #2: can `pause`/`upgrade`/`addPair`, and rewrite the witness set |

### #1 Validator — `TransferValidatorWithPayload` `0x95c6…794a`
- `owner()` = `0x39d5529a46443f197222b4251241dcb1292b44b6` (the Gnosis Safe)
- `paused()` = **false** (bridge live)
- `witnessList()` = `0x8119411f5a78f73784a1b87de43d452da4a1ee3f`
- `numOfPairs()` = **2**
  - pair[0]: tokenList `0x0d79…3b34` → minter **`0xFBe9…CE4B` = TokenSafe (target)**
  - pair[1]: tokenList `0xa6ae…1ee3` → minter `0xf72c…29be` = MinterPool
- Release rule in `submit`: `numOfSignatures * 3 > witnessList.numOfActive() * 2`.
- `receivers` (onReceive hook targets): no registration is known; the mapping cannot be
  fully enumerated without event history (unavailable on the free API tier). See
  [UNRESOLVED](../UNRESOLVED.md). The hook only fires when the recipient is a registered
  receiver.

### #2 WitnessList `0x8119…ee3f`
- `owner()` = `0x39d5529a46443f197222b4251241dcb1292b44b6` (the Gnosis Safe)
- `numOfActive()` = **4**. Release rule `n·3 > numOfActive·2` ⇒ `n·3 > 8` ⇒ **n ≥ 3** (a > 2/3 supermajority; 3 of 4 witnesses).
- Active witnesses (all EOAs):
  - `0x1eaf2ef17492681e193e2e2fda997c7dd8de3e01`
  - `0x7b4dea69c101f2ef3393a3fcc1e942f32cceed01`  ← **also a Gnosis Safe signer (below)**
  - `0xd320b8a97d9f23af9301cbd1278bcba096f9e774`
  - `0x274e8b6265d6e8df429561759329d399d5e45b55`

### #3 Gnosis Safe `0x39d5…44b6`
- Implementation (proxy slot 0) = `0x29fcb43b46531bca003ddc8fcb67ffe91900c762` =
  canonical **Safe v1.4.1 `SafeL2`** singleton. `VERSION()` = `1.4.1`. `nonce` = 4.
- `getThreshold()` = **3**, `getOwners()` = **5** EOAs:
  - `0xfe7bcb3676aabe9a6b39cb23f3a5fa41eed7ad1b`
  - `0x7035bcbde1d9eeee38cc6085286fda9e16ae5c3f`
  - `0x78177a69732ba913798db5b8cf9cf7d501287fcc`
  - `0x7b4dea69c101f2ef3393a3fcc1e942f32cceed01`  ← **also an active witness**
  - `0xd82cad788c05fa61d787ba8fc7fcc07db3f93a12`

## Config authority on the target sibling (does **not** move the safe's funds)
- `TokenList` (pair[0], target sibling) `0x0d79…3b34` — `owner()` =
  **`0x3ec4fb908f34ff0ed131cc48c7a626fe8f927a24`** (EOA). Controls which tokens are listed
  and their min/max (see [configuration-state](configuration-state.md)). This owner is a
  single externally-owned key.
- `TokenList` (pair[1]) `0xa6ae…1ee3` — `owner()` =
  `0x4a388b64b86ab0aa27e159f492d52e3f55196fc0` (EOA).
- `MinterPool` (pair[1]) `0xf72c…29be` — `owner()` = the validator `0x95c6…794a`.

## Guard verification (simulation from an unprivileged address)
Every state-changing entry point that could move funds or change authority was called
from an arbitrary unprivileged address `0x1111…1111` against current state. **All
revert** — the access controls hold:

| Call simulated | Result |
|---|---|
| `TokenSafe.mint(USDT, attacker, 1)` | revert (bare `require` — `onlyOwner`) |
| `validator.pause()` | revert `0x118cdaa7` = `OwnableUnauthorizedAccount` |
| `validator.upgrade(attacker)` | revert `OwnableUnauthorizedAccount` |
| `validator.addPair(attacker, attacker)` | revert `OwnableUnauthorizedAccount` |
| `validator.submit(1 forged signature, release USDT)` | revert `"invalid signature"` |
| `WitnessList.removeWitness(w)` | revert (`onlyOwner`) |
| `TokenList.addToken(attacker,…)` | revert (`onlyOwner`) |

This proves a valid guard *exists* on each path. It does **not** prove the witness
private keys or the Safe signer keys are safely held — that is off-chain (see
[offchain-components](offchain-components.md)).
