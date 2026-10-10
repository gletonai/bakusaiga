# GURU Submission Candidates — bakusaiga overlay

This document tracks packages from the bakusaiga overlay that are mature and unique enough for submission to the [GURU overlay](https://wiki.gentoo.org/wiki/Project:GURU). Submissions should follow the [GURU contribution guide](https://wiki.gentoo.org/wiki/Project:GURU/Information_for_Contributors).

## Ready to submit (no blockers)

| Package | Category | Description | Why it fits |
|---|---|---|---|
| `media-video/mp4analyser` | `media-video` | TkInter MP4/MOV box structure viewer | Unique tool, no equivalent in main tree |
| `dev-embedded/cc65` | `dev-embedded` | 6502 C cross-compiler | Mature, widely used in retro dev |
| `dev-util/kickassembler` | `dev-util` | C64/6502 assembler | Mature retro dev tool |
| `dev-util/relaunch64` | `dev-util` | C64 IDE with debugger | Mature retro dev tool |
| `games-emulation/retrodebugger` | `games-emulation` | 8-bit debugger (C64/VIC20) | Unique, no equivalent in tree |
| `dev-python/nltk` | `dev-python` | Natural Language Toolkit | Major NLP library, surprisingly absent from main tree |
| `media-gfx/mandel` | `media-gfx` | Fractal image generator | Unique visual tool |
| `media-libs/lunasvg` | `media-libs` | SVG rendering library | Mature, actively maintained |
| `net-libs/usockets` | `net-libs` | Networking library (C) | Mature, dependency for several projects |

## Ready after minor polish

| Package | Category | Description | Blocker |
|---|---|---|---|
| `dev-python/aider-chat` | `dev-python` | AI pair programming CLI | Verify all runtime deps are in main tree |
| `dev-python/litellm` | `dev-python` | LLM proxy/gateway | Verify all runtime deps are in main tree |
| `dev-python/dataclasses-json` | `dev-python` | JSON serialization for dataclasses | No blockers; just needs submission |
| `dev-python/flask-limiter` | `dev-python` | Rate limiting for Flask | No blockers; just needs submission |
| `dev-python/griffe` | `dev-python` | Python API introspection | No blockers; just needs submission |
| `dev-python/hydra-core` | `dev-python` | Structured config framework (Meta) | No blockers; just needs submission |
| `dev-python/limits` | `dev-python` | Rate limiting library | No blockers; just needs submission |
| `dev-python/omegaconf` | `dev-python` | YAML-based structured configs | No blockers; just needs submission |
| `dev-python/pycryptodomex` | `dev-python` | Standalone crypto library | No blockers; just needs submission |
| `dev-python/sounddevice` | `dev-python` | PortAudio Python bindings | No blockers; just needs submission |
| `dev-python/ultralytics` | `dev-python` | YOLO object detection framework | No blockers; just needs submission |
| `media-video/djv` | `media-video` | Professional video review/player | Verify all runtime deps are in main tree |
| `dev-vcs/gitte` | `dev-vcs` | GTK4/libadwaita Git client for GNOME | Verify full build on amd64 |
| `net-misc/searxng` | `net-misc` | Privacy metasearch engine | Now tracks `net-misc/searxng` in ::guru (2026-08-01); keep local enhanced variant |
| `sci-ml/torchaudio` | `sci-ml` | PyTorch audio toolkit | Verify torch ecosystem deps |
| `dev-util/ghidra` | `dev-util` | Software reverse engineering framework (source build) | 1. Depends on `eclass/gradle.eclass` being submitted alongside it, since that is what serves its several hundred Maven artifacts offline<br>2. Upstream publishes no source release asset, so the source is a GitHub tag archive<br>3. `USE=z3` additionally needs `sci-mathematics/z3[java]` |

## Needs cleanup before submission

| Package | Category | Description | Blockers |
|---|---|---|---|
| `app-misc/hermes-agent` | `app-misc` | Self-improving AI agent | 1. `daytona-sdk`, `matrix-nio`, `modal`, `edge-tts` need ebuilds or USE flags removed<br>2. Remove `pip install` fallbacks from `pkg_postinst`<br>3. Simplify IUSE to tree-available deps only |
| `dev-python/valkey` | `dev-python` | Valkey Python client | Needs `dev-libs/libvalkey` submitted first |
| `acct-group/searxng` | `acct-group` | Group for SearXNG | Pair with `acct-user/searxng`; only useful if SearXNG itself is submitted |
| `acct-user/searxng` | `acct-user` | User for SearXNG | Pair with `acct-group/searxng`; only useful if SearXNG itself is submitted |
| `dev-libs/libvalkey` | `dev-libs` | Valkey C client library | No blockers, but should be submitted as a pair with `dev-python/valkey` |
| `dev-python/sentence-transformers` | `dev-python` | Sentence embeddings library | Heavy ML dep stack; verify all are in tree |
| `media-libs/openusd` | `media-libs` | Pixar Universal Scene Description | Complex build system; verify all deps in tree |
| `app-misc/openclaw` | `app-misc` | Multi-channel AI assistant and agent gateway | 1. `npm install` at build time requires `RESTRICT="network-sandbox"`; needs vendored `node_modules` or offline dependency resolution before GURU<br>2. Build uses Corepack-provided npm via `net-libs/nodejs[corepack]`<br>3. Native npm packages (`koffi`, `tree-sitter`, `sqlite-vec`, `playwright-core`, etc.) need system-library verification<br>4. Aggregate dependency licenses for bundled runtime |
| `dev-python/ghidriff`, `dev-python/ghidrecomp` | `dev-python` | Ghidra binary diffing and bulk decompilation | Both are GPL-3 and would need `pyghidra` (and `mdutils` for ghidriff) submitted with them; `pyghidra` is a duplicate of what Ghidra already bundles |
| `dev-util/ghidra-mcp`, `dev-python/ghidra-mcp-bridge` | `dev-util` / `dev-python` | Ghidra served to MCP clients, and its Python bridge | One repository producing two artifacts; blocked on `dev-util/ghidra` like the extensions, and the bridge needs `mcp` <2 - the 1.30.0 added here, against ::guru's 1.28.1 |
| `dev-util/recoverjumptable` | `dev-util` | Jump-table recovery script | A commit pin, and upstream's own script wrapped in an extension because Ghidra only finds system-wide scripts inside a module |
| `dev-python/il2cpp-ghidrah` | `dev-python` | Symbol recovery for Unity IL2CPP binaries | Needs TurboHeader, Il2CppDumper and Cpp2IL at runtime, none of them packaged |
| `dev-util/ghidra-*` (8 extensions) | `dev-util` | Ghidra loaders and analyzers, built with `eclass/ghidra-extension.eclass` | Blocked on `dev-util/ghidra` landing first; `ghidra-golang-analyzer` also needs a Ghidra built with `bsim`. Five further extensions were left unpackaged entirely because upstream grants no licence |
| `dev-java/flatlaf`, `dev-java/h2`, `dev-java/jython` | `dev-java` | Runtimes pinned to the versions Ghidra declares | Only meaningful alongside `dev-util/ghidra`, and each pins an older version than other overlays carry (jython 2.7.4 vs pentoo's 2.7.5), so GURU would likely prefer the dedup dropped rather than a second version |
| `dev-util/kimi-code` | `dev-util` | Moonshot AI command-line coding agent (source build) | 1. `pnpm install` at build time requires `RESTRICT="network-sandbox"`; needs vendored `node_modules` or offline dependency resolution before GURU<br>2. Build uses Corepack-provided pnpm via `net-libs/nodejs[corepack]`<br>3. Native optional dependencies (`node-pty`, `@mariozechner/clipboard`) need verification |

## Borrowed from other overlays (update/verify before submitting)

These packages already exist in other overlays but might benefit from being in GURU for wider distribution. Check if they meet GURU quality standards and if upstream versions are current.

| Package | Current Source | Notes |
|---|---|---|
| `app-accessibility/whisper-cpp` | GURU | Verify if our version is newer |
| `app-misc/ani-cli` | GURU | Verify if our version is newer |
| `app-misc/tealdeer` | GURU | Verify if our version is newer |
| `dev-python/docstring-parser` | GURU | Verify if our version is newer |
| `dev-python/fastapi` | GURU | Verify if our version is newer |
| `dev-python/jiter` | GURU | Verify if our version is newer |
| `dev-python/openai` | GURU | Verify if our version is newer |
| `dev-python/steam` | GURU | Verify if our version is newer |
| `dev-python/tiktoken` | GURU | Verify if our version is newer |
| `dev-util/codex` | GURU | Verify if our version is newer |
| `dev-python/jpype` | GURU | GURU carries 1.6.0; ours is the 1.5.2 that `pyghidra` pins exactly and that Ghidra ships jpype1 wheels for |
| `dev-python/mcp` | GURU | GURU carries 1.28.1; we now also carry 1.30.0, which satisfies every consumer in the overlay - calibre-full-mcp and ghidra-mcp-bridge need <2 while anthropic and hermes-agent are unconstrained |
| `dev-util/rz-ghidra` | GURU | GURU carries 0.8.0, ours is 0.9.0; prefer GURU's unless the newer version is wanted |
| `games-emulation/dosbox-x` | GURU | Verify if our version is newer |
| `games-util/xone` | GURU | Verify if our version is newer |
| `dev-python/anthropic` | ha-bleeding-edge | Consider migrating to GURU |
| `media-gfx/rnote` | stuff | GTK4/libadwaita Rust note-taking app; verify build + deps in main tree |
| `dev-python/whitenoise` | inode64 | Consider migrating to GURU |
| `net-wireless/hcxtools` | pentoo | Consider migrating to GURU |

## Not suitable for GURU

| Package | Reason |
|---|---|
| `dev-vcs/gitkraken` | Proprietary binary |
| `media-gfx/weasis-bin` | Proprietary binary |
| `app-misc/tmog-bin` | Proprietary binary (Plummers' Software LLC) |
| `games-fps/vkQuake` | Already in GoGoOverlay |
| `media-video/vkcube` | Trivial Vulkan demo |
| `app-admin/keepassxc` | Already in main Gentoo tree |
| `app-accessibility/speech-dispatcher` | Already in main Gentoo tree |
| `dev-python/antlr4-python3-runtime` | Already in main Gentoo tree |
| `dev-python/importlib-resources` | Already in main Gentoo tree |
| `dev-util/kernelshark` | Already in main Gentoo tree |
| `media-libs/plutovg` | Already in main Gentoo tree |
| `sci-ml/ollama` | Already in main Gentoo tree |
| `media-libs/sdl2-mixer` | Already in main Gentoo tree |
| `sci-ml/pytorch` | Already in main Gentoo tree |

## Submission checklist

Before filing a bug at https://bugs.gentoo.org/:

- [ ] Verify the package is **not** in the main Gentoo tree (`eix <category>/<package>`)
- [ ] Verify the ebuild follows [Gentoo devmanual](https://devmanual.gentoo.org/) conventions
- [ ] Ensure `metadata.xml` has `<use>` documentation for all non-standard USE flags
- [ ] Run `repoman full` (or equivalent QA checks) in the package directory
- [ ] Confirm all runtime dependencies are available in either the main tree or GURU
- [ ] Test build with `FEATURES=test` enabled
- [ ] Generate a valid `Manifest`
- [ ] Write a concise description of what the package does and why it belongs in GURU

## How to submit

1. Go to https://bugs.gentoo.org/
2. File a bug under **"GURU — New Package"**
3. Attach:
   - `<package>-<version>.ebuild`
   - `metadata.xml`
   - `Manifest`
   - Any `files/` directory contents (patches, desktop files, etc.)
4. Wait for a GURU maintainer review
5. Address any QA feedback
6. Once approved, the maintainer commits it to GURU

---

*Last updated: 2026-10-10*
