# Templates: the pull request comments that record a review

Written by the session that hosts the review. The comments are public: describe what was asked in neutral words, and never paste the reviewer's sentence from a chat.

## After each review round

```markdown
### Review round <n> — <reviewer name>, <date> (in chat | on the pull request)

| # | Asked | Done | Commit |
| --- | --- | --- | --- |
| 1 | Shorten the introduction | Cut to two sentences | `<short sha>` |
| 2 | Step 2: the setting is found under another menu | Verified in code and corrected | `<short sha>` |
| 3 | Remove the last image | Removed, file deleted | `<short sha>` |

Open after this round: <questions or items not done, or "none">
Checks after this round: build <ok>, docs review check <ok>
Size after this round: <unchanged | now <S | M | L>, about <n> changed words>
```

## Approval

```markdown
**Approved by <reviewer name>, <date> (in chat | on the pull request), at `<short sha>`.**
```

This comment is the approval. GitHub offers no "Approve" to the account that opened the pull request. When the owner approves what was shown and asks for no change, it is also the whole record of that round: no round comment is needed.

A later commit makes it stale. Then add:

```markdown
The approval of <date> does not cover the current commit (`<short sha>` added: <what>). Waiting for a new approval.
```

## Takeover or second look

```markdown
Review taken over by <name> from <name>, <date>.
```

```markdown
Second look asked from <name> by <name>, <date>: <what to look at>.
```

## Merge by an agent

Only when the owner told the agent to merge this pull request, in the agent's own session.

```markdown
Merged on <reviewer name>'s instruction of <date>, at `<short sha>`; merge commit `<short sha>`.
```
