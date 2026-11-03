# Security configuration

`configuration.nix` installs Nix curl. The pinned nix-darwin implements root
distrust for the eMudhra intermediate compromise, including the AAA cross-sign:
<https://github.com/NixOS/nixpkgs/issues/576485>.

nix-darwin generates `/etc/ssl/certs/ca-certificates.crt` and exports
`NIX_SSL_CERT_FILE` pointing to it. Nix curl uses this variable on Darwin.
The updated `cacert` removes the affected emSign roots; nix-darwin additionally
distrusts AAA Certificate Services. Do not reintroduce the old four-entry local
blacklist: entries for roots already removed upstream can fail the build.
Blacklisted certificates may remain as `TRUSTED CERTIFICATE` PEM records with
explicit rejection flags. Listing certificate subjects alone does not show
whether they are trusted.

The nixpkgs input follows `staging-next`, whose upstream packages include the
Node.js and Python security releases missing from `nixpkgs-unstable` at the time
of this update. This branch is ahead of the tested unstable channel and may
require more local builds. Runtime versions come from upstream package
definitions; no local source-version overrides or older-runtime fallbacks are
used. Review this branch choice during future manual input updates.

Codex uses the official binary distributed by the Homebrew `codex` cask.
The staging-next source package currently omits its required AWS-LC dependency.
The cask is declared here but only installed during an explicitly requested
activation; building the configuration does not install it. Subsequent upgrades
are manual, like the other casks.

The application firewall and stealth mode are enabled declaratively. Existing
application exceptions are retained; this does not block every incoming
connection. Nix build sandboxing follows nix-darwin's default; the explicit
override was removed after a macOS sandbox size-limit failure. See
`for-future-me.md` for the deferred topic. Broken packages must be addressed
individually instead of enabling `allowBroken` globally.

## Manual updates

All package and OS update installation is manual. Homebrew's command-triggered
auto-update and activation-time refresh/upgrade are explicitly disabled.
Automatic macOS update installation is disabled declaratively. Applications
with their own updater settings must be managed separately.

Update inputs and build without activating:

```sh
nix flake update
nix build '.?submodules=1#darwinConfigurations.Golden-Delicous.system'
```

Review the build before any later activation. `rebuild.sh` activates the system;
do not use it for build-only verification. A build does not install OS updates
or upgrade Homebrew apps. Manually review `brew outdated --cask --greedy`, then
upgrade selected casks explicitly after a manual `brew update`. Obsidian needs
a current desktop installer to update Electron; an in-app update is insufficient.
Docker Desktop, Office, Zoom, and macOS also need independent manual updates.

## TLS verification

After activation, start a new login shell and check `type -a curl` and
`curl --version`. The selected curl should come from a Nix profile. Explicit
calls to `/usr/bin/curl` still use Apple's separate defaults.

Do not assume the environment is preserved under `sudo`. For commands that
need the managed bundle, pass its path explicitly, for example:

```sh
sudo /run/current-system/sw/bin/curl \
  --cacert /etc/ssl/certs/ca-certificates.crt https://example.com/
```

Updating this flake does not update independent project lock files, containers,
virtual environments, or applications with embedded trust stores.

Before activation, test the built curl with the built certificate bundle, not
the bundle under `/etc`. Successful evaluation alone is insufficient. The
incident checker provides direct and cross-signed test chains at
<https://emudhra.we-have-a-problem.com/>; require certificate failures for those
and a successful connection to a normal HTTPS control site.

For evaluation without implicit builds, use
`--option allow-import-from-derivation false`. The custom Haskell packages in
`home-manager/programs/other-nice-tools.nix` currently use `callCabal2nix`, so a
full evaluation can require building an expression generator. A successful
evaluation is not a substitute for a successful build and TLS runtime checks.
