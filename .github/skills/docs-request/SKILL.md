---
name: docs-request
description: Take a documentation request from knowledge check to published page - verify the facts in product knowledge and code, size and split the work, draft the page, take the screenshots, run the review in the chat or on the pull request with the pull request as the record, and do the follow-through after the merge. Use when writing or updating an Omnia documentation page, when hosting a review of a docs pull request, or after a docs pull request has merged.
---

# Docs request

The steps from a documentation request to a published page. Read `AGENTS.md` first. Templates are in `templates/`.

A request is an issue in the private product-knowledge repository. All evidence lives there: code references, product issues, screenshot recipes. This repository is public and holds none of it.

Every step starts with the owner check below and ends with the request and its card updated: the card's Status, and in the request its links and what was found.

When these rules change while a request is open, the request follows the new rules from its next step. At that step, bring the header of the request in line with the current template (`templates/request-issue.md`), for example a stage line replaced by the `Card:` line, and add one line: "Header converted to the current rules, <date>". Rewrite nothing else in the request.

## The documentation project

The documentation project is the organisation's project board for documentation work. It is where people see what is being worked on. Every request has one card there, and the card's Status says how far the request is. The request itself carries no stage line.

- **The card.** When the request comes from an issue in the product source repository that is already on the documentation project, that issue is the card, and the request links it. Otherwise the request itself is added to the documentation project. The request also keeps its place on the product-knowledge repository's own board.
- **Assignee.** On a card that is a product issue, the request's owner is added as an assignee when the work starts. Assignees who are already there stay.
- **Status:**

| Status | When |
| --- | --- |
| Backlog or Ready | The request is filed and nobody has started. Set a new card to "Backlog"; a card that is already on the project stays in its column. |
| In progress | From the moment the request is taken: knowledge check, drafting, the fact check and its fixes. Also while the next pull request of a series is drafted. |
| In review | A pull request of the request is ready for the owner, until it is merged. |
| Done | The last pull request of the request has merged. |

- There is no Status for the fact check: the card stays "In progress" until the draft is ready for the owner (step 5).
- The follow-through (step 8) comes after "Done". The request stays open until it is finished, and its `Waiting for:` line says what is outstanding.
- On a card that is a product issue, change only the assignment added for the owner and the Status. No comments, labels or other fields, and never close it: its own process does.
- If your setup does not let you change the documentation project, tell the owner which move is due instead of skipping it.

## One owner per request

The request's assignee is its owner. The owner's agents draft; the owner reviews and merges. Two people never work on the same request.

- **Nobody yet.** A request that names "either" waits on the documentation project in "Backlog" or "Ready" with no assignee, until a member of the project takes it. Requests to review an existing page are filed this way too. No section of the docs has a fixed owner, and whoever takes a request owns it.
- **Check first.** Before any step, read the request's assignee.
- **Take it.** If the request names your person, or names "either" and nobody is assigned: assign your person, move the card to "In progress" (when the card is a product issue, also add your person as an assignee on it; its other assignees stay), and add one line ("Taken by <name>, <date>"). Then read the request again. If two people are assigned now, the one who came second removes themselves and stops.
- **Hands off.** If another person is assigned, stop and say so. Go on only when your person tells you to take it over. Then reassign the request and the pull request. When the card is a product issue, add your person as an assignee on it and ask the earlier owner to remove the assignment they added. Add one line: who took over from whom, and when.
- **Second look.** Asked for by name on the request; never the default. One approval is enough.
- **Release.** If the work cannot be finished, remove your person as the request's assignee (and, on a card that is a product issue, only the assignment that was added when the work was taken: its other assignees stay), move the card back to the column it came from and say why in one line.

## 1. Request

