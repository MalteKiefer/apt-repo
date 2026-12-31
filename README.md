# apt-repo

[![CI](https://github.com/MalteKiefer/apt-repo/actions/workflows/ci.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/ci.yml)
[![Release](https://github.com/MalteKiefer/apt-repo/actions/workflows/release.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/release.yml)
[![Update check](https://github.com/MalteKiefer/apt-repo/actions/workflows/update-check.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/update-check.yml)
[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/MalteKiefer/apt-repo/badge)](https://securityscorecards.dev/viewer/?uri=github.com/MalteKiefer/apt-repo)

Signed APT repository at `https://repo.kiefer-networks.de/apt`, suite `stable`,
for Debian (amd64, arm64). Ubuntu is not supported.

One suite serves all releases. CI installs the packages (amd64) on Debian
oldstable, stable, testing and unstable; the last two only warn.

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
| [`affine`](https://affine.pro) | 0.27.5 | Workspace for documents and whiteboards |
| [`appflowy`](https://appflowy.com) | 0.16.0 | Workspace for notes and projects |
| [`aw-tauri`](https://activitywatch.net) | 0.14.6 | ActivityWatch time tracker |
| [`balena-etcher`](https://etcher.balena.io) | 2.1.12 | Write OS images to SD cards and USB drives |
| [`bat`](https://github.com/sharkdp/bat) | 0.27.0 | cat with syntax highlighting |
| [`beszel-agent`](https://beszel.dev) | 0.22.0 | Monitoring agent |
| [`bitwarden`](https://bitwarden.com) | 2026.11.2 | Password manager (open source build) |
| [`cinny`](https://cinny.in) | 5.0.3 | Matrix chat client |
| [`code-server`](https://github.com/coder/code-server) | 4.151.0 | VS Code in the browser |
| [`dbgate`](https://dbgate.org) | 7.4.0 | Database manager |
| [`dive`](https://github.com/wagoodman/dive) | 0.13.1 | Explore the layers of a container image |
| [`draw.io`](https://www.drawio.com) | 33.0.9 | Diagram editor (diagrams.net desktop) |
| [`ente`](https://ente.io) | 2.0.1 | Ente Photos desktop app |
| [`espanso`](https://espanso.org) | 2.4.1 | Text expander (X11 build) |
| [`fd`](https://github.com/sharkdp/fd) | 10.5.2 | Find files |
| [`feishin`](https://github.com/jeffvli/feishin) | 1.17.0 | Music player for self hosted servers |
| [`filen`](https://filen.io) | 3.0.55 | Filen encrypted cloud storage desktop client |
| [`fzf`](https://github.com/junegunn/fzf) | 0.77.0 | Command line fuzzy finder |
| [`gopeed`](https://gopeed.com) | 2.0.0 | Download manager |
| [`grpcurl`](https://github.com/fullstorydev/grpcurl) | 1.9.4 | curl for gRPC servers |
| [`headlamp`](https://headlamp.dev) | 0.47.0 | Kubernetes web UI as desktop app |
| [`headscale`](https://headscale.net) | 0.29.9 | Self hosted Tailscale control server |
| [`hugo`](https://gohugo.io) | 0.174.0 | Static site generator (extended) |
| [`jan`](https://jan.ai) | 0.8.8 | Run language models locally |
| [`jdownloader`](https://jdownloader.org) | 1.0.0 | Launcher for JDownloader 2, downloads the program from its vendor on first start |
| [`joplin`](https://joplinapp.org) | 3.7.27 | Note taking |
| [`k9s`](https://k9scli.io) | 0.60.0 | Terminal UI for Kubernetes |
| [`kiefer-repo`](https://github.com/MalteKiefer/apt-repo) | 1.1.0 | APT source and signing key for repo.kiefer-networks.de |
| [`lan-mouse`](https://github.com/feschber/lan-mouse) | 0.12.0 | Share mouse and keyboard over the network |
| [`lapce`](https://lapce.dev) | 0.4.6 | Code editor |
| [`legcord`](https://legcord.app) | 1.3.1 | Discord client |
| [`localsend`](https://localsend.org) | 1.19.1 | Share files to nearby devices |
| [`mailspring`](https://getmailspring.com) | 2.0.3 | Mail client |
| [`minikube`](https://minikube.sigs.k8s.io) | 1.39.0 | Local Kubernetes |
| [`mockoon`](https://mockoon.com) | 9.12.0 | API mocking |
| [`neo-htop`](https://github.com/Abdenasser/neohtop) | 1.3.0 | Graphical system monitor |
| [`open-webui`](https://openwebui.com) | 0.1.4 | Open WebUI desktop app |
| [`opendeck`](https://github.com/nekename/OpenDeck) | 2.14.4 | Software for stream controller devices |
| [`pandoc`](https://pandoc.org) | 3.15 | Document converter |
| [`proton-pass`](https://proton.me/pass) | 1.46.0 | Proton Pass password manager |
| [`protonmail-bridge`](https://proton.me/mail/bridge) | 3.27.2 | Proton Mail Bridge for desktop mail clients |
| [`pulsar`](https://pulsar-edit.dev) | 1.133.1 | Code editor |
| [`quarto`](https://quarto.org) | 1.11.10 | Scientific publishing system |
| [`readest`](https://readest.com) | 0.12.36 | E-book reader |
| [`ripgrep`](https://github.com/BurntSushi/ripgrep) | 16.0.0 | Search file contents |
| [`rocketchat`](https://rocket.chat) | 4.20.0 | Rocket.Chat desktop client |
| [`rustdesk`](https://rustdesk.com) | 1.5.5 | Remote desktop client and server, installs a background service |
| [`simplenote`](https://simplenote.com) | 2.27.3 | Note taking |
| [`simplex`](https://simplex.chat) | 7.1.10 | SimpleX Chat desktop client |
| [`siyuan`](https://b3log.org/siyuan) | 3.9.1 | Note taking |
| [`sniffnet`](https://sniffnet.net) | 1.6.0 | Network traffic monitor |
| [`sparrowwallet`](https://sparrowwallet.com) | 2.5.7 | Bitcoin wallet |
| [`switch-hosts`](https://switchhosts.app) | 5.0.4 | Switch between hosts files |
| [`tabularis`](https://github.com/TabularisDB/tabularis) | 0.39.0 | Database client |
| [`tidal-hifi`](https://github.com/Mastermindzh/tidal-hifi) | 9.1.0 | Tidal web player as desktop app |
| [`trilium`](https://triliumnotes.org) | 0.109.1 | Hierarchical note taking |
| [`upscayl`](https://upscayl.org) | 2.15.0 | Image upscaler |
| [`watchexec-cli`](https://watchexec.github.io) | 2.10.0 | Run commands when files change |
| [`windscribe`](https://windscribe.com) | 2.26.9 | Windscribe VPN client, installs a root service |
| [`zen-browser`](https://zen-browser.app) | 1.28b | Firefox based web browser, repackaged from the upstream release |
| [`zoxide`](https://github.com/ajeetdsouza/zoxide) | 0.11.0 | Smarter cd command |
<!-- packages:end -->

Not installable on every release: `aw-tauri`, `switch-hosts` and `tidal-hifi`
need Debian 13 or later.

### Software Debian also ships

`bat`, `fzf`, `hugo`, `pandoc`, `ripgrep` and `zoxide` are newer here, but
`apt` keeps Debian's version unless you ask, as with backports:

```sh
apt policy fzf
sudo apt install fzf=<version from this repository>
```

Upstream's packages hold less than Debian's: `fzf` has no key bindings or
`fzf-tmux`, `bat` installs `bat` instead of `batcat`, `hugo` installs to
`/usr/local/bin` without completions.

## How updates work

1. `update-check.yml` runs every 6 hours and opens a pull request per new
   upstream version.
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

If `/srv/apt` is its own volume, create `/srv/apt/tmp` (owner `aptrepo`) and
install `server/aptrepo-publish.service.volume.conf` as a drop-in.

Caddy site: `server/Caddyfile.repo`. Install `server/traffic-limit` as
`/usr/local/bin/repo-traffic-limit` with its service and timer: an address that
pulls more than 20 GB in 24 hours gets HTTP 429 until it drops below.

Publish now: `sudo systemctl start aptrepo-publish`. Log: `journalctl -u aptrepo-publish`.

The signing key expires at the end of 2029. Extend or replace it before that and
release a new `kiefer-repo` version.
