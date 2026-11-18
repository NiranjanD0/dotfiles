---
trigger: always_on
description: Automatically manage application versioning and changelogs based on code changes. Follow semantic versioning (MAJOR.MINOR.PATCH), synchronize version references, and document meaningful releases.
---

# Application Versioning Workflow

Whenever a change is made to the application, the agent must evaluate whether the application version needs to be updated.

## 1. Version Format

Follow Semantic Versioning (SemVer):

`MAJOR.MINOR.PATCH`

- **MAJOR:** Breaking changes that are incompatible with previous versions.
- **MINOR:** New features or functionality that maintain backward compatibility.
- **PATCH:** Bug fixes, minor improvements, UI corrections, and small changes that do not introduce new functionality.

## 2. When to Update Versions

- Bug fixes: Increment PATCH.
- UI/UX improvements: Increment PATCH.
- New features: Increment MINOR.
- Significant functionality additions: Increment MINOR.
- Breaking API, database, or application changes: Increment MAJOR.
- Internal refactoring: No version update unless application behavior changes.

## 3. Files to Synchronize

When updating the application version, inspect the project and identify every location where the version is maintained.

Common locations include:

- `package.json`
- `package-lock.json`
- `pnpm-lock.yaml`
- `yarn.lock`
- `pyproject.toml`
- `Cargo.toml`
- Application version constants.
- Desktop application configuration.
- Docker image tags, if applicable.
- Version information displayed in the UI.

Only update files relevant to the actual project. Do not blindly modify every listed file.

## 4. Changelog

Maintain a `CHANGELOG.md` file.

For every version update:
- Add the new version and release date.
- Summarize the changes.
- Group changes into Added, Changed, Fixed, and Removed where applicable.
- Keep previous release entries intact.

## 5. Agent Responsibilities

1. Inspect the current application version before making changes.
2. Determine the appropriate version increment based on the changes.
3. Update all relevant version references consistently.
4. Update `CHANGELOG.md`.
5. Verify that package manifests and lockfiles remain consistent.
6. Mention the old version and new version in the final response.

## 6. Important Rules

- Never arbitrarily increment versions.
- Never reset or downgrade the application version.
- Never update versions for documentation-only changes.
- Do not modify dependency versions unless the task requires it.
- If multiple independent applications exist in a monorepo, manage their versions independently.
- If the project has an established release/versioning convention, follow it.

**Core rule:** Every meaningful application change must be evaluated for a version update. Version numbers, changelog entries, and application metadata must remain synchronized.
