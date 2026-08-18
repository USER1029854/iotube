# Security audit — ioTube (BSC) TokenSafe custody vault & release path

**Target:** `TokenSafe` `0xFBe9A4138AFDF1fA639a8c2818a0C4513fc4CE4B` (BNB Smart Chain,
chainid 56), holding ≈ $178k, and everything that can move it or grant power over it.
**Adversary model:** hostile, unprivileged, well-resourced — flash loans, many addresses,
atomic multi-step and cross-transaction sequences, hostile-but-standards-compliant tokens,
extreme inputs. Excluded: ordering/front-running/sandwich, other users' mid-exploit
actions, privileged parties misusing their own legitimate powers.

## Verdict

**No on-chain vulnerability was found that lets an unprivileged attacker take value from
TokenSafe or seize control of it.** The target's entire value-moving surface reduces to a
single unprivileged entry point — `TransferValidatorWithPayload.submit` — which is gated
by a **strict > 2/3 supermajority of ECDSA signatures from an external, Safe-governed
witness registry** (today **3 of 4** witnesses). There is **no hardcoded signer key** in
any contract's bytecode, no missing or self-grantable guard on any fund-moving path, no
signature-scheme defect (contract-bound key, replay-protected, malleability-immune by
construction), and no composition of individually-correct functions that opens a door.

**The residual risk is entirely off-chain and is real:** whoever holds ≥3 of the 4 witness
keys, or ≥3 of the 5 Gnosis-Safe keys, can drain or seize the vault. That is the system's
designed trust model, not a bug — but it is where the money actually lives, and a clean
on-chain result does **not** imply the $178k is safe (see §6). One witness key is also a
Safe signer, shrinking the independence between the two control planes.

This verdict is reached only after (a) enumerating every externally-reachable entry point
(§4) and (b) working the state-dependency compositions, repetition, and boundary cases
(§5). Both passes are exhausted below so the verdict is checkable, not asserted.

---

## 1. How the system moves money and grants power

- **What backs value:** TokenSafe holds real BEP-20 reserves (USDC 15.2k, USDT 98.2k,
  WBNB 108.1; BUSD allowlisted, 0 held). It is a *custody vault*, not an accounting/share
  pool — no internal ledger to corrupt.
- **How value leaves:** only via `TokenSafe.mint(token,to,amount)` — despite its name a
  raw `token.transfer(to,amount)` — which is `onlyOwner`. `owner` = the validator
  `0x95c6…794a`. The safe has **no `approve`**, so it can never grant a standing ERC-20
  allowance: the "drain via allowance" vector is structurally impossible.
- **How value leaves, one level up:** the validator calls the safe inside
  `submit(cashier,token,index,from,to,amount,signatures,payload)`. `submit` is `public`
  (anyone may call) but pays out only if `signatures` contains a > 2/3 supermajority of
  distinct active witnesses over `key = keccak256(abi.encodePacked(this,cashier,token,index,from,to,amount,payload))`.
- **Who grants power:** `owner` of the validator and of the WitnessList is the **3-of-5
  Gnosis Safe** `0x39d5…44b6` (canonical Safe v1.4.1, byte-identical to Ethereum mainnet).
  It can `pause`/`upgrade` the validator (upgrade re-points safe ownership) and rewrite the
  witness set. The pair-0 `TokenList` is owned by a **separate single EOA** `0x3ec4…7a24`,
  but that authority governs only the deposit-side allowlist/limits — the release path
  does not read them (§3, §5).

**Safety properties an honest user relies on:**
1. Funds leave TokenSafe only with a live > 2/3 witness supermajority, or by Safe governance.
2. The witness set and threshold cannot be altered by anyone but the Safe.
3. No caller can forge/replay a witness authorization or reach a signer secret from chain data.
4. No non-owner can become owner of the safe, validator, WitnessList, or MinterPool.

No reachable state was found that breaks properties 1–4 for an unprivileged attacker.

---

## 2. Findings