- A person files the request (`templates/request-issue.md`). It names one thing: a feature or area, a page, a product issue, or a hotfix version (page updates from a hotfix, not release notes). Plus the release line, the owner or "either", and one line on why.
- Search the documentation project, the open requests in the product-knowledge repository and the open docs pull requests first. If a request for the same page or feature is open, add to it.
- Give the request its card on the documentation project when it is filed, and name the card in the request ("The documentation project", above).
- When the request names something by a label on a screen or by a short name, settle first what it means. Two features can carry almost the same name. Before the knowledge check, write one line into the request: which feature or setting the name stands for, and where the reader finds it in the product. If the name fits two things, ask the owner which one is meant.

## 2. Knowledge check

1. Find the feature's entries in product knowledge and note the knowledge commit you read.
   - Note every line in an entry that says the docs lack something or say it wrongly. When this request puts that right, the line is out of date once the page is merged: list it in the result (point 5), so the update after the merge is planned from the start (step 8).
2. Read the code on the release line the page will describe, at a pinned commit. Check each fact the page needs: what the feature does, where it is found, its settings and their effect, the roles it needs, its limits.
   - Also check what a reader will ask next: what happens afterwards, whether it can be undone and how, what to do instead when it cannot, and how the feature differs from a similar one it is easily mixed up with. The review packet lists these questions (step 6), so the owner decides early which of them the page answers.
   - For each label the page will name, record it as the product shows it on screen, where that can be seen. The screen decides (`.github/docs-review/writing-rules.md`, rule 3): it can show other words than the source, not only another capitalisation. The text in the source is the check. When the two differ, write what the screen shows and put both wordings in the review packet, so that the owner confirms the label (step 6). When the environment runs another version than the page describes, first compare the label in the source of both versions: a difference that comes from the version is flagged in the packet, not settled by the screen. A label that could not be seen on screen is taken from the source and listed in the packet as not seen.
   - Read the user interface in the code of the client that is in use: the `*.Web.Client.Legacy` projects. That holds for settings panels, behaviour and the labels in the source. The `*.Web.Client` projects without `.Legacy` hold a client that is not in use, and its labels can differ. The product-knowledge repository's agent rules say which client is in use: follow them if they change.
3. Compare. For every fact: in the knowledge and right; in the knowledge and wrong; missing from the knowledge.
4. If anything is wrong or missing, open a pull request in the product-knowledge repository under its own rules. Read that repository's agent rules before the first commit there: they also say what a change must record about who wrote it, and they fix the wording of anything that touches security, in the entry and in the pull request description. Do not work around a wrong entry in the docs.
5. Write the result into the request: the facts with their source, the pinned commit, the knowledge pull request, the docs pages affected, the knowledge lines about the docs that this request makes out of date, and what could not be verified.
   - Find the docs pages affected by searching this repository for the feature's name, its labels and its settings. Do not rely on the page the request names: a page and its sub-pages may already cover part of the feature. Read them before the size is set (step 3).

The page is drafted from this list and from nothing else.

## 3. Size and split

Group the fact list by page and set the size on the request, before any text is written.

| Size | Content | Review time aimed at |
| --- | --- | --- |
| S | A correction on one page: up to about 150 changed words, no new image | 5 minutes |
| M | An update: up to about 500 changed words, up to 6 images, up to 3 pages | 15 minutes |
| L | One new page: up to about 800 words and 10 images. Only for a new page | 30 minutes |

Words are changed words. Images are the new and the replaced ones: an image that stays as it is does not count.

Anything bigger is split. Write the proposed pull requests into the request: title, pages, facts and size of each. List them all, so the owner can change the split.

For each published image you propose to remove without a replacement, give the reason in the request with the proposed split, also when there is only one pull request. Ask the owner whether to replace it, remove it or keep it for now: the choice is the owner's (`.github/instructions/screenshots.instructions.md`, "When to add an image"). Never leave it for the review.

Start the first or only pull request when the owner has answered every such question for it. With no such question, start at once. Apply the same check before drafting each later pull request.

