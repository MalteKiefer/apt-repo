# Changelog

## Unreleased

### Security

- Daily transfer limit of 20 GB per address, read-only methods and cache headers on the repository site.

### Upgrade notes

- **Breaking:** Ubuntu is no longer supported or tested. Only Debian is.

### Added

- `coffer` 1.0.0, taken over from upstream. Needs Debian 13 or newer.
- `clashmi`, `crossdesk`, `deskflow`, `helix`, `karing` and `tolaria`, whose .deb versions differ from their release tags. `kiefer-repo` 1.3.0 keeps Debian's `deskflow`.
- 141 packages that repackage the upstream .deb of their GitHub releases. Those that Debian also ships are pinned low (`kiefer-repo` 1.2.0): Debian's version wins unless a version is requested.
- `appflowy`, `balena-etcher`, `bat`, `beszel-agent`, `code-server`, `fd`, `fzf`, `gopeed`, `hugo`, `minikube`, `pandoc`, `readest`, `ripgrep`, `siyuan`, `sniffnet`, `upscayl`, `zoxide`.
- `kiefer-repo` 1.1.0 keeps Debian's version of software Debian also ships until you ask for the newer one.
- `affine`, `aw-tauri`, `bitwarden`, `dbgate`, `feishin`, `headlamp`, `jan`, `joplin`, `legcord`, `mailspring`, `mockoon`, `open-webui`, `pulsar`, `quarto`, `simplenote`, `simplex`, `sparrowwallet`, `tidal-hifi`, `trilium`.
- `cinny`, `dive`, `espanso`, `grpcurl`, `headscale`, `k9s`, `lan-mouse`, `lapce`, `neo-htop`, `opendeck`, `rocketchat`, `switch-hosts`, `tabularis`, `watchexec-cli`, `windscribe`.

- `rustdesk`, taken over from upstream, and `jdownloader`, a launcher that fetches the program from its vendor.
- `filen`, `localsend`, `draw.io`, `ente` (Ente Photos), `proton-pass` and `protonmail-bridge`, taken over from upstream; missing dependencies are added to `draw.io`, `ente`, `filen` and `protonmail-bridge`.
- `zen-browser` 1.28b for amd64 and arm64.
- `kiefer-repo` 1.0.0: APT source, signing key and unattended-upgrades origin.
- Release workflow with build provenance, and the server side publish timer.
- Update check that opens, tests and merges version updates.

### Changed

- The install test uses a fresh container for every package. 14 packages declare the libraries upstream left out, from their next version on.
- CI splits installs and arm64 builds into four parts.
- The server publishes one package at a time and reads every release.
- One CI install job per Debian release and one release job per package.
- The server accepts packages up to 2 GB and can use a separate volume.
- The update check follows new and expired Ubuntu LTS releases.
- Install tests on Debian oldstable, stable, testing, unstable and Ubuntu 22.04, 24.04, 26.04.
- Only changed packages are built, one release per package version.
- The server downloads only packages that are not published yet.

### Fixed

- The update check could not merge its own pull requests: their checks waited for an approval. It needs the new secret `PR_TOKEN`.
- The server publishes packages whose name has capital letters (`appflowy`).
- The scheduled update check failed for 39 packages: it ran their version scripts from the wrong directory.
- The server publishes packages whose `Source` field holds a URL, and one refused package no longer blocks the others.
- The server publishes every architecture of a package, not only the first.
