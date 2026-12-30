# Academic Certificate Verification System

A Solidity prototype that verifies academic certificates using a SHA-256 document digest. The blockchain stores only the digest and minimal verification metadata, never the certificate file or student personal information.

## Features
- Register a unique, non-zero SHA-256 digest.
- Verify whether a digest is registered and active.
- Return the issuing address and registration timestamp.
- Allow only the original issuer to revoke a certificate.
- Emit registration and revocation events.

## Technology and safe testing
- Solidity 0.8.20+
- Remix IDE
- Remix JavaScript VM (local simulation only)

**Safety:** use fictional certificate data and Remix VM only. Do not connect a real wallet, deploy to a public network, use cryptocurrency, or put real student information on-chain.

## Run in Remix
1. Open https://remix.ethereum.org.
2. Create AcademicCertificateVerification.sol and paste the contract from contracts/AcademicCertificateVerification.sol.
3. Select Solidity compiler 0.8.20 or later and compile.
4. In Deploy & Run Transactions, select Remix VM and deploy.
5. Generate a SHA-256 digest off-chain from fictional text, for example: Fictional Student A | Diploma | 2026.
6. Enter the 64 hexadecimal characters as bytes32, prefixed with 0x.
7. Register the digest, then verify the same digest. It should be valid.
8. Try registering it again; the duplicate should be rejected.
9. Switch to another VM account and try revoking it; the call should be rejected.
10. Switch back to the issuing account, revoke it, then verify again. It should be invalid and marked revoked.

## Limitations
This is an educational proof of concept. It checks whether a submitted digest matches a record entered by an issuer; it does not independently prove that a certificate was genuinely awarded. A production system would need trusted issuer onboarding, governance, key management, privacy review, and secure document-hashing procedures.
