# For future me

Deferred configuration topics; no investigation is currently planned.

- **Nix build sandboxing:** The explicit `nix.settings.sandbox = true` setting
  was removed on 2026-11-04 after the system build failed during macOS sandbox
  initialization: `data object length 220999 exceeds maximum (65535)`.
  The configuration now follows nix-darwin's default. If revisiting this later,
  check whether the Nix implementation handles large sandbox profiles before
  enabling it again.