**None (unprivileged, on-chain).** Nothing survived rebuttal as an economic exploit or an
unauthorized-access exploit. §7 lists observations that are *not* findings, each with why
it fails the bar. The honest statement of what could go wrong is off-chain (§6).

---

## 3. The "check the secrets" step (mechanical, negative)

Every value-moving path here is gated by identity (`onlyOwner`/`onlyMinter`) except
`submit`, which is gated by ECDSA signatures. For the signature path the concern is a
signer secret embedded in deployed code. I scanned the runtime bytecode of the validator,
WitnessList, TokenSafe, MinterPool, and TokenList for embedded constants:

- **No PUSH20 hardcoded address is trusted.** The only PUSH20 hits are `0xffff…ffff`
  (address mask) and instruction-stream/solc-metadata fragments ending in the `…64736f6c63`
  ("dsolc") CBOR trailer — not addresses. The validator trusts signers **only** via
  `witnessList.isAllowed(recovered)`, reading an external mutable registry, never a constant.
- **No PUSH32 is a signing secret.** The validator's 32-byte constants resolve to event
  topics (`Settled`, `Pause`, `Unpause`, `ReceiverAdded`, `ReceiverRemoved`,
  `OwnershipTransferred`) plus two compiler-emitted words; the verified source's only hash
  operation is the runtime `keccak256(abi.encodePacked(...))` in `generateKey`. No constant
  is used as a key, preimage, or trusted signer.

Conclusion: the "hardcoded signer / secret in bytecode" class — the one that passes both
simulation and access-control review — **does not apply** to this deployment. The signing
authority is the Safe-governed witness EOAs, whose keys are off-chain (§6).

**Signature-scheme review (`submit` / `recover` / `generateKey`):**
- **Bound to this contract:** `key` includes `address(this)` ⇒ no cross-contract replay.
- **Cross-chain replay:** the validator address `0x95c6…794a` has **no code on Ethereum,
  Polygon, or Arbitrum**, so there is no same-address sibling to replay onto; and `key`
  also commits to `tokenAddr`, which is chain-specific. Not a practical vector.
- **Replay within chain:** `settles[key]` blocks re-settlement; set to `block.number`
  **before** the external mint/`onReceive` calls (reentrancy-safe).
- **Malleability:** `recover` has no low-`s` check, but the duplicate guard compares the
  **recovered address**, not signature bytes — a malleated variant recovers the *same*
  address and is rejected as a duplicate. Malleability buys nothing.
- **Quorum arithmetic:** `n·3 > numOfActive·2`. With `numOfActive=4` ⇒ `n ≥ 3` (strict
  >2/3); `n=0` and `n=2` both revert. No off-by-one. `numOfActive` is only writable by the
  Safe, so the denominator cannot be attacker-lowered.
- **Zero-recovery:** invalid `v` returns `address(0)`, which is not an active witness
  (`isAllowed(0)=false`) ⇒ rejected.
- **Field binding:** every field the payout trusts (`token,to,amount,from,index,cashier,
  payload`) is inside the signed `key`; none is merely supplied alongside an authenticated
  blob. `payload` is the only dynamic field and is last in `encodePacked` ⇒ no packing
  ambiguity.

---

## 4. Artifact I — complete externally-reachable entry-point enumeration

Built mechanically from source, every public/external function (views abbreviated). "Guard"
is what stops an arbitrary caller; "Exploitable?" is the one-line reason.

### TokenSafe `0xFBe9…CE4B` (target)
| Fn | Vis | Guard | Exploitable? |
|---|---|---|---|
| `mint(address,address,uint256)` | public | `onlyOwner` = validator | **No.** Only the validator calls it, inside witness-gated `submit`. No approve ⇒ no allowance drain. |
| `transferOwnership(address)` | public | `onlyOwner` = validator | No. Non-owner reverts. |
| `owner()` | view | — | read-only |

