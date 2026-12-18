# Review instructions

Failure in this repo means broken URL/hook routing, broken macOS app bundling (`scripts/make_app.sh`), or Swift build regressions. Those are always Important.

- Every claim about behavior needs a file path and line number as evidence.
- If a bug is part of a pattern, name the pattern so every call site gets fixed.
- When changing `Package.swift` or app scripts, verify `scripts/make_app.sh` still produces a valid bundle.
- Skip lockfiles and anything `swift test` or `swift build` already checks.
- Style and naming are a Nit. Report five of those at most.
