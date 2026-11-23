# bakusaiga Overlay — Complete Ebuild Inventory

**Generated:** 2026-11-23  
**Total ebuilds:** 190  
**Distinct packages:** 187  
**Categories:** 27  
**Repository:** `ssh://git@github.com/gletonai/bakusaiga.git`  
**Masters:** gentoo guru (priority 50, quality: experimental, status: unofficial)

---

## Categories & Package Counts

| Category | Ebuilds | Description |
|----------|---------|-------------|
| acct-group | 4 | System group definitions |
| acct-user | 3 | System user definitions |
| app-accessibility | 3 | Accessibility tools |
| app-emulation | 1 | Emulators |
| app-misc | 10 | Miscellaneous applications |
| dev-cpp | 1 | C++ libraries |
| dev-java | 5 | Java libraries |
| dev-libs | 1 | Development libraries |
| dev-python | 82 | Python packages |
| dev-util | 25 | Development tools |
| dev-vcs | 2 | Version control |
| games-action | 6 | Action games |
| games-emulation | 3 | Emulator tools |
| games-fps | 2 | FPS games |
| games-simulation | 1 | Simulation games |
| games-util | 1 | Game utilities |
| media-gfx | 4 | Graphics tools |
| media-libs | 10 | Media/graphics libraries |
| media-video | 4 | Video tools |
| net-libs | 1 | Network libraries |
| net-misc | 4 | Network utilities |
| net-wireless | 1 | Wireless tools |
| sci-astronomy | 1 | Astronomy tools |
| sci-ml | 10 | ML/AI stack |
| sys-libs | 1 | System libraries |
| sys-process | 1 | Process utilities |
| www-client | 3 | Web browser Firejail profiles |

---

## Detailed Package List by Category

### acct-group (4 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| calibre | 0 | — |
| ntfy | 0 | — |
| openlinkhub | 0 | — |
| resolve | 0 | — |

### acct-user (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| calibre | 0 | `acct-group/calibre` |
| ntfy | 0 | `acct-group/ntfy` |
| openlinkhub | 0 | `acct-group/openlinkhub` |

### app-accessibility (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| speech-dispatcher | 0.12.1-r1 | — |
| whisper-cpp | 1.9.5 | `media-libs/vulkan-loader` |
| whisper-ggml-models | 20250319 | — |

### app-emulation (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| fs-uae | 3.2.35 | — |

### app-misc (10 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| OpenLinkHub | 0.9.4 | `acct-group/openlinkhub`, `acct-user/openlinkhub` |
| ani-cli | 5.1 | — |
| calibre-full-mcp | 9999 | `acct-group/calibre`, `acct-user/calibre`, `dev-python/mcp`, `dev-python/nltk` |
| crush | 0.102.0 | — |
| crush-firejail | 1 | `app-misc/crush` |
| hermes-agent | 2026.9.24 | `dev-python/anthropic`, `dev-python/faster-whisper`, `dev-python/fire`, `dev-python/mcp`, `dev-python/openai`, `dev-python/openai-whisper`, `dev-python/sounddevice` |
| hermes-agent-firejail | 1-r1 | `app-misc/hermes-agent` |
| openclaw | 2026.9.4 | — |
| tealdeer | 1.8.1 | — |
| tmog-bin | 1.1.1 | `sys-libs/libsystemd` |

### dev-cpp (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| subprocess-h | 0.0_p20260814 | — |

### dev-java (5 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| appframework | 1.0.3 | `dev-java/swing-worker` |
| flatlaf | 3.5.4 | — |
| h2 | 2.2.220 | — |
| jython | 2.7.4 | — |
| swing-worker | 1.1 | — |

### dev-libs (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| libvalkey | 0.5.0 | — |

