# Test Plan — Academic Certificate Verification

Run all tests in Remix VM with fictional data only.

| ID | Test | Expected result | Actual result | Status |
|---|---|---|---|---|
| T01 | Register a non-zero 32-byte SHA-256 digest | Success; registration event emitted | User confirmed the registration transaction succeeded in Remix VM. | Passed |
| T02 | Verify the registered digest | valid = true; issuer and timestamp returned | User confirmed the registered digest returned the expected valid result. | Passed |
| T03 | Verify an unknown digest | valid = false; zero issuer and timestamp | User confirmed the unknown digest returned false. The remaining returned values were not separately recorded. | Passed (validity check) |
| T04 | Register bytes32(0) | Reverts: Hash cannot be empty | Not yet tested. | Not run |
| T05 | Register the same digest twice | Second call reverts: Certificate already registered | Not yet tested. | Not run |
| T06 | Revoke using a different VM account | Reverts: Only issuer can revoke | Not yet tested. | Not run |
| T07 | Revoke using the original issuer account | Success; revocation event emitted | User confirmed the revocation transaction succeeded in Remix VM. | Passed |
| T08 | Verify after revocation | valid = false; revoked = true | User confirmed the verification after revocation worked and showed the expected invalid/revoked status. | Passed |
| T09 | Revoke the same digest again | Reverts: Certificate already revoked | Not yet tested. | Not run |

## SHA-256 input check
Generate a SHA-256 digest from fictional sample text outside the contract. Confirm it contains 64 hexadecimal characters (32 bytes), then prefix it with 0x before entering it as bytes32 in Remix.

## Evidence to capture
- Successful compilation.
- Successful registration and event.
- Verification of a registered digest.
- Verification of an unknown digest.
- Successful issuer revocation and final verification.
- Rejected duplicate registration, zero digest, unauthorized revocation, and second revocation (once tested).

Screenshots have not yet been saved. Capture them in Remix and add them to the project documentation when available. Only mark tests as passed after observing the corresponding result.
