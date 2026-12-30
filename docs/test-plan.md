# Test Plan — Academic Certificate Verification

Run all tests in Remix JavaScript VM with fictional data only.

| ID | Test | Expected result |
|---|---|---|
| T01 | Register a non-zero 32-byte SHA-256 digest | Success; registration event emitted |
| T02 | Verify the registered digest | valid = true; issuer and timestamp returned |
| T03 | Verify an unknown digest | valid = false; zero issuer and timestamp |
| T04 | Register bytes32(0) | Reverts: Hash cannot be empty |
| T05 | Register the same digest twice | Second call reverts: Certificate already registered |
| T06 | Revoke using a different VM account | Reverts: Only issuer can revoke |
| T07 | Revoke using the original issuer account | Success; revocation event emitted |
| T08 | Verify after revocation | valid = false; revoked = true |
| T09 | Revoke the same digest again | Reverts: Certificate already revoked |

## SHA-256 input check
Generate a SHA-256 digest from fictional sample text outside the contract. Confirm it contains 64 hexadecimal characters (32 bytes), then prefix it with 0x before entering it as bytes32 in Remix.

## Evidence to capture
- Successful compilation.
- Successful registration and event.
- Verification of a registered digest.
- Verification of an unknown digest.
- Rejected duplicate registration.
- Rejected revocation from a non-issuer account.
- Successful issuer revocation and final verification.

Record actual outcomes and screenshots after running the tests. Do not mark tests as passed before execution.
