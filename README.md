# ioTube (BSC) — TokenSafe custody vault: audit source repository

Defensive-security evidence pack for a single target and everything that bears on its
security, assembled so an auditor can read or compile the whole trust graph without
returning to a block explorer.

- **Chain:** BNB Smart Chain (chainid **56**)
- **Target:** `TokenSafe` — `0xFBe9A4138AFDF1fA639a8c2818a0C4513fc4CE4B`
- **Sibling handed with the target:** `TokenList` — `0x0d793F4D4287265B9bdA86b7a4083193E8743b34`
- **What the target is:** the ioTube bridge's **custody vault** on BSC. It holds the
  reserves that back ioTube-bridged assets and releases them when the bridge validator
  approves a cross-chain transfer.
- **Value at risk (live, on-chain):** **≈ $178k**
  - USDC `15,202.032897…` · USDT `98,219.519518…` · WBNB `108.103765…` · BUSD `0`

> **Bottom line for the auditor:** every contract in the target's trust graph — in
> both directions — is present in this repo as **verified Solidity**, except one
> unverified sibling token which is included as **decompilation + extracted constants +
> simulation** under [`recovered/`](recovered/). Nothing in the graph is left as an
> opaque blob. The security of the $178k reduces to three authorities, all mapped
> below: the **validator contract**, the **3-of-4 witness set**, and the **3-of-5
> Gnosis Safe** that governs both.

---

## How to read this repo

| Path | What's there |
|---|---|
| [`contracts/target/`](contracts/target/) | The target `TokenSafe` and its sibling `TokenList` |
| [`contracts/validator/`](contracts/validator/) | `TransferValidatorWithPayload` — the contract that owns and can drain the safe |
| [`contracts/witness/`](contracts/witness/) | `WitnessList` — the trusted-signer registry the validator checks |
| [`contracts/authority/`](contracts/authority/) | The Gnosis Safe (proxy + canonical v1.4.1 singleton) that governs the validator and witness list |
| [`contracts/pair1/`](contracts/pair1/) | Sibling subsystem the shared validator also controls (`MinterPool` + its `TokenList`) |
| [`contracts/pair1_tokens/`](contracts/pair1_tokens/) | The 10 **verified** wrapped tokens minted by `MinterPool` |
| [`contracts/tokens/`](contracts/tokens/) | The ERC-20s the safe custodies (USDC/USDT/WBNB/BUSD) + USDC implementation |
| [`recovered/`](recovered/) | The **one unverified** contract (CIOSHIB), recovered: decompilation, constants, simulation |
| [`contracts/PROVENANCE.md`](contracts/PROVENANCE.md) | File → address → verified? → runtime bytecode hash, for every contract |
| [`docs/authority-state.md`](docs/authority-state.md) | **Who holds power right now** — owners, threshold, witnesses, pause, balances |
| [`docs/configuration-state.md`](docs/configuration-state.md) | **Live parameters** — allowlists, min/max, pairs, decimals, routing |
| [`docs/integrity.md`](docs/integrity.md) | Byte-identity checks vs. real upstream (OpenZeppelin, Safe) |
| [`docs/offchain-components.md`](docs/offchain-components.md) | The off-chain witness network in the trust path, and evidence limits |
| [`UNRESOLVED.md`](UNRESOLVED.md) | **What remains genuinely unresolved**, each with what it might hide |
| [`docs/SECURITY-AUDIT.md`](docs/SECURITY-AUDIT.md) | **Security audit** — full entry-point enumeration, state-dependency/composition analysis, verdict |
| [`docs/addresses.json`](docs/addresses.json) | Machine-readable node list |

---

## The target in one screen

`TokenSafe` ([`contracts/target/TokenSafe.sol`](contracts/target/TokenSafe.sol)) is
tiny. Its entire privileged surface is one function:

```solidity
function mint(address _token, address _to, uint256 _amount) public onlyOwner returns (bool) {
    (bool success, bytes memory data) = _token.call(abi.encodeWithSelector(0xa9059cbb, _to, _amount));
    return success && (data.length == 0 || abi.decode(data, (bool)));
}
```

Despite the name `mint`, this is a **`transfer`**: the owner can move **any amount of
any token the safe holds to any address**. The safe has no other state-changing
function — in particular **no `approve`**, so it can never grant a standing ERC-20
allowance (that drain vector is structurally closed). Therefore the safe's security is
**exactly the security of its `owner`**, plus anyone who can seize that ownership.

`owner()` = **`0x95c6…794a` = `TransferValidatorWithPayload`** (a contract).

---

## Trust graph (both directions)

