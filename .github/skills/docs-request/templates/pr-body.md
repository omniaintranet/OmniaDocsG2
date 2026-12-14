# Template: body of a docs pull request

Title: `<Section>: <what changes for the reader>`

Draft until the fact check has passed. Assignee: the owner. The owner is requested as the only reviewer when the pull request is marked ready. GitHub cannot request the account that opened the pull request: then the assignee shows the owner.

This repository is public. No issue or pull request numbers from other repositories, no code paths, no customer-identifying references, no tenant addresses, no account names.

```markdown
**Status:** <Draft | Ready for review | In review | Approved by <name> at <short commit>> · Reviewer: <name>

## What changes for the reader
<two or three lines, in the reader's words>

## Pages
- `<path>` — <new | updated: what>

## Applies to
<release line and version, for example "7.12 and later">

## Images
- `<file>` — <what it shows>
- Taken on product version <version>. May differ from the documented version: <no | which image and what>
- Pending: <an image that could not be taken yet, and why; or "none">

## Not included
<statements left out because they could not be verified; or "none">

## Checks
- Build: no new warnings compared with `master`
- Docs review check: <clean | findings fixed>
- Facts checked against product knowledge and code by a second agent: <yes | pending>
```

The pull request does not link to its request: the request is in a private repository. The request links to the pull request.
