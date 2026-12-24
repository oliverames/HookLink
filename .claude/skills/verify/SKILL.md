---
name: verify
description: Verify HookLink changes with the build and launch check on GitHub's macOS runners. Use before committing, when asked to verify or check a change, or before handoff in HookLink (Mac SwiftUI app that builds the iPhone IPA from a player's dump with a pinned nxnative engine).
---

# Verify HookLink

The package has no test target, so verification is a build plus a launch check, and the workflow does both.

Tests and builds run on GitHub's macOS runners, not on Oliver's Macs. Don't run `swift test`, `xcodebuild test`, `make test` or the check script on a local Mac.

## Steps

1. Commit on a branch, push it and open a pull request. `ci.yml` runs the checks on macOS 27 with the newest Xcode GitHub offers:
   ```bash
   gh pr create --repo oliverames/HookLink --fill
   gh pr checks --repo oliverames/HookLink --watch
   ```
   For a branch without a pull request, use `gh workflow run ci.yml --repo oliverames/HookLink --ref <branch>`.
2. When a check fails, read it with `gh run view <run-id> --repo oliverames/HookLink --log-failed`, fix it and push again.
3. When `Resources/engine.json` changes, confirm the pinned commit is on the named branch. `git ls-remote https://github.com/dsi-hub/nxnative.git hooklink` shows the branch head; if the pin is older than the head, run `git fetch origin hooklink && git merge-base --is-ancestor <commit> FETCH_HEAD` in an engine checkout.
4. A full IPA build takes hours and needs the owner's dump and phone, so run it only when asked. To test against a local engine, use `HOOKLINK_ENGINE=/path/to/nxnative swift run`.
5. Report the run link and its result.
