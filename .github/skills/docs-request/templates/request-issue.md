# Template: docs request

Filed as an issue in the private product-knowledge repository, on its board. Never in this repository.

The request has a card on the documentation project, and the card's Status says how far it is (`../SKILL.md`, "The documentation project"). The request carries no stage line.

Title: `Docs: <feature or page> (<release line>)`

Label: `documentation`.

Assignee: the owner, or nobody when the owner is "either".

```markdown
Card: <link to the product issue on the documentation project that this request comes from | this issue, added to the documentation project>
Review: <the exact name of the chat or session that hosts the review | on the pull request>   <!-- added when the draft is ready -->
Waiting for: <nobody | name: what is asked, since date | the fact check, or the confirmation of its fixes, since date>   <!-- kept current whenever the owner is asked something, the merge hand-over included, and while the draft is in its fact check -->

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

Duplicate check: <what was searched on the documentation project, among the open requests and in open docs pull requests>
```

The agent adds these sections as the work goes on:

```markdown
## Knowledge check
- The request is about: <the feature or setting it names, and where the reader finds it in the product>   <!-- written first, when the request names something by a screen label or a short name -->
- Knowledge at <commit>; code at <release line> <commit>.
- Facts: <fact> — <knowledge entry | code reference> — <in the knowledge and right | wrong | missing>
- Docs pages that already cover it: <paths, sub-pages included, or "none">   <!-- found by searching the docs repository, before the size is set -->
- Knowledge pull request: <link, or "not needed">
- Not verified: <list, or "none">

## Size and proposed pull requests
- Size: <S | M | L | split>
- Size after review round <n>: <S | M | L>, about <n> changed words   <!-- one line per round that added content -->
- [ ] <title> — <pages> — <facts> — <S | M | L> — <not started | drafting | in review | merged> — <link>

## Images
- Product version on the screenshot environment: <version>, read <date>
- Recipe per image (`.github/instructions/screenshots.instructions.md`, "So that it can be taken again"):
  - file: <path> — shows: <what>
  - role: <role> — path: <path in the product> — steps: <steps> — element: <role and name>
  - window: 1440 × 900, English, light — state: <ledger entry | none>
  - version: <taken on> — comparison with the documented version: <no difference | what may differ>
- Pending: <images that could not be taken, and why>
- Content created for images: <ledger entries, or "none">

## Follow-through
- Reviewer edits: <n> wording, <n> facts
- Facts sent to product knowledge: <link, or "none">
- Page list in product knowledge (the `docs` field of the entries behind the pages): <link, or "no change needed">
- Questions to the owner: <list, or "none">
- Rule candidates: <list, or "none">
```
