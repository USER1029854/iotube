# Off-chain components in the trust path

A destination-side bridge contract cannot, from its own code, prove that the source-chain
event it is paying out for really happened. ioTube closes that gap with an **off-chain
witness network**. These components have no bytecode to read and no address to simulate,
so they are named here with the decision each controls, the failure mode, and the on-chain
evidence that does and does not exist.

## Component A — the witness network (the signers behind `WitnessList`)
- **What it is:** an off-chain set of processes holding the 4 witness private keys
  (`0x1eaf…`, `0x7b4d…`, `0xd320…`, `0x274e…`). They watch the source chain and produce
  ECDSA signatures over `generateKey(cashier, token, index, from, to, amount, payload)`.
- **Decision it controls:** *whether a cross-chain transfer is real.* `submit()` pays out
  the safe's funds on **3 of 4** such signatures. There is no other check that the
  source-chain deposit/burn occurred — the witnesses' signatures **are** the proof.
- **Failure modes:**
  - **Key compromise / collusion:** any **3** of the 4 witness keys can release the full
    $178k to any address, for any held token, with no time-lock and no second gate. This
    is the single highest-impact off-chain assumption.
  - **Faulty observation:** if the witnesses' view of the source chain is wrong (reorg,
    indexer bug, a source cashier they misread), they can sign a payout with no real
    backing deposit. The destination contract cannot detect this.
  - **Liveness:** if fewer than 3 witnesses sign, legitimate withdrawals stall (funds are
    safe but frozen). The Safe can rewrite the witness set to restore liveness — which is
    also a censorship/seizure lever (see Component B).

## Component B — the Gnosis Safe operators (governance)
- **What it is:** the 5 human signers of the 3-of-5 Safe `0x39d5…44b6`.
- **Decision it controls:** the *rules* of the bridge. With 3 signatures they can
  `pause` the validator, `upgrade` it (moving safe ownership to an arbitrary contract),
  `addPair`, and **replace the entire witness set** on `WitnessList`. Governance is
  therefore strictly more powerful than the witnesses: it can appoint witnesses it
  controls and then release funds.
- **Failure mode:** compromise/collusion of 3 of 5 Safe keys ⇒ total control of the
  bridge and its reserves. Note the **overlap**: `0x7b4dea69…ed01` is both a Safe signer
  and an active witness, shrinking the independence between Components A and B.

## Component C — the source-chain cashier (what witnesses attest to)
- **What it is:** the `cashier` argument in every `submit` receipt is a **source-chain**
  contract (ioTube's home chain is **IoTeX**; the reachable IoTeX EVM RPC is
  `https://babel-api.mainnet.iotex.io`). Users burn/lock there to trigger a BSC release.
- **Why it matters:** the whole bridge reduces to "does the BSC payout correspond to a
  real, final, not-yet-claimed source-chain event?" That correspondence lives in the
  witnesses' logic and the source cashier — not in any BSC contract in this repo. Per-key
  replay is prevented on BSC (`settles[key]`), but *source-chain finality and
  correctness* are outside the destination code.

## Evidence gathered vs. evidence unavailable
- **Available & recorded:** the current witness set and threshold (3-of-4); the governance
  set and threshold (3-of-5); the signer/witness overlap; the live pause state (false);
  the exact message witnesses sign (`generateKey` preimage, from verified source).
- **Not available on this tier:** BSC historical logs/traces (`Settled`, `ReceiverAdded`,
  `OwnershipTransferred`, token transfers in/out of the safe) require a paid explorer plan
  — the free Etherscan V2 tier returns *"Free API access is not supported for this chain"*
  for the `logs`/`account`/`getcontractcreation` modules on BSC, and public BSC RPCs cap
  or archive-gate `eth_getLogs`. Consequently the following could **not** be evidenced and
  are listed in [UNRESOLVED](../UNRESOLVED.md): whether this validator has ever executed a
  release; the deposit counterparties that funded the safe (i.e. the BSC cash-in cashier
  address); and the historical witness/ownership churn. These bound how much of the
  witnesses' *actual behaviour* (vs. their current configuration) could be checked.
