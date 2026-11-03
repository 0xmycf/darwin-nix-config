# Repository guidance

- Use Jujutsu (`jj`) instead of Git whenever `jj` is available, including for
  diffs, status, changesets, and history operations.
- Always update `changelog.md` when making repository changes. Describe the
  resulting behavior and any relevant verification accurately.
- Never activate builds or derivations. Only the human user may run `./rebuild`,
  `./rebuild.sh`, `darwin-rebuild switch`, or any equivalent activation command.
  Agents may inspect, evaluate, and build configurations without activation.
- Store temporary reference material, migration guides, export/import checklists,
  and investigation notes under `.local-notes/` (for example,
  `.local-notes/migrations/`). This directory is local-only and ignored; do not
  force-track its contents. Move existing one-off guides there instead of
  deleting useful notes.
- Keep maintained documentation explaining the configuration and its options
  alongside the configuration in version control.
