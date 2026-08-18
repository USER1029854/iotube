# Integrity checks — are the shared building blocks what they claim to be?

Each check compares deployed code against **real upstream**, not a copy shipped with the
project, so a doctored baseline can't hide.

## 1. OpenZeppelin inside the validator — **byte-identical** ✔
`TransferValidatorWithPayload` inlines OZ `Context` and `Ownable` (its entire access
control). Extracted and compared, whitespace-normalised, against OpenZeppelin's GitHub
source:

| Component | Upstream | Result |
|---|---|---|
| `Context` | `openzeppelin-contracts v5.0.1` `utils/Context.sol` | **identical** (sha256 of code tokens matches) |
| `Ownable` | `openzeppelin-contracts v5.0.0` `access/Ownable.sol` | **identical** (sha256 of code tokens matches) |

No modification to the owner check, the `onlyOwner` modifier, or `transferOwnership`.
The runtime revert selector `0x118cdaa7` (`OwnableUnauthorizedAccount`) observed in
simulation confirms this OZ path is the one actually deployed.

## 2. Gnosis Safe singleton — **byte-identical to Ethereum mainnet** ✔ (strongest check)
The validator's owner is a Safe proxy delegatecalling `0x29fcb43b…c762`.

- Proxy storage slot 0 (singleton pointer) = `0x29fcb43b46531bca003ddc8fcb67ffe91900c762`.
- That is the canonical, deterministically-deployed **Safe v1.4.1 `SafeL2`** address.
- **Cross-chain bytecode equality:** the runtime code at that address on **BSC** and on
  **Ethereum mainnet** are byte-identical:
  `keccak256(runtime) = 0xb1f926978a0f44a2c0ec8fe822418ae969bd8c3f18d61e5103100339894f81ff`
  (24,421 bytes) on both chains. An altered/backdoored singleton would diverge here.
- `VERSION()` returns `1.4.1`, matching the solc-0.7.6 verified `SafeL2` source.

## 3. TokenList code reuse — **byte-identical** ✔
pair[0] target `TokenList` (`0x0d79…3b34`) and pair[1] `TokenList` (`0xa6ae…1ee3`) have
the same runtime `keccak256 = 0xb4b4dd93efdc849c7270d7c0d54c074eb60e4926635e4b7c850c6ba0f8935d29`.
Same audited code, different data.

## 4. pair[1] wrapped-token bytecode clusters (context)
The three `CrosschainERC20` (solc 0.7.6) instances `0x049d…`, `0x2aaf…`, `0x7e54…` are
byte-identical (`keccak` prefix `dc32d1385b039a90…`). The **unverified** `0x5270…2fde`
is **not** byte-identical to any verified sibling (checked against all 8 candidate
CrosschainERC20/V2 instances) — so the "verified elsewhere" shortcut does **not** unlock
it, and it was recovered by decompilation instead (see [`../recovered/`](../recovered/)).

## 5. Custodied tokens — canonical addresses (provenance)
The safe holds the well-known canonical BSC tokens; these are the live token contracts
themselves (nothing to doctor), recorded for provenance:
- WBNB `0xbb4CdB9CBd36B01bD1cBaEBF2De08d9173bc095c` (immutable, canonical WBNB)
- USDT `0x55d398326f99059fF775485246999027B3197955` (Binance-Peg, owner-controlled)
- BUSD `0xe9e7cea3dedca5984780bafc599bd69add087d56` (Binance-Peg)
- USDC `0x8AC76a51cc950d9822D68b83fE1Ad97B32Cd580d` — **upgradeable proxy**; Binance's
  proxy admin can change USDC's implementation. This is a supply-chain dependency for
  anything custodying USDC and is flagged in [UNRESOLVED](../UNRESOLVED.md).

Full runtime hashes for every node: [`../contracts/PROVENANCE.md`](../contracts/PROVENANCE.md).
