---
name: verify
description: Run targeted local verification for HookLink changes. Use before committing, when asked to verify or check a change, or before handoff in HookLink (Mac SwiftUI app that builds the iPhone IPA from a player's dump with a pinned nxnative engine).
---

# Verify HookLink

Run only the checks that cover what changed, then report them. The package has no test target, so verification is a build plus a launch check. Wrap builds in `apple-development:apple-dev`'s `build-slots/scripts/slot-run.sh`:

```bash
SLOT=~/Developer/Projects/personal-plugins/plugins/apple-development/skills/apple-dev/build-slots/scripts/slot-run.sh
```

## Steps

`scripts/check.sh` is the pre-PR gate: it runs every fast check (on Linux too) and the cloud Stop hook runs it before a session ends.

1. Build the app and its bundle:
   ```bash
   "$SLOT" HookLink swift build
   "$SLOT" HookLink ./scripts/make_app.sh
   ```
2. Launch the bundle, confirm it stays running, then quit it:
   ```bash
   open dist/HookLink.app && sleep 5 && pgrep -x HookLink && osascript -e 'quit app "HookLink"'
   ```
3. When `Resources/engine.json` changes, confirm the pinned commit is on the named branch. `git ls-remote https://github.com/dsi-hub/nxnative.git hooklink` shows the branch head; if the pin is older than the head, run `git fetch origin hooklink && git merge-base --is-ancestor <commit> FETCH_HEAD` in an engine checkout.
4. A full IPA build takes hours and needs the owner's dump and phone, so run it only when asked. To test against a local engine, use `HOOKLINK_ENGINE=/path/to/nxnative swift run`.
5. Report the exact commands, exit codes, and observed output.