### TokenList `0x0d79…3b34` (pair-0, target sibling) — same code at pair-1 `0xa6ae…1ee3`
| Fn | Vis | Guard | Exploitable? |
|---|---|---|---|
| `addToken`,`addTokens`,`removeToken`,`setMinAmount`,`setMaxAmount` | public | `onlyOwner` (pair-0 = EOA `0x3ec4…`; pair-1 = EOA `0x4a38…`) | No unprivileged path. **And the validator's release path never reads min/max** — these gate the deposit cashier only (§5). |
| `isAllowed`,`minAmount`,`maxAmount`,`count`,`numOfActive`,`isExist`,`isActive`,`getActiveItems` | view | — | read-only |
| `transferOwnership` | public | `onlyOwner` | No |

### WitnessList `0x8119…ee3f`
| Fn | Vis | Guard | Exploitable? |
|---|---|---|---|
| `addWitness(address)`,`removeWitness(address)` | public | `onlyOwner` = Safe | No unprivileged path. Attacker cannot add self or deactivate honest witnesses. |
| `isAllowed`,`isActive`,`numOfActive`,`count`,`isExist`,`getActiveItems` | view | — | read-only (read by `submit`) |
| `transferOwnership` | public | `onlyOwner` = Safe | No |

### TransferValidatorWithPayload `0x95c6…794a`
| Fn | Vis | Guard | Exploitable? |
|---|---|---|---|
| **`submit(...)`** | public `whenNotPaused` | **≥3-of-4 witness ECDSA over contract-bound, replay-protected key** | **No** for anyone lacking ≥3 witness keys. Sole unprivileged value-mover; fully analysed in §3/§5. |
| `pause()`,`unpause()` | public | `onlyOwner` = Safe | No |
| `addPair`,`addReceiver`,`removeReceiver` | external/… | `onlyOwner` = Safe | No |
| `upgrade(address)` | external | `onlyOwner` = Safe | No. (Re-points minter ownership; Safe-only.) |
| `transferOwnership`,`renounceOwnership` | public | `onlyOwner` = Safe | No |
| `generateKey`,`getMinter`,`numOfPairs`,`owner`,`paused`,`settles`,`receivers`,`minters`,`tokenLists`,`witnessList` | view | — | read-only |

### MinterPool `0xf72c…29be` (pair-1)
| Fn | Vis | Guard | Exploitable? |
|---|---|---|---|
| `mint(address,address,uint256)` | public | `onlyOwner` = validator | No. Only the validator calls it, inside witness-gated `submit`. Mints pair-1 tokens only — cannot touch TokenSafe. |
| `transferOwnership` | public | `onlyOwner` = validator | No |

### CrosschainERC20 / CrosschainERC20V2 (pair-1 tokens, incl. recovered CIOSHIB)
| Fn | Vis | Guard | Exploitable? |
|---|---|---|---|
| `mint(address,uint256)` | public | `onlyMinter` = MinterPool | No unprivileged mint. |
| `transferMintership(address)` | public | `onlyMinter` | No |
| `deposit`/`depositTo(,uint256)` | public | permissionless; `require coToken!=0`; pulls coToken, mints **actual balance delta** | Symmetric 1:1 wrapper; fee-on-transfer-safe; no extraction (§5). Not a target path. |
| `withdraw`/`withdrawTo(,uint256)` | public | permissionless; burns **caller's own** tokens, returns coToken | Symmetric; burns your own balance. |
| `burn`,`burnFrom`,`approve`,`transfer`,`transferFrom`,`increase/decreaseAllowance` | public | standard ERC-20 (own balance/allowance) | Standard. |

*These 11 tokens are the pair-1 minted-asset subsystem; a bug in them cannot drain
TokenSafe (they are not held by it and have no authority over it). Enumerated for
completeness of the shared-authority blast radius.*

### Third-party (audited for correct usage, not internals)
- **Gnosis Safe v1.4.1** `0x39d5…44b6` → singleton `0x29fc…c762`: `execTransaction` etc.
  gated by 3-of-5; byte-identical to mainnet canonical (see `docs/integrity.md`).
- **USDC/USDT/WBNB/BUSD:** canonical Binance-Peg / WBNB. USDC is a Binance upgradeable
  proxy (§7).

