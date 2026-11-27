# QCAI Stage 1 Triage — VestCrossV2

- **Run:** 27 Nov 2026, 09:23–09:30 WIB (paid run, 150 QOR; wallet 151.01 → 0.965 QOR)
- **Source audited:** `flattened/VestCrossV2.flattened.sol` (1,313 lines / 57,194 bytes, byte-identical with repo), pasted in full
- **Report:** `docs/QCAI-audit-stage1.pdf` (generated 11/27/2026, 9:30:38 AM)
- **Result:** Security Score **78/100**, Risk Level **MEDIUM**, Quantum Readiness **CLASSICAL-ONLY**, 5 findings
- **Audited code:** `contracts/v2/VestCrossV2.sol` (480 lines)
- **Verdict: 0 real issues — 2 false positive, 1 accepted by design, 1 valid but low (accepted), 1 not applicable. No code changes.**

Note on line numbers: the PDF cites `VestCrossV2.sol:298-305`, `:341-351`, `:201-202`. Those do not
match the repo file exactly (same mismatch seen on earlier projects — the analyzer numbers its own
flattened view). This triage cites the actual line numbers of `contracts/v2/VestCrossV2.sol`.

Design fact the triage rests on (honest by design): the Native leg of v2 is an **allowance journal,
not a WDT payout**. Each `claim()` writes `increase_allowance` for the beneficiary's Native address
into the allowlisted CW20 WDT contract; the vested asset itself is the ERC20 `payoutToken` on the
EVM lane. The invariant is `ERC20 paid out == WDT allowance == claimedAmount`, enforced by
atomicity: the bridge call runs first, the ERC20 transfer second, `claimedAmount` is written only
after both legs succeed, and any failure reverts the whole transaction.

---

## 1. HIGH — No Quantum-Safe Cryptography Implementation — ACCEPTED BY DESIGN

**PDF claim:** the contract "lacks quantum-safe cryptographic implementations" and "relies on
classical cryptography".

**Code evidence:** the contract performs **no cryptographic operation at all**. Grep over
`contracts/v2/VestCrossV2.sol` finds no `ecrecover`, no signature verification, no key
encapsulation, no hashing used for authentication — nothing a PQC library could replace. The
contract does two things: call the CrossVM precompile (`crossVm.call`, :328) and transfer an
ERC20 (`payoutToken.safeTransfer`, :337). Claim authorization is `msg.sender == s.beneficiary`
(:312) — the EVM account model, which is a chain-level property no contract can re-implement
with ML-DSA.

The quantum story of VestCross lives at the chain level, not in this contract: the journal leg
executes on QoreChain's PQC Native lane as a plain CW20 allowance entry (a ledger write, not a
cryptographic operation). Recommending "ML-KEM for key encapsulation and Dilithium for digital
signatures" inside this contract has no target to apply to — there is no key to encapsulate and
no signature to verify here.

**Verdict: accepted by design.** The analyzer is factually right that the contract contains no
PQC, and wrong to treat that as a contract-level defect. No code change.

## 2. MEDIUM — Potential Reentrancy Risk in Cross-VM Call — FALSE POSITIVE

**PDF claim:** "Add additional checks to ensure the cross-VM call state is properly managed and
consider implementing a more robust reentrancy protection mechanism" (`VestCrossV2.sol:298-305`).