### dev-python (82 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| annoy | 1.17.3 | — |
| anthropic | 1.6.0 | `dev-python/mcp` |
| antlr4-python3-runtime | 4.9.3 | — |
| banks | 2.5.1 | `dev-python/griffe` |
| chromadb | 1.5.9 | `dev-python/importlib-resources`, `dev-python/kubernetes`, `dev-python/mmh3`, `dev-python/pybase64`, `dev-python/pypika`, `sci-ml/onnxruntime` |
| cobble | 0.1.4 | — |
| ctranslate2 | 4.9.1 | — |
| curl-cffi | 0.17.0 | `net-misc/curl-impersonate` |
| dataclasses-json | 0.6.7 | — |
| dataproperty | 1.1.1 | `dev-python/mbstrdecoder`, `dev-python/typepy` |
| dirtyjson | 1.0.8 | — |
| durationpy | 0.11 | — |
| einops | 0.8.2 | — |
| faster-whisper | 1.2.1 | `dev-python/ctranslate2`, `sci-ml/onnxruntime` |
| fire | 0.7.1 | — |
| flask-limiter | 4.1.1 | `dev-python/limits` |
| geom-median | 0.1.0 | — |
| ghidra-mcp-bridge | 6.0.0 | `dev-python/mcp` |
| ghidrecomp | 0.5.9 | `dev-python/pyghidra` |
| ghidriff | 1.0.0 | `dev-python/mdutils`, `dev-python/pyghidra` |
| grep-ast | 0.9.0 | `dev-python/tree-sitter-language-pack` |
| griffe | 2.4.1 | — |
| hydra-core | 1.3.8 | `dev-python/antlr4-python3-runtime`, `dev-python/omegaconf` |
| icalendar-searcher | 1.3.0 | — |
| il2cpp-ghidrah | 0.2.0 | `dev-util/ghidra` |
| importlib-resources | 7.1.0 | — |
| inputs | 0.5 | — |
| iopath | 0.1.10 | — |
| jpype | 1.5.2 | — |
| json-logic | 0.7.0_alpha0 | — |
| kubernetes | 37.0.3 | `dev-python/durationpy` |
| libvalkey | 4.2.1 | `dev-libs/libvalkey` |
| limits | 5.8.0 | — |
| llama-index-instrumentation | 0.6.0 | — |
| llama-index-workflows | 2.26.1 | `dev-python/llama-index-instrumentation` |
| lm-eval | 0.4.13 | `dev-python/pytablewriter`, `dev-python/rouge-score`, `dev-python/sacrebleu`, `dev-python/word2number`, `sci-ml/evaluate` |
| magika | 1.0.3 | `sci-ml/onnxruntime` |
| mammoth | 1.13.0 | `dev-python/cobble` |
| markdownify | 1.2.4 | — |
| markitdown | 0.1.9 | `dev-python/magika`, `dev-python/mammoth`, `dev-python/markdownify`, `dev-python/python-pptx` |
| mbstrdecoder | 1.1.5 | — |
| mcp | 1.30.0, 2.3.0 | `dev-python/mcp-types` |
| mcp-types | 2.3.0 | — |
| mdutils | 1.6.0 | — |
| mmh3 | 5.3.0 | — |
| mslex | 1.3.0 | — |
| nltk | 3.10.4 | — |
| nvidia-ml-py | 13.615.71 | — |
| ollama | 0.6.3 | — |
| omegaconf | 2.3.1 | `dev-python/antlr4-python3-runtime` |
| openai | 3.15.0 | — |
| openai-whisper | 20250625 | — |
| optuna | 5.1.0 | — |
| pacmap | 0.9.1 | `dev-python/annoy` |
| pipcl | 7 | — |
| py-rust-stemmers | 0.1.8 | — |
| pybase64 | 1.4.3 | — |
| pycryptodomex | 3.23.0 | — |
| pyghidra | 3.1.0 | `dev-python/jpype`, `dev-util/ghidra` |
| pymupdf | 1.27.2.3 | `dev-python/pipcl`, `dev-python/pymupdf-fonts` |
| pymupdf-fonts | 1.0.5 | — |
| pypika | 0.51.1 | — |
| pytablewriter | 1.2.1 | `dev-python/dataproperty`, `dev-python/mbstrdecoder`, `dev-python/tabledata`, `dev-python/typepy` |
| python-pptx | 1.0.2 | — |
| rouge-score | 0.1.2 | `dev-python/nltk` |
| sacrebleu | 2.6.0 | — |
| sacremoses | 0.2.0 | — |
| sam2 | 1.1.0 | `dev-python/antlr4-python3-runtime`, `dev-python/hydra-core`, `dev-python/iopath` |
| sounddevice | 0.5.6 | — |
| steam | 2.0.0-r1 | — |
| tabledata | 1.3.5 | `dev-python/dataproperty`, `dev-python/typepy` |
| tinytag | 2.3.2 | — |
| torchcodec | 0.16.0 | — |
| tree-sitter-language-pack | 1.8.1 | — |
| typepy | 2.0.0 | `dev-python/mbstrdecoder` |
| ultralytics | 8.4.216 | `dev-python/nvidia-ml-py`, `dev-python/ultralytics-thop` |
| ultralytics-thop | 2.2.5 | — |
| wassima | 2.1.5 | — |
| whitenoise | 6.12.0 | — |
| word2number | 1.1 | — |
| word2vec | 0.11.1 | — |

