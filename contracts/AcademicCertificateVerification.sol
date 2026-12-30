// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AcademicCertificateVerification {
    struct Certificate {
        address issuer;
        uint256 issuedAt;
        bool revoked;
        bool exists;
    }

    mapping(bytes32 => Certificate) private certificates;

    event CertificateRegistered(bytes32 indexed certificateHash, address indexed issuer, uint256 issuedAt);
    event CertificateRevoked(bytes32 indexed certificateHash, address indexed issuer);

    function registerCertificate(bytes32 certificateHash) external {
        require(certificateHash != bytes32(0), "Hash cannot be empty");
        require(!certificates[certificateHash].exists, "Certificate already registered");
        certificates[certificateHash] = Certificate(msg.sender, block.timestamp, false, true);
        emit CertificateRegistered(certificateHash, msg.sender, block.timestamp);
    }

    function verifyCertificate(bytes32 certificateHash)
        external view
        returns (bool valid, address issuer, uint256 issuedAt, bool revoked)
    {
        Certificate memory certificate = certificates[certificateHash];
        if (!certificate.exists) return (false, address(0), 0, false);
        return (!certificate.revoked, certificate.issuer, certificate.issuedAt, certificate.revoked);
    }

    function revokeCertificate(bytes32 certificateHash) external {
        Certificate storage certificate = certificates[certificateHash];
        require(certificate.exists, "Certificate not found");
        require(certificate.issuer == msg.sender, "Only issuer can revoke");
        require(!certificate.revoked, "Certificate already revoked");
        certificate.revoked = true;
        emit CertificateRevoked(certificateHash, msg.sender);
    }
}