# Security policy

## Reporting a vulnerability

Report vulnerabilities privately through
[GitHub private vulnerability reporting](https://github.com/MalteKiefer/apt-repo/security/advisories/new).
Do not open a public issue or pull request for it.

## Supported versions

Only the latest published version of each package.

## Integrity

- Release assets carry a GitHub build provenance attestation:
  `gh attestation verify <file>.deb --repo MalteKiefer/apt-repo`
- The server publishes only packages attested by `release.yml` on `main`.
- The repository is signed on the server. The private key is not on GitHub.
  Fingerprint: `FD44 7A5E B5B1 CA66 2A0C  8CA5 5510 D406 EA92 07F8`