### dev-util (25 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| breakpad | 2024.02.16 | — |
| c64-assembler-studio | 0.4.0 | — |
| claude-code-firejail | 1 | — |
| codex-firejail | 1 | — |
| ghidra | 12.1.4 | `dev-java/flatlaf`, `dev-java/h2`, `dev-java/jython`, `dev-python/jpype` |
| ghidra-emotionengine-reloaded | 2.1.38 | `dev-util/ghidra` |
| ghidra-firejail | 1 | `dev-util/ghidra` |
| ghidra-frida-hook-gen | 2026.09.03 | `dev-util/ghidra` |
| ghidra-gamecube-loader | 1.3.1 | `dev-util/ghidra` |
| ghidra-golang-analyzer | 1.4.0 | `dev-util/ghidra` |
| ghidra-lx-loader | 12.0.1 | `dev-util/ghidra` |
| ghidra-mcp | 6.0.0 | `dev-util/ghidra` |
| ghidra-nativeaot | 1.1.0 | `dev-util/ghidra` |
| ghidra-retro-machines | 0_p20261010 | `dev-util/ghidra` |
| ghidra-superfx | 0.3.2 | `dev-util/ghidra` |
| ghidra-switch-loader | 1.6.1_p20260921 | `dev-util/ghidra` |
| goose | 1.60.2 | — |
| goose-firejail | 1 | `dev-util/goose` |
| iaito | 6.2.6 | `dev-util/radare2` |
| kernelshark | 2.4.0-r1 | — |
| kickassembler | 5.25 | — |
| radare2 | 6.2.6 | — |
| recoverjumptable | 0_p20260716 | `dev-util/ghidra` |
| relaunch64 | 3.3.7 | `dev-java/appframework` |
| rz-ghidra | 0.9.0 | — |

### dev-vcs (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| gitte | 0.10.1 | — |
| mercurial | 7.1.2-r1 | — |

### games-action (6 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| diaspora | 1.1.4 | — |
| fotg | 2.0.2 | — |
| oolite | 1.90 | — |
| vegastrike | 0.9.1 | `games-action/vegastrike-data-vsutcs` |
| vegastrike-data-vsutcs | 0.9.1 | — |
| wing-commander-saga | 0.9.65 | — |

### games-emulation (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| c64-ultimate-toolbox | 0.0.1_p20260414 | — |
| c64uv | 0.4.0 | — |
| retrodebugger | 0.64.76 | `net-libs/usockets` |

### games-fps (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| chocolate-doom | 3.1.1 | — |
| vkQuake | 1.37.0 | `media-libs/vulkan-loader` |

### games-simulation (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| pioneer | 20260907 | — |

### games-util (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| ProtonUp-Qt | 2.16.0 | `dev-python/inputs`, `dev-python/steam` |

### media-gfx (4 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| mandel | 1.0.0 | — |
| openvdb | 12.1.1 | — |
| rnote | 0.14.2 | — |
| weasis-bin | 4.8.1 | — |