**Code evidence:** `claim()` is already guarded — `external nonReentrant` (:309-311, OpenZeppelin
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

The "more robust reentrancy protection mechanism" the PDF asks for already exists — it is the
guard on the function signature.

**Verdict: false positive (mitigated by design).** No code change.

## 3. MEDIUM — Insufficient Validation of Cross-VM Payload — FALSE POSITIVE

**PDF claim:** "Add validation checks for the constructed payload to ensure it conforms to
expected CW20 specification before sending to the cross-VM bridge"
(`VestCrossV2.sol:341-351`).

**Code evidence:** `increaseAllowancePayload()` (:405-425) builds a **fixed template** — the
string is always exactly
`{"increase_allowance":{"spender":"<spender>","amount":"<amount>"}}`. Only two values are
interpolated: `spender` (a string) and `amount`, rendered by `_toDecimalString()` (:442-460),
which emits digits `0-9` only. The payload structure itself cannot be altered by any input
except through the `spender` string.

The only injection vector is therefore a `spender` containing a `"` character. That string is
set exactly once, by the schedule's funder, at `createSchedule()` (:243-244, non-empty check),
and can only ever be consumed by that schedule's beneficiary calling `claim()`. Worst case for
a malformed spender: the CW20 message fails to parse on the Native side, the bridge call
fails, and the whole claim reverts — no allowance is written and no ERC20 moves. It cannot
redirect funds: the ERC20 leg always pays `msg.sender` (the beneficiary), and the `amount`
field is rendered from a `uint256` after the spender in the template.

**Verdict: false positive as a vulnerability.** A bech32 charset/prefix check on
`beneficiaryNative` at creation (see finding 4) would close the injection surface entirely and
is noted as hardening, but the missing check cannot lose or redirect funds. No code change.

## 4. LOW — Missing Input Validation for Beneficiary Native Address — VALID, LOW SEVERITY, ACCEPTED

**PDF claim:** "Implement validation for the beneficiaryNative address format to ensure it
follows the expected qor1 address structure" (`VestCrossV2.sol:201-202`).

**Code evidence:** correct — `createSchedule()` checks only that the string is non-empty
(:243-244, `revert InvalidBeneficiaryNative()`), and `setEscrowNativeAddress()` does the same
(:203-206). There is no `qor1` prefix, length, or bech32 charset check.

**Impact is bounded:** an unparseable address makes the Native CW20 call fail, so the claim
reverts and nothing is lost — the failure mode is a stuck schedule, not a loss. A
valid-format-but-wrong address is a funder input error, the same class as passing a wrong EVM
beneficiary address, which no contract can detect because it cannot know the funder's intent.
And the journal is only a ledger entry: the actual payout is the ERC20 leg to `msg.sender`,
so a wrong journal spender cannot divert the vested tokens.

**Verdict: valid observation, low severity, accepted.** A `qor1` format check is a reasonable
hardening item for a future revision; it is not a vulnerability as the code stands. No code
change in this triage.

## 5. INFO — No Post-Quantum Cryptographic Libraries Used — NOT APPLICABLE

**PDF claim:** "Consider integrating quantum-safe cryptographic libraries or protocols for
future-proofing the contract."

**Code evidence:** same root as finding 1 — there is no cryptographic operation in this
contract for a PQC library to protect (see finding 1). Importing an ML-KEM/ML-DSA library
would be dead code: no key exchange, no signatures, no encrypted data. The contract's
quantum posture is inherited from the chain it runs on.

**Verdict: not applicable (false positive).** No code change.

---

## Summary

| # | Severity | Finding | Verdict |
|---|----------|---------|---------|
| 1 | HIGH | No quantum-safe cryptography | Accepted by design — no crypto ops in contract |
| 2 | MEDIUM | Reentrancy risk in cross-VM call | False positive — `nonReentrant` guard + one-way bridge |
| 3 | MEDIUM | Insufficient validation of cross-VM payload | False positive — fixed template; malformed spender fails safe |
| 4 | LOW | Missing validation for beneficiary Native address | Valid, low severity, accepted — bounded impact |
| 5 | INFO | No post-quantum libraries used | Not applicable — nothing to protect |

**0 real issues. No code changes.** Score 78/100 reflects the analyzer's quantum-safety
penalty (findings 1 and 5 are the same root counted twice) plus the two MEDIUMs triaged above
as false positives — not defects in the vesting logic, the atomicity invariant, or the
allowance-journal design.
