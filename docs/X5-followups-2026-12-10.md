# X5 follow-ups to confirm

- Date: 2026-12-10
- Build: HookLink X5 (6.0) @aff6d33 (`CHANGELOG.md:3`)
- Engine pin: `dsi-hub/nxnative@hooklink e2bfeee78` (full repo, branch and commit in `Resources/engine.json:2-4`). Note: the object is absent locally per audit; verification needs a fetch and/or a device run, which is the owner's call.
- Status: every item below is unchecked. This document confirms nothing; tick an item only when the named device/log evidence is attached.

## 1. 8 GB iPhones closing after the opening movie (issue 11)

- [ ] Claim: "the shaders are read straight from the app instead of copied into memory, the startup preparation stops early when memory runs low, and the startup shader limit starts lower on these phones" (`CHANGELOG.md:36`). The README status table says the 8 GB iPhone 17 "closed after the opening movie on X4 (issue 11); X5 uses less memory at startup there, not yet confirmed" (`README.md:29`).
- Device/log needed: the affected 8 GB iPhone 17, running X5.
- Evidence to collect: whether the game still closes after the opening movie; the unedited exported game log for that session (Extras → Export game log), which also names the exact build (`CHANGELOG.md:16`); device model and iOS version; how far startup got (any startup/memory lines in the log).

## 2. Places loading without parts on 12 GB iPhones

- [ ] Claim: on 12 GB iPhones places loaded without parts of them (Pedestal of Time missing, Kakariko's buildings not loading, falling through the ground outside Castle Town, a grotto without its enemies, closes in Kakariko); X5 no longer copies the shaders and its startup preparation "keeps more memory free". The same entry ends: "It has not been tested on that phone yet: if a place still loads without parts, please send the log." (`CHANGELOG.md:37`)
- Device/log needed: the reporting 12 GB iPhone 17 Pro Max (`CHANGELOG.md:37`).
- Evidence to collect: a run through the named symptoms (Pedestal of Time, Kakariko's buildings, ground outside Castle Town, a grotto's enemies, loading Castle Town and the Temple of Time); if any symptom recurs, the unedited exported game log for that session, exactly as the entry asks.

## 3. Warp, the second frame generation engine

- [ ] Claim: with frame generation on, Settings → Game offers *MetalFX* (the default) or *Warp*, nxnative's own engine; "Both pause in menus and while frames drop", and a device on iOS 26 whose GPU lacks MetalFX frame interpolation "now gets frame generation through Warp, instead of none" (`CHANGELOG.md:14-15`).
- Device/log needed: a MetalFX-capable iPhone to select Warp against the MetalFX default; and, for the second sentence, a device on iOS 26 whose GPU lacks MetalFX frame interpolation.
- Evidence to collect: Settings → Game showing Warp selected with frame generation on; behaviour in menus and while frames drop; whether in-between frames appear (including where MetalFX's looked wrong, per `CHANGELOG.md:14`); the unedited exported game log for that session.

## 4. GPU occlusion still experimental and off by default

- [ ] Claim: "GPU occlusion is still experimental and off by default" (`CHANGELOG.md:44`), carried unchanged from X4 (`CHANGELOG.md:84`) and X3 (`CHANGELOG.md:126`: "GPU occlusion is still experimental. If you turn it on and objects flicker or vanish, turn it back off.").
- Device/log needed: a supported iPhone on a fresh/default install to check the default; an opt-in session only if a tester chooses to enable it.
- Evidence to collect: the setting's state by default (a screenshot or settings note); if enabled for a test, whether objects flicker or vanish, plus the exported game log for that session.

## 5. iPhone 16 Pro / 16 Pro Max not tested

- [ ] Claim: "Not tested yet; 8 GB of memory, so the game may close in busy areas" (`README.md:30`; the requirements list likewise calls the iPhone 16 Pro / Pro Max "untested" at `README.md:68`).
- Device/log needed: an iPhone 16 Pro or 16 Pro Max (A18 Pro) running X5.
- Evidence to collect: a first play session reaching busy areas, noting whether the game closes there; the unedited exported game log for that session; device model and iOS version.
