---
name: prepare-release
description: Propose and apply a SemVer release version across a project's version sources and update its changelog, independently of programming language. Use when asked to prepare a release, bump a version, or update the version and changelog.
---

# Prepare a release

Prepare the requested release locally. Adapt to the repository's language,
release process, and existing conventions; do not assume Conventional Commits.
Do not create a commit or tag, push, publish, or deploy unless explicitly asked.

## 1. Determine the release scope and baseline

- Inspect repository instructions, Git status, release configuration, version
  files, changelog, and tags. Preserve unrelated staged and unstaged changes.
- Identify the project or package being released. If a monorepo has multiple
  independently versioned packages and the intended scope is unclear, ask.
- Establish the most recent **released** version and its reachable tag using
  the repository's release conventions, not tag creation or lexical order.
  Distinguish the released baseline from an already bumped development version.
  If tags are missing, history is shallow, sources disagree, or the baseline
  cannot be determined confidently, explain the evidence and ask before editing.
  Never fetch or change remote state without permission.
- Identify authoritative version sources and derived files for this release,
  including relevant manifests, lockfiles, version constants and documentation.
  Do not change dependency versions, unrelated packages, historical releases,
  examples or arbitrary occurrences of the same version number.
- Inspect commits and the actual diff from the baseline to HEAD, plus relevant
  working-tree changes and the existing unreleased changelog. Consider the
  public API and user-facing behavior, not just commit subjects. Do not silently
  include unrelated or unfinished working-tree changes in the release; ask if
  the intended release scope is unclear.

## 2. Propose the version

- Follow the repository's documented release policy if compatible with the
  user's request. For stable releases use SemVer: incompatible public changes
  require MAJOR, backward-compatible features or deprecations MINOR, and
  backward-compatible fixes PATCH; choose the highest applicable bump.
  Reset lower components when incrementing MAJOR or MINOR.
- For `0.y.z`, follow the project's stated policy; SemVer treats the public API
  as unstable, so do not assume a universal breaking-change bump rule. Ask if
  no policy resolves the choice. Similarly, ask about prerelease progression,
  promotion to stable, a first release, or conflicting version sources rather
  than guessing. Respect any explicit valid version requested by the user;
  flag incompatibility or conflicts and ask before proceeding.
- Explain the proposed version and the evidence for the bump. If no releasable
  changes can be established, report that and stop instead of inventing one.
  Otherwise apply the unambiguous proposal unless the user requested only advice.
  Never reuse or modify an already released version.

## 3. Apply the version and update the changelog

- Prefer the project's existing release tooling and documented version sources.
  Inspect commands and their effects first; do not run commands that commit,
  tag, publish, access the network, or modify unrelated files without explicit
  authorization. Otherwise make focused edits appropriate to the file formats.
- Update all authoritative and required derived version references consistently.
  Use the ecosystem's existing lockfile update method where needed, ensuring
  dependency resolution and unrelated versions remain unchanged. If this
  cannot be done safely, stop and explain the blocker rather than guessing.
- Update the existing changelog in its established language and format. Promote
  applicable unreleased entries into a dated new version section, retaining an
  unreleased section where customary. Add concise, verified user-facing changes
  missing from those entries, highlight breaking changes and migration guidance,
  and preserve older entries. Update existing comparison links consistently;
  do not imply that an uncreated tag already exists as a published release.
  If no changelog exists, create `CHANGELOG.md` in Keep a Changelog style with
  the new version and date; do not invent older history.

## 4. Verify and report

- Review the complete diff, including pre-existing changes, without discarding
  them. Verify that every in-scope release version agrees, lockfiles are valid,
  changelog entries reflect the actual release scope, and older releases and
  unrelated versions are unchanged.
- Run the repository's relevant version, format, and release checks when
  available. Report the proposed version, rationale, modified files, and any
  unresolved issues or checks that could not be run. Do not claim a release was
  published when only its local files were prepared.
