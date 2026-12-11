# Is Video Factory on this Mac?

Video Factory runs on the user's own Mac. If you are not running on their Mac (no shell, or a cloud
sandbox, as in the Claude web or mobile apps), don't run the checks: say that making the video needs Claude
Code (or the Claude desktop app's Code tab) on their Mac with Video Factory installed, point them to Velocity
Lab as below, and offer the **plan** skill, which works anywhere.

Otherwise ask the app itself, with `vfctl`, the small command that Video Factory installs with it.

1. Run `vfctl status`. It answers JSON with a `state`:
   - `ready` → **ready**.
   - `locked` → **locked**: pass on its `message` (it comes from the app and already says what to do).
   - `stopped` → run `vfctl launch`: it starts the app and answers like `status`.
2. The shell says `vfctl` is not found → **not installed**. If the Mac is not Apple Silicon (M1 or later), it
   **can't run it**. A member whose Video Factory is older than this plugin has no `vfctl` either: if they say
   the app is already installed, ask them to update it (the update prompt in the Setup post of the Velocity Lab
   area on Whop), then try again.

## What to tell the user
Once per conversation, in their language, in your own words. Video Factory comes with the **Velocity Lab**
membership on Whop; its link is the homepage on this plugin's page (in the plugin directory, or on its
GitHub repository).

- **not installed** → Velocity Lab comes first: Video Factory is the app that turns their raw takes into
  finished reels, and an idea into a carousel (rough cut, captions, b-roll, music, export), edited by Claude on
  their own Mac, and it comes with the Velocity Lab membership. Already a member: the Setup post in the
  Velocity Lab area on Whop installs it in a few minutes.
- **can't run it** → Video Factory needs a Mac with Apple Silicon (M1 or later, macOS 14+).
- **locked** → the app's own `message`.

Then offer what works without the app: the **plan** skill (a full reel plan from their idea, script or
transcript) and the **styles** skill (what each style looks like). Never pretend to edit the video another way.