```mermaid
graph TD
    subgraph HELD["ERC-20s custodied"]
      USDC["USDC 15.2k, upgradeable proxy"]
      USDT["USDT 98.2k"]
      WBNB["WBNB 108.1"]
      BUSD["BUSD 0"]
    end

    SAFE["TokenSafe TARGET<br/>0xFBe9...CE4B<br/>holds approx 178k USD"]
    SAFE -->|transfers| USDC & USDT & WBNB & BUSD

    VAL["TransferValidatorWithPayload<br/>0x95c6...794a"]
    VAL -->|owns, can drain via mint| SAFE
    VAL -->|owns| MP["MinterPool 0xf72c...29be<br/>pair 1 minter"]
    VAL -->|checks 3 of 4 signatures| WL["WitnessList 0x8119...ee3f"]
    VAL -->|getMinter routing| TL0["TokenList 0x0d79...3b34<br/>pair 0, target sibling"]
    VAL -->|getMinter routing| TL1["TokenList 0xa6ae...1ee3<br/>pair 1"]

    SAFEMS["Gnosis Safe 3 of 5<br/>0x39d5...44b6<br/>SafeL2 v1.4.1"]
    SAFEMS -->|owns: pause, upgrade, addPair| VAL
    SAFEMS -->|owns: add or remove witnesses| WL

    W["4 witness EOAs<br/>3 of 4 releases funds"]
    W -.signs release messages.-> VAL

    OFF["OFF-CHAIN witness network<br/>observes source chain IoTeX"]
    OFF -.decides what to sign.-> W

    EOA0["EOA 0x3ec4...7a24"] -->|owns config| TL0
    MP -->|mints| PT["11 wrapped tokens<br/>1 unverified, see recovered/"]
```

### Direction 1 — what the target leans on (downstream)
`TokenSafe` calls `transfer` on the four ERC-20s it holds. Those tokens are the
canonical Binance-Peg / WBNB contracts (see [`contracts/tokens/`](contracts/tokens/)
and [`docs/integrity.md`](docs/integrity.md)). One caveat: **USDC is a Binance
upgradeable proxy** — its behavior can be changed by Binance's proxy admin. That is
outside ioTube's control and noted in [`UNRESOLVED.md`](UNRESOLVED.md). The safe reads
no oracle, holds no configuration, and delegatecalls to nothing.

### Direction 2 — what holds power over the target (upstream) — **this is where the risk is**

1. **`TransferValidatorWithPayload` (`0x95c6…794a`)** — *owner of the safe.*
   - `submit(cashier, token, index, from, to, amount, signatures, payload)` releases
     funds from the safe. It recovers signers from `signatures`, requires each to be in
     `WitnessList`, and requires **`n·3 > activeWitnesses·2`** — i.e. a **> 2/3
     supermajority**. With 4 active witnesses today, **3 valid signatures drain the safe**
     to any recipient, for any token the safe holds. Replay is blocked per key.
   - `getMinter(token)` routes a token to the first allowlist that contains it, else
     defaults to `minters[0]` = **TokenSafe**. So a signed release for *any* token not
     in either list still pays out of TokenSafe.
   - `onlyOwner`: `pause`, `unpause`, `addPair`, `addReceiver`, `removeReceiver`,
     `upgrade`. **`upgrade(newValidator)` transfers ownership of the safe (and
     MinterPool) to an arbitrary address** — a full custody handover controlled by the
     validator's owner.
2. **`WitnessList` (`0x8119…ee3f`)** — *the trusted-signer set.* 4 active witnesses;
   3 of them can authorize any release. Owned by the Gnosis Safe.
3. **Gnosis Safe 3-of-5 (`0x39d5…44b6`)** — *governs both of the above.* It owns the
   validator (so it can `pause`/`upgrade`/`addPair`) **and** owns the WitnessList (so it
   can rewrite the signer set). Any 3 of its 5 signer keys ultimately control the safe.
   The proxy delegatecalls the **canonical Safe v1.4.1 L2 singleton** (byte-identical to
   Ethereum mainnet — see [`docs/integrity.md`](docs/integrity.md)).

**Concentration note:** witness `0x7b4dea69…ed01` is simultaneously one of the 5 Gnosis
Safe signers. See [`docs/authority-state.md`](docs/authority-state.md).

### Off-chain in the trust path
The 4 witnesses are an **off-chain network** that watches the *source* chain (IoTeX,
identified by the `cashier` argument of a release) and signs BSC release messages. Their
honesty and their correct reading of source-chain events are load-bearing and are not
checkable from the destination contract's code. This is documented, with the evidence
that is and isn't available, in [`docs/offchain-components.md`](docs/offchain-components.md).

---

## Scope decisions (so the map size is legible)
- **pair[1]** (`MinterPool` + its `TokenList` + 11 wrapped tokens) is a **sibling**
  subsystem, not part of the safe's custody path. It is in the repo because the *same*
  validator and Safe control it (shared-authority blast radius), but the safe's $178k
  cannot be drained *through* pair[1]. It is a lower priority for this target.
- The **11 wrapped tokens** are saved in full. Ten are verified; the one unverified one
  (**CIOSHIB**) is fully recovered under [`recovered/`](recovered/) — it is a mint/burn
  representation whose only authority is `minter = MinterPool`, with no backdoor and no
  hardcoded secret.

_Method note: verified sources via Etherscan V2 (BscScan); live state via public BSC RPC
`eth_call`/`eth_getStorageAt`; decompilation via heimdall-rs v0.9.2; upstream integrity
diffs against OpenZeppelin and Safe from their GitHub source. Sanitized reproduction
scripts (no API keys embedded) are in [`tools/`](tools/)._
