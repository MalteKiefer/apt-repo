# apt-repo

Signed APT repository at `https://repo.kiefer-networks.de/apt`, suite `stable`,
for Debian and Ubuntu (amd64, arm64).

## Set up a machine

```sh
curl -fsSLO https://repo.kiefer-networks.de/kiefer-repo.deb
sudo apt install ./kiefer-repo.deb
sudo apt update
```

The first download is trusted through HTTPS only. To check it, compare the key
fingerprint in [SECURITY.md](SECURITY.md) with:

```sh
gpg --show-keys /usr/share/keyrings/kiefer-archive-keyring.gpg
```

Automatic updates need `unattended-upgrades` to be enabled:

```sh
sudo dpkg-reconfigure -plow unattended-upgrades
```

## Add a package

1. Create `packages/<name>/nfpm.yaml` ([nfpm reference](https://nfpm.goreleaser.com/docs/configuration/)).
2. If content has to be downloaded, add an executable `build.sh` next to it and
   check a pinned SHA256.
3. Raise `version` for every change. The server ignores equal or older versions.
4. Merge the pull request, then approve the `Release` run. Each release holds all
   packages.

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