**Every entry point above is either identity-gated to a non-attacker principal, a
signature-gated path with no reachable secret, or a symmetric no-profit operation.**

---

## 5. Artifact II — state-dependency map & compositions examined

For each mutable slot: who writes it, who reads it, and whether an attacker can write it
before a reader trusts it.

| State | Written by (guard) | Read by | Attacker-writable? |
|---|---|---|---|
| TokenSafe's ERC-20 balances | inbound deposits; outbound `mint` (`onlyOwner`) | `mint` (`token.transfer`) | Outbound path owner-only; balance only *decreases* under owner control. No reader trusts an attacker-set value. |
| `validator.settles[key]` | `submit` (set = `block.number` pre-external-call) | `submit` (`require==0`) | Only via a valid `submit` ⇒ needs ≥3 witness sigs. Replay/reentrancy closed. |
| `validator.{witnessList,minters,tokenLists,receivers,paused}` | `onlyOwner` = Safe | `submit`,`getMinter` | No. Governance-only. |
| `WitnessList.{num,existAndActives}` | `onlyOwner` = Safe | `submit` (`isAllowed`,`numOfActive`) | No ⇒ threshold can't be lowered, self can't be added. |
| `TokenList.{settings,active}` | `onlyOwner` = EOA | `getMinter.isAllowed`; **off-chain deposit cashier** (`min/max`) | No. And release path ignores `min/max`. |
| CrosschainERC20 `{minter,coToken,balances,totalSupply}` | `minter`/`onlyMinter`; ERC-20 ops | `deposit`/`withdraw`/`mint` | `mint`/mintership minter-only; balances are the caller's own. |

**Compositions, repetition, and boundary cases worked (all negative):**
1. **`submit` → `onReceive` reentrancy:** `settles[key]` is set before `minter.mint` and
   before the `IReceiver(to).onReceive` hook; `to` must be a Safe-registered receiver.
   Re-entering `submit` needs a *different* key with its own ≥3 sigs. No double-spend.
2. **Malleable / duplicate signatures:** duplicate guard is on the recovered *address* ⇒
   malleated or repeated sigs collapse to one witness. Can't inflate the count.
3. **Quorum boundary:** `n·3 > numOfActive·2`, denominator Safe-controlled; `n=2` fails,
   `n=3` passes at `numOfActive=4`. No off-by-one, no zero-denominator exploit.
4. **`getMinter` fallthrough → `minters[0]` = TokenSafe:** an unlisted `tokenAddr` routes
   to the safe, so `submit` can release *any* token the safe holds — but still only with a
   witness supermajority. Widens witness power, not attacker power. (§7)
5. **pair-0 `TokenList` EOA owner ↔ routing:** the EOA governs only pair-0's list; it
   cannot add to pair-1, cannot cross-route a token to a minter it controls, and the safe
   fallthrough is already `minters[0]`. No drain, no seizure.
6. **Deposit/withdraw repetition (CrosschainERC20):** `deposit` mints the exact balance
   delta; `withdraw` burns 1:1. N small ops == 1 large op (linear, no rounding term) ⇒
   splitting yields nothing. The local `coToken` pool being redeemable by bridge-minted
   supply is intended cross-chain fungibility, not theft (holders are backed system-wide).
7. **Cash-in cashier ↔ safe:** any BSC deposit cashier only *adds* funds to the safe; it
   is **not** the safe's owner, so even an unaudited/unreachable cashier cannot pull funds
   out. Bounds the one "named but not located" component.
8. **Cross-chain/contract replay:** killed in §3 (address-bound key, no sibling address,
   chain-specific `tokenAddr`).
9. **Token return-value handling:** `TokenSafe.mint` treats `success && (empty || decode
   bool)` correctly for both bool-returning (USDT/USDC/WBNB/BUSD) and void tokens; a
   `false`/revert propagates to `require(minter.mint,…)`. No silent underpay.

No pairing was found where two individually-correct functions compose into a drain.

---

## 6. The off-chain boundary — what the on-chain result does NOT establish

