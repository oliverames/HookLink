---
name: verify
description: Run targeted local verification for HookLink changes before committing.
---

# Verify HookLink

Run targeted checks for what changed before committing or handing off.

## Steps

1. Run the project checks:
   ```bash
   swift build
swift test
   ```
2. If app bundle or icon scripts changed, run `./scripts/make_app.sh` and verify the built `.app` launches cleanly.
3. Report the exact commands run, exit codes, and observed output.
