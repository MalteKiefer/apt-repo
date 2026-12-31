# apt-repo

[![CI](https://github.com/MalteKiefer/apt-repo/actions/workflows/ci.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/ci.yml)
[![Release](https://github.com/MalteKiefer/apt-repo/actions/workflows/release.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/release.yml)
[![Update check](https://github.com/MalteKiefer/apt-repo/actions/workflows/update-check.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/update-check.yml)
[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/MalteKiefer/apt-repo/badge)](https://securityscorecards.dev/viewer/?uri=github.com/MalteKiefer/apt-repo)

Signed APT repository at `https://repo.kiefer-networks.de/apt`, suite `stable`,
for Debian and Ubuntu (amd64, arm64).

One suite serves all releases. CI installs the packages (amd64) on:

| Distribution | Releases |
|---|---|
| Debian | oldstable, stable, testing and unstable (the last two only warn) |
| Ubuntu | 22.04, 24.04, 26.04 LTS |

This is a personal packaging project. It is not affiliated with or endorsed by
Debian, Ubuntu or any software vendor.

## Set up a machine

```sh
curl -fsSLO https://repo.kiefer-networks.de/kiefer-repo.deb
sudo apt install ./kiefer-repo.deb
sudo apt update
```

### Verify the signing key

The first download is trusted through HTTPS only. Compare the fingerprint of the
installed key:

```sh
gpg --show-keys --with-fingerprint /usr/share/keyrings/kiefer-archive-keyring.gpg
```

It must be:

```
FD44 7A5E B5B1 CA66 2A0C  8CA5 5510 D406 EA92 07F8
```

Kiefer Networks APT Repository `<apt@kiefer-networks.de>`, ed25519, expires
2029-12-30. The public key is also at
<https://repo.kiefer-networks.de/kiefer.gpg>.

Automatic updates need `unattended-upgrades` to be enabled:

```sh
sudo dpkg-reconfigure -plow unattended-upgrades
```

## Packages

<!-- packages:start -->
| Package | Version | Description |
|---|---|---|
| [`draw.io`](https://www.drawio.com) | 33.0.9 | Diagram editor (diagrams.net desktop) |
| [`ente`](https://ente.io) | 2.0.1 | Ente Photos desktop app |
| [`filen`](https://filen.io) | 3.0.55 | Filen encrypted cloud storage desktop client |
| [`jdownloader`](https://jdownloader.org) | 1.0.0 | Launcher for JDownloader 2, downloads the program from its vendor on first start |
| [`kiefer-repo`](https://github.com/MalteKiefer/apt-repo) | 1.0.0 | APT source and signing key for repo.kiefer-networks.de |
| [`localsend`](https://localsend.org) | 1.19.1 | Share files to nearby devices |
| [`proton-pass`](https://proton.me/pass) | 1.46.0 | Proton Pass password manager |
| [`protonmail-bridge`](https://proton.me/mail/bridge) | 3.27.2 | Proton Mail Bridge for desktop mail clients |
| [`rustdesk`](https://rustdesk.com) | 1.5.5 | Remote desktop client and server, installs a background service |
| [`zen-browser`](https://zen-browser.app) | 1.28b | Firefox based web browser, repackaged from the upstream release |
<!-- packages:end -->

## How updates work

1. `update-check.yml` runs every 6 hours and opens a pull request per new
   upstream version and when the supported Ubuntu LTS releases change.
2. The same run waits for CI and CodeQL, merges and starts `release.yml`. A
   failure opens an issue.
3. The server picks up the release within the hour.
4. Machines install it through `unattended-upgrades`.

## Add a package

1. Create `packages/<name>/nfpm.yaml` ([nfpm reference](https://nfpm.goreleaser.com/docs/configuration/)).
2. If content has to be downloaded, add an executable `build.sh` next to it and
   check a pinned SHA256. If upstream already ships a good `.deb`, leave out
   `contents` in `nfpm.yaml` and call `scripts/upstream-deb.sh <url>`, which
   takes it over. `name` must be the package name inside the `.deb`. Missing
   dependencies go into the file `extra-depends`.
3. For automatic updates add an executable `latest` that prints the newest
   upstream version, then one `sha256sum` line per download. `build.sh` reads
   the version from `nfpm.yaml` and the checksums from the file `sha256`.
   For several architectures list them in `arches`; `test.sh` runs after the
   install in CI.
4. Raise `version` for every change. The server ignores equal or older versions.
5. Run `scripts/readme.sh` and open a pull request. Merging it publishes.

Only what changed is built: CI builds the packages a pull request touches (all if
the build scripts change), `release.yml` those without a release for their
version. Each package version gets its own release `<name>-<version>`.

## Server

Debian with `reprepro`, `gh` (from cli.github.com, needs `gh attestation`), `jq`
and Caddy. Repository user `aptrepo`, web root `/srv/apt/public`, reprepro base
`/var/lib/aptrepo/reprepro`. CI has no access to the server.

```sh
sudo install -m 755 server/publish /usr/local/bin/aptrepo-publish
sudo install -m 644 server/aptrepo-publish.service server/aptrepo-publish.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now aptrepo-publish.timer
```

Publish now: `sudo systemctl start aptrepo-publish`. Log: `journalctl -u aptrepo-publish`.

The signing key expires at the end of 2029. Extend or replace it before that and
release a new `kiefer-repo` version.
