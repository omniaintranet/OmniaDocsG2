# Template: body of a docs pull request

Title: `<Section>: <what changes for the reader>`

Draft until the fact check has passed. Requested reviewer and assignee: the owner only.

This repository is public. No issue or pull request numbers from other repositories, no code paths, no customer references, no tenant addresses, no account names.

```markdown
**Status:** <Draft | In review | Approved by <name> at <short commit>> · Reviewer: <name>

## What changes for the reader
<two or three lines, in the reader's words>

## Pages
- `<path>` — <new | updated: what>

## Applies to
<release line and version, for example "7.12 and later">

## Images
- `<file>` — <what it shows>
- Pending: <an image that could not be taken yet, and why; or "none">

## Not included
<statements left out because they could not be verified; or "none">

## Checks
- Build: no new warnings compared with `master`
- Docs review check: <clean | findings fixed>
- Facts checked against product knowledge and code by a second agent: <yes | pending>

## Request
<link to the docs request>
```