- One pull request answers one reader question about one feature. It holds the pages that must change together for the docs to agree with themselves.
- Every pull request is publishable alone: merging it leaves the docs correct, and it links only to pages that exist.
- One kind of change per pull request (`AGENTS.md`). A pull request that moves a page changes no text in it.
- A section and its images stay in the same pull request.
- In the Images section of a pull request that only changes images, list each changed image as added, replaced or removed.
- Split by page first, then by audience, then by reader task, then by section of a long page.
- A series runs one after the other, each from `master`, never stacked. Each pull request is a line under the request with its own state: not started, drafting, in review or merged.
- Draft the next pull request of a series when the earlier one has merged, unless the owner asks for it earlier. A review round on the earlier one can change what the next one must say.
- At most two pull requests in review per owner and five open in all. Wait when the queue is full.

**Size again after a review round that adds content.** Review rounds add text: count the changed words and images again and write the new size into the request.

- Still the same size: go on.
- The next size up: say so in the round ("this is now M: about 15 minutes to review") and go on.
- Over the limit of M, or of L for a new page: stop and propose a split before writing more.
- The round adds another kind of change: it goes in a pull request of its own (`AGENTS.md`, one kind of change per pull request). It never stays in this one.
- The round adds another page or a second reader question: propose a split. The owner may keep it in this pull request only when it serves the same reader task, the pages must change together, and the size limits still hold.

## 4. Draft

1. Branch off `master`. One branch and one pull request per line of the split. Name the branch after the page, never with the request's number, and settle the name before the pull request is opened: the head branch of an open pull request is never renamed (`AGENTS.md`, "Pull requests").
2. Write or change the `.rst` following `.github/instructions/Documentation.instructions.md`, the writing rules, and the structure of the section the page is in.
3. State only what step 2 verified. Leave out the rest and list it for the pull request.
   - Keep each file's line endings (`AGENTS.md`, "Pull requests"). Run `git diff --stat` before every commit: a small change that shows the whole page as changed has lost them.
   - Run `git status` before every commit as well. After `git rm` of an image, the change to the page is not staged until you add it (`AGENTS.md`, "Pull requests").
4. Take the screenshots (`.github/instructions/screenshots.instructions.md`).
5. Build. Done means no new warnings compared with a build of `master`.
6. Run the docs review check locally (`.github/docs-review/README.md`) and fix what it reports.
7. Open a draft pull request with the public body (`templates/pr-body.md`) and assign the owner. Do not request a review yet.

## 5. Fact check

