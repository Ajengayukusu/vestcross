# QCAI Stage 2 Triage — VestCrossV2

- **Run:** 2 Dec 2026, 07:06–07:27 WIB (free daily run; wallet dashboard balance unchanged at 200.965 QOR)
- **Source audited:** `flattened/VestCrossV2.flattened.sol` (1,313 lines / 57,194 bytes, byte-identical with repo), pasted in full in 5 parts (clipboard paste was blocked in the browser session)
- **Report:** `docs/QCAI-audit-stage2.pdf` (generated 12/2/2026, 7:27:15 AM)
- **Result:** Security Score **72/100**, Risk Level **MEDIUM**, Quantum Readiness **HYBRID**, 6 findings
- **Audited code:** `contracts/v2/VestCrossV2.sol` (480 lines)
- **Verdict: 0 real issues — 3 false positive, 1 accepted by design, 1 accepted risk (fail-closed), 1 not applicable. No code changes.**

Note on line numbers: the PDF cites `VestCrossV2.sol:297-309`, `:343-349`, `:362-374`, `:338-349`.
Those do not match the repo file exactly (same mismatch seen on earlier projects — the analyzer
numbers its own flattened view). This triage cites the actual line numbers of
`contracts/v2/VestCrossV2.sol`.

Design fact the triage rests on (honest by design): the Native leg of v2 is an **allowance journal,
not a WDT payout**. Each `claim()` writes `increase_allowance` for the beneficiary's Native address
into the allowlisted CW20 WDT contract; the vested asset itself is the ERC20 `payoutToken` on the
EVM lane. The invariant is `ERC20 paid out == WDT allowance == claimedAmount`, enforced by
atomicity: the bridge call runs first, the ERC20 transfer second, `claimedAmount` is written only
after both legs succeed, and any failure reverts the whole transaction.

Stage 2 vs stage 1 (78/100, 27 Nov): the source did not change — the analyzer produced a different
finding set (6 vs 5 findings; the HIGH and both PQC findings are the same root as stage 1's
findings 1 and 5). Scores are not directly comparable across runs.

---

## 1. HIGH — Missing Quantum-Safe Cryptography Implementation — ACCEPTED BY DESIGN

**PDF claim:** the contract "lacks quantum-safe cryptographic implementations" and "relies on
classical cryptography" (ECDSA/secp256k1, SHA-256).

**Code evidence:** the contract performs **no cryptographic operation at all**. Grep over
`contracts/v2/VestCrossV2.sol` finds no `ecrecover`, no signature verification, no key
encapsulation, no hashing used for authentication — nothing a PQC library could replace. The
contract does two things: call the CrossVM precompile (`crossVm.call`, :328) and transfer an
ERC20 (`payoutToken.safeTransfer`, :337). Claim authorization is `msg.sender == s.beneficiary`
(:312) — the EVM account model, which is a chain-level property no contract can re-implement
with ML-DSA. There is no ECDSA/secp256k1 usage in this contract for the analyzer's claim to
attach to; the only hash-like value in the file is the precompile address constant.

The quantum story of VestCross lives at the chain level, not in this contract: the journal leg
executes on QoreChain's PQC Native lane as a plain CW20 allowance entry (a ledger write, not a
cryptographic operation). Recommending "ML-KEM for key encapsulation and Dilithium for digital
signatures" inside this contract has no target to apply to — there is no key to encapsulate and
no signature to verify here.

**Verdict: accepted by design.** The analyzer is factually right that the contract contains no
PQC, and wrong to treat that as a contract-level defect. Same root as stage 1 finding 1. No
code change.

## 2. MEDIUM — Potential Reentrancy Risk in Cross-VM Call — FALSE POSITIVE

**PDF claim:** "even though it uses ReentrancyGuard, the cross-VM call pattern creates potential
reentrancy risk; the bridge call happens before the ERC20 transfer" (`VestCrossV2.sol:297-309`).

**Code evidence:** `claim()` is `external nonReentrant` (:309-311, OpenZeppelin
`ReentrancyGuard`). The only two external calls in the whole contract are the bridge call to the
fixed precompile address `crossVm` (0x0901, :328) and `payoutToken.safeTransfer(msg.sender,
amount)` (:337). State updates (`s.claimedAmount += amount`, `totalReserved -= amount`, :340-341)
do come after both external calls, which is the ordering the analyzer flags — but reentry is
impossible in practice:

- Any reentrant call into `claim()` reverts on the `nonReentrant` guard.
- The bridge call cannot call back into this EVM contract: it executes a nested Native CW20
  message one-way (EVM → Native). The CW20 contract has no path to invoke EVM functions.
- The ERC20 leg pays `msg.sender` (the beneficiary); even a malicious beneficiary contract
  cannot re-enter `claim()` past the guard.

**Verdict: false positive (mitigated by design).** Same root as stage 1 finding 2. No code change.

## 3. MEDIUM — Integer Overflow in Vesting Calculation — FALSE POSITIVE

