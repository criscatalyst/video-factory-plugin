---
name: styles
description: Show the Video Factory styles - what each reel and carousel style is and what it looks like, with previews when they are at hand. Use when the user asks which video styles exist, "show me the styles", "what can Video Factory make", or is choosing how their reel should look.
---

# Video Factory styles

The list of styles ships with this plugin, in `assets/styles.json` at the plugin's root (two folders up from
this skill's folder). Quote paths in commands: they may contain spaces.

1. First check whether Video Factory is on this Mac: follow `check.md` in the **make** skill's folder, but say
   nothing to the user yet.
2. **ready** → their own app has the full list and a preview of every style: `vfctl styles`. Keep only the
   `raw-video` and `topic` styles. Each one may have `preview_image` (four moments of the reel side by side),
   `preview_video` (9 seconds of it) or `preview_slides` (a carousel's slides): local files of the app.
3. Anything else → read `styles.json`. If the plugin also has an `assets/previews/` folder at its root (the
   version on GitHub does), a style's `preview` field is its file or folder, relative to `assets/`.
4. Show the styles grouped by what the user starts from: **reels from your camera takes** (`raw-video`) and
   **carousels** (`topic`). One line each: name + blurb, in the user's language.
5. Previews: when there are some, show the ones the user asks about (read the image so it appears in the
   conversation, or `open` it; `open` the video). When there are none, describe the style from its blurb, in
   your own words: the Video Factory app shows every style in its own gallery.
6. Then: **ready** → offer to start one with the **make** skill. Anything else → tell them what `check.md`
   says, once, and offer the **plan** skill meanwhile (a complete reel plan works without the app).
