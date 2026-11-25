# QCAI Audit — VestCrossV2 (flattened source for the QoreChain dashboard auditor)

## What this is

`VestCrossV2.flattened.sol` in this folder is the **exact deployed source** of
the VestCross v2 vesting contract, flattened into a single file for the QCAI
quantum-security audit dashboard, which accepts pasted source only (no file
upload).

| Item | Value |
|---|---|
| Contract | `VestCrossV2` (`contracts/v2/VestCrossV2.sol`) + `ICrossVm` (`contracts/ICrossVm.sol`) |
| Deployed address (Diana testnet, chain 9800) | `0x64ab1fABEA011CA0395Ad835EC38B590CF76C295` |
| Deploy tx | `0x259e8a9b0dae0be1adaf799d0fd90db7266ef4a523b1db5e7b8af16021fd8a70` |
| Source commit | `74880625a61ef0d29a46f122cfdadd677e2a163d` ("VestCross v2 LIVE on Diana") — the contract sources are unchanged since that commit |
| Payout token (vDEMO) | `0x93B8F1162c7b153A7F5bd9d3341256188C93D796` |
| Regenerate | `npx hardhat flatten contracts/v2/VestCrossV2.sol > flattened/VestCrossV2.flattened.sol` |

The flattened file contains only the deployed contract, its `ICrossVm`
interface, and the OpenZeppelin dependencies it actually uses
(`ReentrancyGuard`, `IERC20`, `SafeERC20` and their transitive interfaces).
It contains **no test code, no mocks** (`MockCrossVmV2` is not imported by the
deployed contract and is not in the file), and **no v1 code** (see "Honest
context" below — v1 was never deployed).

## Verification performed before this file was committed

1. **Section diff (from the pragma line):** the `ICrossVm` section of the
   flattened file is byte-identical to `contracts/ICrossVm.sol` (58/58 lines).
   The `VestCrossV2` section is identical to `contracts/v2/VestCrossV2.sol`
   in all 434 non-blank lines; the only flatten artefacts are the inlined
   imports and two extra blank lines where the import block stood. No code
   character differs.
2. **Bytecode correspondence:** the runtime bytecode compiled from this repo
   source matches the on-chain code at the deployed address byte-for-byte
   except for exactly 64 bytes — the constructor-set `immutable` slots
   (the vDEMO token address, 3 slots; the CrossVM precompile address
   `0x0901`, 2 slots), which are zero placeholders in the compiled artifact.
   The compiler metadata hash embedded in the bytecode also matches, which
   pins the same source content and compiler settings.

## How to run the audit

1. Open https://dashboard.qorechain.io/audit and sign in with the project
   account.
2. Open `VestCrossV2.flattened.sol`, copy its **entire** contents, and paste
   it into the form's **"Contract Source Code"** field (the form has no file
   upload).
3. Set **Blockchain = QoreChain**.
4. Run the audit. The dashboard charges **150 QOR testnet** per run (an
   internal dashboard charge; the on-chain wallet balance does not move).
   Confirm the payment only while it is testnet QOR.
5. Record the score, risk level, quantum-readiness and every finding, then
   download the PDF report.
6. **Two stages:** the dashboard keeps **no audit history**, so stage 2 is a
   second, fresh run pasting the exact same file. Save the two PDFs as
   `docs/QCAI-audit-stage1.pdf` and `docs/QCAI-audit-stage2.pdf`, and triage
   every finding in writing (`docs/QCAI-stage1-triage.md` /
   `docs/QCAI-stage2-triage.md`): false positive / not applicable / accepted
   risk / accepted by design, each with code evidence.

Known dashboard behaviour: a run can fail silently (the panel returns to
"Awaiting Input" with no result and no error). If that happens, stop after
one attempt and report the failure — do not retry in a loop.

## Honest context for the auditor

What the contract does:

- **Cross-VM token vesting.** Vesting schedules live on QoreChain Diana's
  EVM lane. The vested asset is the project's own ERC20, **vDEMO**
  (`0x93B8F1162c7b153A7F5bd9d3341256188C93D796`), held in escrow by the
  contract and paid to beneficiaries on claim.
- **Every claim also journals to the Native lane.** Inside the same
  transaction, a claim calls the CrossVM Bridge precompile (`0x0901`) to
  execute `increase_allowance` on the allowlisted Native CW20 **WDT**
  contract, for the beneficiary's Native address, in exactly the claimed
  amount. The bridge call runs first; if either leg fails, the whole claim
  reverts, so the invariant **ERC20 paid == WDT allowance == claimedAmount**
  holds for every schedule. Live state at preparation time: **410,000 vDEMO
  claimed in total out of 450,000 vDEMO funded**, across 4 schedules and 2
  beneficiaries (see `deployments.v2.verification.json`).
- **The Native leg is an allowance JOURNAL, not a WDT payout.** WDT itself
  never moves; the allowance is a public, verifiable ledger entry in the
  WDT contract. No project material may describe it as a WDT payment.

Why there is no v1 in this audit:

- **VestCross v1 was never deployed.** Its design paid the CW20 WDT itself
  out of a Native escrow, but the entire WDT supply (1,000,000,000 base
  units) sits untouched in the chain team's minter account, no
  faucet/AMM/mint/wrap route to obtain WDT exists, and new CW20
  instantiation is permissioned shut chain-wide. v1 exists only as local
  source + tests; auditing it as a "deployed contract" would be a false
  claim, so it is deliberately excluded.

Design limits to keep in mind when triaging findings:

- `increase_allowance` is used because it is the only WDT-contract action
  that works with a zero WDT balance; the contract never holds or moves WDT.
- The contract validates that the bridge precompile's reply is at least 64
  bytes before trusting it (on a network where the precompile is inactive,
  a call succeeds with empty returndata — the `ok` flag alone proves
  nothing).
- Only governance-allowlisted Native targets are reachable through the
  bridge; a non-allowlisted target reverts the claim by design.
- The payout token is a valueless project test token (vDEMO); this is a
  testnet demonstration, not a mainnet offering.