**PDF claim:** in `vestedAmountAt`, `(s.totalAmount * (timestamp - start)) /
uint256(s.durationSeconds)` "potentially overflows and loses precision" (`VestCrossV2.sol:343-349`).

**Code evidence:** `vestedAmountAt()` (:377-389) runs under Solidity 0.8.24
(`pragma solidity ^0.8.24`), where arithmetic is **checked by default**: a multiplication
overflow reverts the call instead of wrapping, so no silent overflow can produce a wrong
vested amount. The division is integer division, which truncates — but it truncates
**downward**, i.e. in favour of the contract: the beneficiary can only ever be paid slightly
less than the exact linear fraction, never more. Precision loss of less than one base unit per
claim is rounding, not a vulnerability, and it cannot inflate a payout or drain the escrow.

**Verdict: false positive.** No code change.

## 4. LOW — No PQC Algorithm Selection Mechanism — NOT APPLICABLE

**PDF claim:** the contract "has no mechanism to select or switch between post-quantum
cryptographic algorithms".

**Code evidence:** same root as finding 1 — there is no cryptographic operation in this
contract for a PQC algorithm to be selected for (see finding 1). A modular algorithm-selection
mechanism would select among zero algorithms. The contract's quantum posture is inherited from
the chain it runs on.

**Verdict: not applicable.** No code change.

## 5. MEDIUM — Insufficient Validation of Cross-VM Payload — ACCEPTED RISK (FAIL-CLOSED)

**PDF claim:** `increaseAllowancePayload()` builds the CW20 JSON payload "without validating
its structure or contents", risking a malformed request to the CW20 contract
(`VestCrossV2.sol:362-374`).

**Code evidence:** `increaseAllowancePayload()` (:405-425) builds a **fixed template** — the
string is always exactly
`{"increase_allowance":{"spender":"<spender>","amount":"<amount>"}}`. Only two values are
interpolated: `spender` (a string) and `amount`, rendered by `_toDecimalString()` (:440-457),
which emits digits `0-9` only. The payload structure itself cannot be altered by any input
except through the `spender` string.

The `spender` value is the stored `s.beneficiaryNative`, set exactly once by the schedule's
funder at `createSchedule()` (:243-244, non-empty check). The gap the PDF points at is real
but narrow: there is no `qor1` prefix / bech32 charset check, so a funder could store a
malformed spender string (including one containing a `"` character). Impact is bounded and
fail-closed: a malformed payload makes the CW20 message fail to parse on the Native side, the
bridge call fails, and the whole claim reverts — no allowance is written and no ERC20 moves.
It cannot redirect funds: the ERC20 leg always pays `msg.sender` (the beneficiary), and the
`amount` field is rendered from a `uint256`. Worst case is a stuck schedule, not a loss — the
same class of funder input error as passing a wrong EVM beneficiary address, which no contract
can detect because it cannot know the funder's intent.

**Verdict: valid observation, low impact, accepted risk — the failure mode is fail-closed.**
A `qor1` format check on `beneficiaryNative` at creation (same hardening noted in stage 1
finding 4) would close the surface entirely and remains a reasonable future hardening item.
No code change in this triage.

## 6. LOW — Redundant Storage Access in Vesting Calculation — FALSE POSITIVE

**PDF claim:** `vestedAmountAt()` "accesses the storage schedule twice unnecessarily"
(`VestCrossV2.sol:338-349`).

**Code evidence:** `vestedAmountAt()` (:377-389) calls `_scheduleAt(scheduleId)` exactly **once**
(:381) and reads every field (`s.revoked`, `s.start`, `s.cliffSeconds`, `s.durationSeconds`,
`s.totalAmount`, `s.claimedAmount`) through that single storage reference `s`. There is no
second `_scheduleAt` call and no second schedule load in the function. The wrapper
`vestedAmount()` (:367-372) delegates to `vestedAmountAt()` once, and `claimableAmount()`
(:392-399) loads the schedule once for its own single read. The premise of the finding — a
duplicated storage load — does not match the code.

**Verdict: false positive.** No code change.

---

## Summary

| # | Severity | Finding | Verdict |
|---|----------|---------|---------|
| 1 | HIGH | Missing quantum-safe cryptography | Accepted by design — no crypto ops in contract |
| 2 | MEDIUM | Reentrancy risk in cross-VM call | False positive — `nonReentrant` guard + one-way bridge |
| 3 | MEDIUM | Integer overflow in vesting calculation | False positive — Solidity 0.8.24 checked arithmetic; division rounds down |
| 4 | LOW | No PQC algorithm selection mechanism | Not applicable — nothing to select |
| 5 | MEDIUM | Insufficient validation of cross-VM payload | Accepted risk — fail-closed; malformed spender reverts the claim |
| 6 | LOW | Redundant storage access in vesting calculation | False positive — single `_scheduleAt` load |

**0 real issues. No code changes.** Score 72/100 reflects the analyzer's quantum-safety penalty
(findings 1 and 4 are the same root counted twice) plus the MEDIUMs triaged above — not defects
in the vesting logic, the atomicity invariant, or the allowance-journal design.
