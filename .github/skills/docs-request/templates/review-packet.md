# Template: the review packet

Shown to the owner in the chat by the session that wrote the draft, all in one message (`../SKILL.md`, step 6).

- Write for a person who has not worked with this feature today, and who reviews from this message alone.
- Use the reader's words. No code names, no file names, no fact list: those are in the request.
- Keep it to what the owner can read in the time the size aims at (5, 15 or 30 minutes).
- Several pages in one pull request: repeat "The situation" and "The changed section" for each page, under the page's title.

```markdown
## Review: <page title> — <what changes, in a few words>

Size <S | M | L>: about <5 | 15 | 30> minutes. Pull request: <link>. Preview: <link | none: the text is shown below>.

### The feature
<two or three lines: what it is, who uses it>

### The situation
<what the reader is doing when they reach this part of the page>
- The page says today: <one line>
- The product does: <one line>

### The changed section
<the whole section as it will appear. After each changed paragraph, a note in italics:>

*[Before: <what it said, or "new">. Why: <what the product does, in plain words>.]*

### Images
- <the image, described in a few words>: <what it should show>. Taken on version <version>. <"Matches the documented version" | what may differ>

### What a reader may ask next
| Question | Verified answer | In this draft |
| --- | --- | --- |
| <for example: can it be undone?> | <the answer in one line, or "not verified"> | <yes | no: proposed to add | no: proposed to leave out, because ...> |

### Left out
- <statement, and why; or "nothing">

### How sure the facts are
- Checked in the product's code: <yes, for the released version | what was not>
- Checked by a second agent of another model family: <yes | pending>
- Tried in the product: <yes, on version <version> | no>

### How to review
Check:
1. Is each change true, as you know the product?
2. Would the reader know what to do next?
3. Is anything missing, or said that should not be public?

Then answer with one of:
- **Approve.**
- **Change:** say what, in your own words. I make the change and show the section again.
- **Second look:** name the person.
```

After a round: first say back in one or two lines what you understood was asked. Then show the changed section again in the same form, with notes only on that round's changes, and the new size when it has changed.
