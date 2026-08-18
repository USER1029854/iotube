# Unresolved — what an auditor still cannot close from this repo

The code graph itself is **complete and readable**: every contract reachable from the
target, in both directions, is present as verified source or (for the one unverified
node) as decompilation + constants + simulation. What remains unresolved is off-chain
trust and historical evidence that no amount of destination-chain code can settle, plus
one third-party upgradeability dependency.

## Blockers — genuinely opaque, ranked by impact on the $178k

### 1. Witness private keys (off-chain) — **highest impact**
3 of the 4 witness keys can release the entire vault to any address, for any held token,
with no timelock. Their custody (HSM? hot? shared operator?) is invisible on-chain. A
clean guard simulation cannot exclude this: `submit` correctly rejects a forged signature
whether the real keys are safe or compromised. *What it hides:* a single operator holding
≥3 keys, or a leaked key, equals full loss. See
[docs/offchain-components.md](docs/offchain-components.md) §A.

### 2. Gnosis Safe signer keys (off-chain) — **highest impact**
3 of 5 Safe keys can `upgrade` the validator (seize safe ownership) or rewrite the witness
set. Same on-chain-invisibility as above; additionally `0x7b4dea69…ed01` is **both** a
Safe signer and a witness, reducing independence. *What it hides:* governance-key
compromise ⇒ total loss, and the overlap means one key sits in both control planes.

### 3. Witness/governance behavioural history — **unavailable on free tier**
Could not fetch BSC logs/traces (free Etherscan V2 blocks `logs`/`account` modules on
BSC; public RPCs range-cap/archive-gate `eth_getLogs`). Therefore **unverified**:
whether this validator has *ever* released funds; how the witness set and ownership have
churned; the exact contents of historical signed releases. *What it hides:* a validator
that looks pristine because it is new, or past anomalous releases. Resolve with a paid
BSC explorer/archive key or a self-hosted archive node.

### 4. BSC cash-in cashier (deposit side) — **named, not located**
The $178k entered the safe via ioTube's BSC deposit cashier (a `TokenCashier` that
forwards user deposits into the safe). The safe does **not** reference it, so it is not
reachable from the target's on-chain state, and the inbound-transfer history that would
reveal it is on the blocked `account` module. It cannot drain the safe (deposits only),
so impact is low, but it is part of the system. Resolve from the safe's inbound ERC-20
`Transfer` history or ioTube's published deployment registry.

### 5. `receivers` set on the validator — **cannot enumerate**
`submit` calls `IReceiver(to).onReceive(...)` when `to` is a registered receiver. The
`receivers` mapping can't be enumerated without the (blocked) `ReceiverAdded` event
history; no registration is known. *What it hides:* an attacker-controlled receiver hook
executed with bridge context on payout. Resolve via event history or by probing
`receivers(addr)` for suspected addresses.

## Dependencies noted, not defects
- **USDC is a Binance upgradeable proxy** (`0x8ac7…580d` → `0xba5f…0b5c`). Binance's proxy
  admin can change USDC's code (freeze/seize/upgrade). Outside ioTube's control; a
  standing supply-chain dependency for the ~$15k USDC leg. USDT/BUSD are Binance-Peg
  owner-controlled BEP-20s (mint/blacklist powers rest with Binance); WBNB is immutable.
- **Source-chain finality (IoTeX).** BSC-side replay is blocked per key, but the
  correctness/finality of the source-chain event the witnesses attest to is off-chain.

## Explicitly *resolved* (so the list above is the whole of it)
- Target `TokenSafe`, `TokenList`, the validator, `WitnessList`, `MinterPool`, the Safe
  proxy **and** singleton, and all custodied tokens: **verified source, in repo.**
- The one unverified reachable contract (**CIOSHIB** `0x5270…2fde`): **decompiled**,
  constants extracted (no hardcoded address/secret), simulated (`minter`=MinterPool, no
  backdoor) — [recovered/](recovered/CIOSHIB_0x52702a73/).
- Access-control guards on every fund-moving path: **simulated, all revert** for an
  unprivileged caller ([docs/authority-state.md](docs/authority-state.md)).
- Shared building blocks (OZ `Ownable`/`Context`, Safe singleton): **byte-identical to
  upstream** ([docs/integrity.md](docs/integrity.md)).
- No standing ERC-20 approval can exist from the safe (it has no `approve` code path).
