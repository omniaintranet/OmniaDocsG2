---
applyTo: "**/*.rst,**/*.png"
---

# Screenshots in the Omnia documentation

Every image in this repository is published to customers. These rules apply to anyone, person or agent, who adds, replaces or removes one.

## When to add an image

- One image per screen or dialog the reader must recognise. None for decoration.
- Replace an existing image only when the screen has changed, or when the owner chooses a replacement because the published image shows something it should not. Every replacement must pass the checks under "Before it is pushed".
- Taking an image off a published page without a replacement is the owner's decision, also when the image shows something it should not. Ask before the pull request is drafted, and for each image: replace it, remove it, or keep it for now. In a docs request the question goes in the request with the split (the docs-request skill, step 3).
- A section and its images are reviewed together, in the same pull request.

## Where it is taken

- On the demo environment set aside for documentation screenshots. Your setup's own instructions name it; its address and accounts are never written in this repository.
- One screenshot run at a time on that environment.

## What may be changed there

- **Read only by default.** Open pages, panels, dialogs and drop-downs. Leave with Cancel, Close or Esc. Never Save, Publish, Apply or Delete, and never confirm a dialog.
- **Opening an editor is not reading.** A control that opens something for editing, such as "Open editor", can check the item out to your account and save a draft at once, before anything is typed: the item is then changed and locked for other people. Use such a control only inside the area set aside for documentation (below). When the image must show an editor, show it on a page in that area. If an editor was opened anywhere else, record it on the ledger and tell a maintainer; undo it only with their approval.
- **A state that must be shown** (a filled-in setting, a page, an item) is set up only inside the area that environment has set aside for documentation, and only where your setup's instructions allow it.
- Everything created is given a realistic name that fits the demo environment, never "test" or an agent label, so that it can be shown. It is listed on a ledger so that it can be retaken or removed.
- Demo items that exist only for the whole environment, such as targeting personas, may be created where your setup's instructions explicitly allow it. They follow the rule above.
- Anything else outside that area is changed only with a maintainer's approval, changed back after the image is taken, and recorded on the ledger.

## Product version

- Read the installed product version before each run and record it in the docs request.
- **The feature or setting is missing** (the environment is older than the page): take no image. List it as pending in the pull request.
- **The environment runs another version than the page describes:** take the image anyway. Compare the code of the shown screen between the release line the page describes and the environment's build, and record the result in the request. Compare everything the image shows: titles, fields and options, and also the texts on the screen, such as descriptions and help texts. If the shown panel may differ, flag it for the reviewer in the request, in the review packet and in the pull request body. It does not block the image.
- **Finding the commit of the environment's build:** a version with no git tag in the source repository can still be tied to a commit. The build system tags the build of each version (`v_<version>`), and that build names its commit. Look there before you conclude that the build cannot be tied; your setup's instructions say how to read it.
- **The environment's build cannot be tied to a commit** (neither the source repository nor the build system has a tag for the version): compare with the nearest earlier build that can be. Say in the request which build was used, and flag the image as "may differ" for the reviewer. Never write that it matches.
- Name the file with the version the page describes.

## How it is taken

- The panel or dialog, not the whole window. No browser frame, tabs or address bar.
- Window 1440 × 900, scale 100 %, English user interface, light colour scheme.
- The image keeps the size the panel has on screen. Scale down only a very wide panel.
- If the screen does not show what the text says, stop and report it in the docs request. Either the text or the knowledge is wrong.

## Style

- PNG with a 1 px black border, added with the tool:
  `python -I .github/skills/docs-request/tools/add-border.py <raw.png> <final.png> [max width]`
- Stored next to the page's `.rst` file.
- Named `<topic>-<detail>-<version>.png`, with the version as digits, for example `workspace-settings-menu-712.png`. Existing files keep their names.
- No arrows or other marks drawn on the image. No blurring: choose a panel that does not show what must be hidden.
- Alt text on every image: what the image shows, in one short sentence.

## Before it is pushed

**People.** Only accounts from the demo environment's own directory may appear: they are fictive people, and their names, pictures and addresses may be shown. Your setup's instructions say how to recognise them. An account from anywhere else, such as a guest or a real work account, stops the image.

**Also stops the image:**

- the address of the environment or of any internal system;
- content that is not demo data;
- demo content named after a real company or a real person from outside the demo environment, for example a persona or a group carrying a company's name. Frame the image without it, or show a state you set up yourself in the area set aside for documentation. Never rename or change existing content to make it fit. Names that are part of the product's own screens, such as a connected service, are fine;
- notifications, bookmarks or other traces of the person or agent who took it.

**How to check:**

1. Before capture, read the text of the element and look for addresses, host names, ids and names.
2. After capture, look at the image itself: pictures and text inside images are not in the element's text.
3. Every image is shown to the reviewer in the review packet.

## So that it can be taken again

Write a recipe for each image in the docs request, never in this repository:

- the file and what it shows;
- the role used (never an account name);
- the path in the product, in the product's words. Where it saves a search, add the address of the screen from after the host name: never the host name itself;
- the steps, and the element by its role and name;
- the window settings;
- the state that was set up, by its ledger entry, or "none";
- the product version it was taken on, and the result of the version comparison.

The recipe is how the image is retaken when the screen changes.
