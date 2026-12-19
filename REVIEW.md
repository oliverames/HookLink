# Review instructions

Failure in this repo means a broken dump-to-iPhone build pipeline (the `build_ipa_from_nsp.py` run in `Sources/HookLink/Model.swift:317`, the `devicectl` copy in `copyToPhone`), an engine pin in `Resources/engine.json` that points at a missing or untested nxnative commit, broken app bundling (`scripts/make_app.sh`), or game data and anything made from it reaching the repository or a release. Those are always Important.

- Every claim about behavior needs a file path and line number as evidence.
- If a bug is part of a pattern, name the pattern so every call site gets fixed.
- When `Resources/engine.json` changes, check that the commit is on the `hooklink` branch of the engine repository and that the change notes say how it was tested on a phone.
- The engine updater hard-resets only HookLink's own checkout (`Sources/HookLink/Updates.swift`); flag any change that could touch an engine folder set through `HOOKLINK_ENGINE` or Settings.
- Never accept dumps, keys, IPAs, shader caches, or other generated game files; `.gitignore` lists them.
- Skip build output and anything `swift build` already checks.
- Style and naming are a Nit. Report five of those at most.
