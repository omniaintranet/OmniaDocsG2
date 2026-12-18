# Template: the review packet

Shown to the owner in the chat by the session that wrote the draft, all in one message (`../SKILL.md`, step 6).

- Write for a person who has not worked with this feature today, and who reviews from this message alone.
- Use the reader's words. No code names, no file names, no fact list: those are in the request.
- Keep it to what the owner can read in the time the size aims at (5, 15 or 30 minutes).
- The message holds the packet and nothing else. Progress news goes in a message before it.
- Several pages in one pull request: repeat "The situation" and "The changes" for each page, under the page's title. Number the changes through, so the owner can answer "change 5".
- When the owner comes back to the review, or asks what the changes are: show the whole packet again. Never point back to an earlier message.
- While the packet waits for an answer, nothing else goes in the chat: status goes on the request. If the session has to answer something else in the chat after all, it answers in a line or two and then shows the whole packet again.

```markdown
## Review: <page title> — <what changes, in a few words>

Size <S | M | L>: about <5 | 15 | 30> minutes. Pull request: <link>. Preview: <link | none: the text is shown below>.

### The feature
<two or three lines: what it is, who uses it>

### The situation
<what the reader is doing when they reach this part of the page>
- The page says today: <one line>
- The product does: <one line>

### The changes
<each change on its own, in the order of the page. Text that does not change is not shown, except a line the owner needs to place a change.>

**1. <the change, in a few words>**
- Before: "<the text on the page today>" <or: nothing, this is new>
- New: "<the complete new text, as it will appear; an image is named where it sits>"
- Why: <what the product does, in one plain line>

**2. <...>**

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
- Checked by a second agent of another model family: <yes | by another model of the author's family, because <reason> | pending>
- Tried in the product: <yes, on version <version> | no>
- Labels: <all seen on screen | not seen on screen, taken from the source: which | the screen and the source differ: both wordings, and a question to confirm the screen's>

### How to review
Check:
1. Is each change true, as you know the product?
2. Would the reader know what to do next?
3. Is anything missing, or said that should not be public?

Then answer with one of:
- **Approve.**
- **Change:** say what, in your own words. I make the change and show it again.
- **Second look:** name the person.
```

After a round: first say back in one or two lines what you understood was asked. Then show that round's changes in the same form (Before is the text of the last round), and the new size when it has changed.
