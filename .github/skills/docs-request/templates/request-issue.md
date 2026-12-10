# Template: docs request

Filed as an issue in the private product-knowledge repository, on its board. Never in this repository.

Title: `Docs: <feature or page> (<release line>)`

Label: `documentation`.

Assignee: the owner, or nobody when the owner is "either".

```markdown
Stage: Requested   <!-- only until the board has a stage field -->

## What
<one of: a feature or area · a docs page (path) · a product issue (link) · a hotfix version (page updates from a hotfix, not release notes)>

## Release line
<main (released) | preview>

## Owner
<name | either>

## Why
<one line: new feature, changed behaviour, page out of date, a question that came in>

## Known sources
<knowledge entries, product issues, test cases; "none" if unknown>

Duplicate check: <what was searched on the board and in open docs pull requests>
```

The agent adds these sections as the work goes on:

```markdown
## Knowledge check
- Knowledge at <commit>; code at <release line> <commit>.
- Facts: <fact> — <knowledge entry | code reference> — <in the knowledge and right | wrong | missing>
- Knowledge pull request: <link, or "not needed">
- Not verified: <list, or "none">

## Size and proposed pull requests
- Size: <S | M | L | split>
- [ ] <title> — <pages> — <facts> — <S | M | L> — stage: <stage> — <link>

## Images
- Product version on the screenshot environment: <version>, read <date>
- <file name> — <path in the product> — <steps> — <element> — <role>
- Pending: <images that could not be taken, and why>
- Content created for images: <list, or "none">

## Follow-through
- Reviewer edits: <n> wording, <n> facts
- Facts sent to product knowledge: <link, or "none">
- Questions to the owner: <list, or "none">
- Rule candidates: <list, or "none">
```
