# Timebase Atlas model for the Bible knowledge graph

The `Bible-Project` domain and the libraries it uses, exported from a local Timebase Atlas 2.0.0 config
repository on 2026-11-29, before the domain was removed from that Atlas instance. Each folder under
`branches/` is one Atlas branch, exactly as it was committed there.

| Folder | Atlas branch | Commit | What it holds |
| --- | --- | --- | --- |
| `main` | main | c236813 | The current domain: people, places, events, text, spirits, divine, notes, relationships, sources, and document-core documents |
| `translations` | translations | 8f1015f | Translation work, before document-core and bible-sources were added |
| `next-verse` | next-verse | 2d323c7 | The nextVerse ordering work (see `migrations/09_next_verse.sql`) |
| `bible-sources` | bible-sources | ac8cc02 | Authors, works and their links (library `bible-sources`) |
| `document-core-pilot` | document-core-pilot | da8903b | The document-core pilot: sermons and commentaries modelled as documents |
| `v2-draft_..._2aa6dddc73bd` | v2-draft/5172b8d4-0ac3-4b-2aa6dddc73bd | a6e0fcd | An unpublished Atlas draft session against `translations` (2026-10-30) |
| `v2-draft_..._b76548aaf54b` | v2-draft/5172b8d4-0ac3-4b-b76548aaf54b | 9a6a20f | An unpublished Atlas draft session against `next-verse` (2026-10-30) |

Each branch folder contains:

- `domains/Bible-Project/ontology.jsonld` and `domains/Bible-Project/instances/*.map.json`
- `libraries/`: the `bible-*` libraries present on that branch, plus `document-core.jsonld` where the domain
  imports it. `atlas-core` and `atlas-common` are not included; Atlas ships and restores them itself.

## Restoring into Atlas

1. Copy a branch's `libraries/*.jsonld` into the Atlas config `libraries/` folder and its
   `domains/Bible-Project/` folder into `domains/`, then commit on the Atlas branch you want.
2. The instance maps bind to two Timebase Connect PostgreSQL connectors by instance ID: `bible-pg` (the
   database built by `initdb/` and `migrations/` in this repo) and `doc-pg` (the document-core database).
   Create connectors with those IDs, or update the `bindingPath` prefixes to the new IDs.
3. Compile the domain.

The connector settings and credentials are not part of this export.

Data: Theographic Bible Metadata (CC BY-SA 4.0); KJV text is public domain.
