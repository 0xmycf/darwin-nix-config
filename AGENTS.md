# Repository guidance

- Use Jujutsu (`jj`) for changesets and history operations.
- Store temporary reference material, migration guides, export/import checklists,
  and investigation notes under `.local-notes/` (for example,
  `.local-notes/migrations/`). This directory is local-only and ignored; do not
  force-track its contents. Move existing one-off guides there instead of
  deleting useful notes.
- Keep maintained documentation explaining the configuration and its options
  alongside the configuration in version control.
