# Writing rules

Rules for the wording of the pages, kept as data so that a correction is made once and not page by page.

The automatic check enforces what a tool can check: internal language, leftovers, superlatives, promises about the future, confidentiality (`README.md` in this folder). This file holds the terms to use and the rules a tool cannot check. `../instructions/docs-review.instructions.md` has the audience of each section.

## Terms

| Write | Not | Note |
| --- | --- | --- |
| page type | layout parent, parent layout page, parent layout | The page that other pages inherit their layout from. The code name stays out of the text. |

Add a row when a term has been corrected in review more than once.

## Rules

1. State only what has been verified in product knowledge and code. Leave the rest out and list it in the pull request.
2. Write for the audience of the section the page is in.
3. Name a control as the product shows it on screen, capitalisation included, and say where the reader finds it. When the text in the source and the screen differ, the screen wins.
4. Say which role is needed, in the product's words.
5. When a behaviour does not exist in every supported version, say from which version it applies.
6. Match the headings, structure and terms of the section the page is in.

## Changing a rule

- A correction that a reviewer has made more than once becomes a rule or a term here. Fix the rule first, then the text.
- Before changing a term, count how many pages use the old one and say so in the pull request.
- A pull request that changes this file says who asked for the change and why. It changes no page; the pages follow in their own pull request.