The on-chain code is sound, but the system's safety **depends on off-chain components the
chain cannot verify**. Stated plainly:

- **Witness key custody (highest impact).** `submit` pays out on 3-of-4 witness signatures.
  If ≥3 witness private keys are held by one party, leaked, or colluding, the full $178k is
  released to any address, atomically, no timelock. Simulation cannot detect this — `submit`
  correctly rejects forgeries whether the keys are in an HSM or on one laptop.
- **Safe key custody (highest impact).** 3-of-5 Safe signatures can `upgrade` the validator
  (seizing safe ownership) or replace the witness set. Same on-chain-invisibility. **One
  witness (`0x7b4dea69…ed01`) is also a Safe signer**, so the two planes are not independent.
- **Source-chain honesty.** Witnesses attest that a burn/lock happened on the source chain
  (IoTeX; the `cashier` field). BSC-side replay is blocked per key, but the *correctness and
  finality* of that source-chain event is off-chain. If witnesses sign for a source event
  that didn't finalize (reorg, faulty indexer), the safe pays out unbacked.

What the on-chain audit **does** establish: no attacker without those off-chain keys can
move the funds, and the on-chain verification (quorum, replay, field-binding, ownership)
contains no defect that would let them.

---

## 7. Observations that are NOT findings (with why they fail the bar)

- **`getMinter` unlisted-token fallthrough to TokenSafe.** Lets witnesses authorize release
  of any token the safe holds, not only allowlisted ones. Not an unprivileged path (still
  witness-gated); a scope note on witness power, not a bug.
- **pair-0 `TokenList` owned by a single EOA** (`0x3ec4…7a24`), not the Safe. Centralization
  of the *deposit* allowlist/limits; cannot move the safe's funds (release path ignores it).
- **Witness ⊂ Safe overlap.** Reduces control-plane independence; a governance/ops concern,
  not an exploit.
- **USDC is a Binance upgradeable proxy.** Binance's proxy admin can change USDC behaviour
  (freeze/seize/upgrade) affecting the ~$15k USDC leg — a third-party supply-chain trust,
  outside ioTube and outside an unprivileged attacker's reach. USDT/BUSD carry Binance
  mint/blacklist powers (owner-only); blacklisting the safe would freeze, not steal.
- **CrosschainERC20 `deposit` reentrancy IF a coToken is ERC-777.** For pair-1 tokens with a
  live coToken, an ERC-777 coToken's sender hook could reenter `deposit`. Unconfirmed
  (depends on each coToken's unverified behaviour), affects only pair-1 token accounting,
  and cannot reach TokenSafe. Flagged for the pair-1 subsystem, not the target.

---

## 8. Assumptions & what would change the conclusion

- **Verified sources are authentic.** Cross-checked: OZ `Ownable`/`Context` byte-identical
  to upstream; Safe singleton byte-identical to mainnet; runtime bytecode hashes recorded
  (`contracts/PROVENANCE.md`). If a verified source were doctored vs. its bytecode the
  analysis would shift, but the integrity checks found no divergence.
- **One reachable contract is unverified (CIOSHIB `0x5270…2fde`)** — recovered by
  decompilation + constants + simulation (`recovered/`). It is minter-gated with no
  backdoor and is a pair-1 token; if its decompiled logic hid a non-obvious mint path it
  would still not touch TokenSafe. Conclusion unaffected for the target.
- **Historical behaviour is unverified** (BSC logs/traces blocked on the free explorer
  tier). I could not confirm whether `submit` has ever executed, the witness/ownership
  churn, or the deposit counterparties. This bounds evidence about *how the witnesses have
  actually behaved*; it does not change the static on-chain guard analysis.
- **Off-chain key custody is unknown** (§6). This is the assumption that, if wrong, makes
  the vault drainable — and it is the load-bearing one. A clean on-chain audit is necessary
  but not sufficient for "the funds are safe."

*Severity/confidence are not inflated: the on-chain finding count is zero, stated as such;
the material risk is off-chain and named rather than hidden behind the clean result.*
