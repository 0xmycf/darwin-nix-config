# TLS certificate configuration

`configuration.nix` installs Nix curl and maintains an explicit root-certificate
blacklist for the eMudhra intermediate compromise:
<https://github.com/NixOS/nixpkgs/issues/576485>.

nix-darwin generates `/etc/ssl/certs/ca-certificates.crt` and exports
`NIX_SSL_CERT_FILE` pointing to it. Nix curl uses this variable on Darwin.
The blacklist removes entire roots, including trust in otherwise legitimate
certificates chaining to them. Keep it until the upstream remediation has been
reviewed and verified locally.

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

For evaluation without implicit builds, use
`--option allow-import-from-derivation false`. The custom Haskell packages in
`home-manager/programs/other-nice-tools.nix` currently use `callCabal2nix`, so a
full evaluation can require building an expression generator. A successful
evaluation is not a substitute for a successful build and TLS runtime checks.
