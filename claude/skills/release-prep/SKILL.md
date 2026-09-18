---
name: release-prep
description: Bump version in composer.json and scaffold a new CHANGELOG.md section, keeping them in sync.
---

Prepare a new release for the TheSync Magento 2 module:

1. Ask the user for the version bump type (patch / minor / major) if not already specified as an argument.
2. Read the current version from `composer.json`.
3. Calculate the new version based on semver rules.
4. Update `"version"` in `composer.json` with the new version string.
5. In `CHANGELOG.md`, insert a new section immediately after the first line following this exact format:

```
## [vX.Y.Z] - YYYY-MM-DD
### Add

### Fix

### Change

```

Use today's date for YYYY-MM-DD. Leave the subsections empty for the user to fill in.

6. Report back: old version → new version, and confirm both files were updated.