### media-libs (10 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| feather-tk | 0.17.0 | `media-libs/lunasvg` |
| lunasvg | 3.5.0 | `media-libs/plutovg` |
| oidn | 2.5.1 | — |
| opentimelineio | 0.18.1-r1 | — |
| openusd | 26.05-r1 | `media-gfx/openvdb` |
| plutovg | 1.3.3 | — |
| tlrender | 0.25.0-r1 | `dev-cpp/subprocess-h`, `media-libs/feather-tk`, `media-libs/lunasvg`, `media-libs/opentimelineio`, `media-libs/openusd` |
| vkdevicechooser | 1.0 | `media-libs/vulkan-loader` |
| vulkan-loader | 1.4.357.0, 1.4.363.0 | — |

### media-video (4 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| davinci-resolve | 21.1.1 | `acct-group/resolve` |
| davinci-resolve-firejail | 1 | `media-video/davinci-resolve` |
| djv | 3.7.5-r1 | `media-libs/feather-tk`, `media-libs/tlrender` |
| mp4analyser | 1.1 | — |

### net-libs (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| usockets | 0.8.8 | — |

### net-misc (4 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| curl-impersonate | 2.3.1 | — |
| ntfy | 2.24.0 | `acct-group/ntfy`, `acct-user/ntfy` |
| searxng | 0_p20261102, 9999 | `dev-python/curl-cffi`, `dev-python/flask-limiter`, `dev-python/whitenoise` |

### net-wireless (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| hcxtools | 8.0.0 | — |

### sci-astronomy (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| swarp | 2.41.5 | — |

### sci-ml (10 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| bitsandbytes | 0.50.2 | — |
| evaluate | 0.4.6-r1 | — |
| heretic-llm | 1.4.0 | `dev-python/geom-median`, `dev-python/lm-eval`, `dev-python/optuna`, `dev-python/pacmap`, `sci-ml/bitsandbytes`, `sci-ml/hf-transfer`, `sci-ml/kernels`, `sci-ml/peft` |
| hf-transfer | 0.1.9 | — |
| kernels | 0.14.1 | `sci-ml/kernels-data` |
| kernels-data | 0.15.2 | — |
| ml-fastframes | 20261118 | `dev-python/einops` |
| netron | 9.3.7 | — |
| onnxruntime | 1.32.0 | — |
| peft | 0.22.0 | `sci-ml/bitsandbytes` |

### sys-libs (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| libsystemd | 260.1 | — |

### sys-process (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| gputaskman | 0.4.5 | `dev-python/nvidia-ml-py` |

### www-client (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| chromium-firejail | 2 | — |
| firefox-firejail | 2 | — |
| helium | 0.21.1.1 | — |

---

## Summary Statistics

- **Total ebuilds**: 190
- **Distinct packages**: 187
- **Categories**: 27
- **Largest category**: dev-python (82 ebuilds, 43%)
- **Masters**: 93; **internal dependencies**: 94
- **Most-depended-on packages**:
  - `dev-util/ghidra` — 14 consumer(s)
  - `dev-python/mcp` — 4 consumer(s)
  - `dev-python/antlr4-python3-runtime` — 3 consumer(s)
  - `dev-python/mbstrdecoder` — 3 consumer(s)
  - `dev-python/typepy` — 3 consumer(s)
  - `media-libs/vulkan-loader` — 3 consumer(s)
  - `sci-ml/onnxruntime` — 3 consumer(s)
  - `acct-group/calibre` — 2 consumer(s)

---

## Repository Metadata

- **Maintainer**: Letonai Gáspár <gletonai@gmail.com>
- **Host**: GitHub (`ssh://git@github.com/gletonai/bakusaiga.git`)
- **Masters**: gentoo guru
- **Priority**: 50
- **Quality**: experimental
- **Status**: unofficial

---

*Generated from `metadata/md5-cache` on 2026-11-23; 190 ebuilds, 187 packages.*