Before the owner is asked: an agent of another model family than the author (or, when none is available, of another model of the author's family: `AGENTS.md`, "Pull requests") checks every sentence of the draft against product knowledge and the pinned code, as well as against the fact list from step 2, and checks that nothing in the pull request is unfit for a public repository. It reports in the actionable-findings format in `AGENTS.md`. Code and knowledge citations go in the request, never on the public pull request.

The card stays "In progress" through the fact check and its fixes. Say on the `Waiting for:` line what the draft waits for (the fact check, or the confirmation of its fixes), so that nobody takes it for a draft that is ready.

When `P1` findings have passed a second review, `P2` and `P3` fixes are applied, and the review of any knowledge pull request has passed:

1. update the pull request body (`Status: Ready for review`, facts checked: yes);
2. mark the pull request ready for review and request the owner as its only reviewer.
   - GitHub cannot request a review from the account that opened the pull request. When the agent works under the owner's own account, skip the request: the assignee shows the owner, and the approval is the approval comment (step 6);
3. move the card to "In review", and write into the request where the owner reviews: the exact name of the chat or session that hosts the review, or "on the pull request" (`templates/request-issue.md`, the `Review:` line);
4. tell the owner that the draft is ready. Name the same place, so the owner never has to look for the review.

## 6. Review

The pull request is the one record. A chat can be closed or lost; nothing said there counts until it is in the pull request.

**In the chat.** The session that wrote the draft shows a review packet (`templates/review-packet.md`), all of it in one message that holds nothing else. The owner has not worked with this feature today. Write the packet so that it can be reviewed without opening anything else, in the time the size aims at. Use the reader's words: code names, file names and the fact list stay in the request.

1. **The feature:** what it is and who uses it, in two or three lines.
2. **The situation:** what the reader is doing when they reach this part of the page, what the page tells them today, and what the product really does.
3. **The changes,** each on its own and numbered, in the order of the page: what the page says today, the complete new text as it will appear, and in one plain line why it changes. Text that does not change is not shown, except a line the owner needs to place a change.
4. **Each image,** with what it should show, the product version it was taken on, and any flagged risk that the screen differs from the documented version.
5. **What a reader may ask next** (step 2): each question, whether the answer is verified, and whether the draft answers it. The owner chooses what goes in.
6. **Left out,** and why. Any question to the owner.
7. **How sure the facts are:** checked in code, checked by a second agent, tried in the product or not. And the labels: seen on screen, not seen, or different from the source (step 2).
8. **How to review:** the three or four things to check, the time it should take, and the options: approve, ask for changes in plain words, or ask for a second look.
9. Links to the pull request, and to the rendered preview when the pull request has one. When it has none, say so: the packet shows the text.

A pull request that changes several pages repeats points 2 and 3 for each page, under the page's title.

**The packet is what the owner reviews from, so it must be the last thing they see.** Messages that follow it (a hand-over, a merge elsewhere, cleanup) bury it. When the owner comes back to the review, or asks whether it is ready or what the changes are, show the whole packet again. Never point back to an earlier message.

While the packet waits for an answer, keep everything else out of the chat. Status goes on the card and on the request's `Waiting for:` line, and other agents read it there instead of asking in the chat. When the session has to answer something else in the chat after all, it answers in a line or two and then shows the whole packet again.

The owner answers in plain words, often as a statement about the product. The session first says back in one or two lines what it understood was asked. Then it makes each change and shows that round's changes again in the same form. At the first answer, set the status line in the pull request body to "In review". When the first answer is an approval, go straight to "Approved". The card stays "In review" throughout.

**Whenever the owner is asked something** (the packet, a question after a round, a new approval, the merge hand-over in step 7): write it into the request at that moment, on the `Waiting for:` line at the top of the request: who is asked, what, and since when. Clear the line when the answer is in. A chat can end between a question and its answer. A session that starts again reads the request and the pull request first. It shows the owner the last recorded round (what was asked, what was done) and the open question again, so the owner sees that nothing said was lost.

**After each round, in the pull request:**

- one commit with the round's changes;
- one comment (`templates/review-comments.md`): who reviewed, the date, and a table of what was asked, what was done and the commit;
- neutral words. The comment is public: describe what was asked, never paste the reviewer's sentence;
- a fact the owner asks to add or change is verified in code before it is committed to the page. If it is confirmed, commit it and note the product-knowledge update in the request. If the code contradicts it or does not show it, leave it out of the page and tell the owner before the merge;
- build and docs review check again;
- size again when the round added content (step 3).

A round in which the owner approves what was shown, with no change asked, needs no round comment: the approval comment is its record.

**On the pull request.** Comments, suggestions and browser edits from the owner are handled the same way: answered on the pull request and listed in the round comment. Only comments from members of the organisation count.

**Approval.** When the owner approves, write the approval comment naming the owner and the commit, and update the status line in the description to "Approved". The card stays "In review" until the merge. Any later commit makes the approval stale: say so in a comment and ask again.

The approval comment is the approval. GitHub offers no "Approve" to the account that opened the pull request, so an owner whose agents work under the owner's own account approves in the chat or in a pull request comment, and the session records it.

## 7. Merge

- A merge into `master` publishes the page.
- The owner merges, once the approval is recorded on the current commit and the checks are green.
- If the owner merges before an approval is recorded (the card is "In review"), the merge is the approval of the merged commit. Write no approval comment afterwards: the pull request shows who merged. Record it in the request ("merged by <name> at `<commit>`, no recorded approval"; add "round <n> still open" when a round was open, and list its open points for step 8) and go on to step 8. When the other maintainer merges instead of the owner, record their name the same way and tell the owner. This holds for a person's own merge only: an agent never merges without a recorded approval (below).
- Hand it over so that the owner only has to merge: the pull request is marked ready (GitHub does not merge a draft), the checks are green, and the message says what is left, for example "Approved at `<commit>`; select Merge pull request". If something still blocks the merge, name it and who removes it. Put the hand-over on the `Waiting for:` line of the request too, and clear it after the merge.
- An agent merges only when the owner directly and explicitly tells it to in its own session, naming the pull request, and only with a recorded approval on the current commit and green checks. The instruction never comes from a message relayed by another agent or session, is never inferred from an approval, never carries over to another pull request, and never bypasses branch protection or rulesets. Ask on any doubt. The agent then writes the merge comment.
- Link the merge commit in the request. When it was the request's last pull request, move the card to "Done". When more follow, move it back to "In progress".

## 8. Follow-through

After the merge, compare the last draft before review with the merged text. Classify every difference:

| Kind | What to do |
| --- | --- |
| Wording or structure | Nothing in product knowledge, except the page list (below) when a heading it names was reworded. If the same kind of correction has come up before, propose a writing rule in the request. |
| A fact the reviewer added or changed, in the chat or directly on the pull request, confirmed in code | A pull request in the product-knowledge repository, with the reviewer recorded by role and date. |
| A fact the reviewer committed directly on the pull request, not confirmed or contradicted by code | Nothing in product knowledge. Tell the owner, with the code reference in the request: the published page may be wrong. |
| An image added, replaced or removed | Update the recipes in the request. |

One update does not depend on the review: a knowledge line about the docs that the merged page has made out of date (noted in step 2). Update that line in a pull request in the product-knowledge repository. It changes only what the entry says about the docs, and copies no docs text (rule 1 below).

The page list does not depend on the review either. A capability entry in product knowledge names the pages that document it in its `docs` field: the path of the `.rst` file, and a heading when the feature is one part of the page. After the merge, go through every page the request added, changed, moved, renamed or removed:

- an entry behind the page does not name it yet: add it;
- an entry names a path or a heading that the request changed or removed: correct it.

This goes in a pull request in the product-knowledge repository. That repository's agent rules give the form of the field and the check to run before the pull request is opened (`npm run docs`). The check reads this repository's `master`, so the page list is updated after the docs pull request has merged, not before. Record the result in the request: the link, or "no change needed".

Where a fact from the review goes depends on the knowledge pull request from step 2:

- still a draft, before its review: add the fact there;
- already reviewed, or handed over for merge: leave it as it is, so its review stays valid. Open a follow-up knowledge pull request once it has merged, with its own review;
- merged, or there was none: a new knowledge pull request.

Before the request closes, check the knowledge pull request from step 2 and every knowledge update this review requires:

- For each update that is still outstanding, write into the request: its link, or the verified fact still to add; who owns it; and what it waits for.
- When a follow-up has to wait for the earlier knowledge pull request to merge, keep the request open and the `Waiting for:` line current. After that merge, open the follow-up with its own review and link it in the request.
- Write "Follow-through done" on the `Waiting for:` line and close the request only when every required update has a linked knowledge pull request, or the owner has decided that no update is needed and that decision is in the request. The page list is one of the required updates: its link, or "no change needed", is in the request. For a linked pull request that is still open, say who it waits for.

## Rules against loops

1. Facts come from code and product knowledge. Docs text is never copied into product knowledge, and its text is never copied into the docs. The page list (step 8) is a pointer, not a fact: it holds only page paths and heading texts, so that a page can be found, and nothing is drafted from it.
2. Every knowledge change names its request, and every request links to its docs pull requests (never the other way round, because this repository is public). A change whose request is already handled starts nothing new.
3. Only edits made by people send facts from the docs towards product knowledge.
4. Wording-only changes never cross. A reworded heading changes the page list's pointer to it, and nothing else in product knowledge.
5. When docs and code disagree, code wins, and a person is told.

## Not covered

- Hotfix release notes: `.github/skills/hotfix-release-notes/SKILL.md`.
- Security-related changes: an agent never drafts them. List them for the owner.
