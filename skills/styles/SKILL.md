---
name: styles
description: Show the Video Factory styles - what each reel and carousel style is and what it looks like. Use when the user asks which video styles exist, "show me the styles", "what can Video Factory make", or is choosing how their reel should look.
---

# Video Factory styles

The styles ship with this plugin: `${CLAUDE_PLUGIN_ROOT}/assets/styles.json`. Quote this path in commands: it may
contain spaces.

1. Read `styles.json`. Show the styles grouped by what the user starts from:
   - **Reels from your camera takes** (`raw-video`) and **carousels** (`topic`).
   One line each: name + blurb, in the user's language.
2. Describe what a style looks like from its blurb, in your own words. The plugin ships no preview images: the
   Video Factory app shows a preview of every style in its own style gallery.
3. Then check whether they can make one: follow `${CLAUDE_PLUGIN_ROOT}/skills/make/check.md`.
   - ready → their app may have more styles than these (their own): `vfctl styles` lists them; show only the
     `raw-video` and `topic` ones. Offer to
     start one with the **make** skill.
   - anything else → tell them what `check.md` says, once, link exactly as written. Offer the **plan**
     skill meanwhile (a complete reel plan works without the app).
