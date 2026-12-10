---
applyTo: "**/*.rst,**/*.png"
---

# Screenshots in the Omnia documentation

Every image in this repository is published to customers. These rules apply to anyone, person or agent, who adds or replaces one.

## When to add an image

- One image per screen or dialog the reader must recognise. None for decoration.
- Replace an existing image only when the screen has changed.
- A section and its images are reviewed together, in the same pull request.

## Where it is taken

- On the demo environment set aside for documentation screenshots. Your setup's own instructions name it; its address and accounts are never written in this repository.
- Read the installed product version before each run and record it in the docs request.
- If the environment does not have the feature yet, take no image. List it as pending in the pull request.
- Open pages, panels and dialogs; do not save changes. The rules for setting up a state that must be shown are in your setup's instructions for that environment.

## How it is taken

- The panel or dialog, not the whole window. No browser frame, tabs or address bar.
- A fixed window size, 100 % zoom, English user interface.
- If the screen does not show what the text says, stop and report it in the docs request. Either the text or the knowledge is wrong.

## Style

- PNG, with a thin black border.
- Stored next to the page's `.rst` file.
- Named `<topic>-<detail>-<version>.png`, for example `workspace-settings-menu-712.png`.
- No arrows or other marks drawn on the image.
- Alt text on every image: what the image shows, in one short sentence.

## Before it is pushed

Check each image for anything that must not be public:

- real names, pictures or e-mail addresses of people who are not demo personas;
- addresses of tenants or internal systems;
- content that is not demo data;
- notifications, bookmarks or other traces of the person or agent who took it.

## So that it can be taken again

Write a recipe for each image in the docs request: the path in the product, the steps, the element, the role used and the product version. The recipe is how the image is retaken when the screen changes.
