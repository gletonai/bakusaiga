# bakusaiga Overlay — Complete Ebuild Inventory

**Generated:** 2026-12-09  
**Total ebuilds:** 166  
**Distinct packages:** 162  
**Categories:** 27  
**Repository:** `ssh://git@github.com/gletonai/bakusaiga.git`  
**Masters:** gentoo guru (priority 50, quality: experimental, status: unofficial)

---

## Categories & Package Counts

| Category | Ebuilds | Description |
|----------|---------|-------------|
| acct-group | 2 | System group definitions |
| acct-user | 2 | System user definitions |
| app-accessibility | 3 | Accessibility tools |
| app-emulation | 1 | Emulators |
| app-misc | 7 | Miscellaneous applications |
| dev-cpp | 1 | C++ libraries |
| dev-java | 5 | Java libraries |
| dev-libs | 2 | Development libraries |
| dev-python | 48 | Python packages |
| dev-util | 25 | Development tools |
| dev-vcs | 2 | Version control |
| games-action | 6 | Action games |
| games-emulation | 3 | Emulator tools |
| games-fps | 2 | FPS games |
| games-simulation | 2 | Simulation games |
| games-util | 1 | Game utilities |
| media-gfx | 8 | Graphics tools |
| media-libs | 13 | Media/graphics libraries |
| media-video | 2 | Video tools |
| net-libs | 1 | Network libraries |
| net-misc | 3 | Network utilities |
| net-wireless | 1 | Wireless tools |
| sci-astronomy | 1 | Astronomy tools |
| sci-ml | 20 | ML/AI stack |
| sys-libs | 1 | System libraries |
| sys-process | 1 | Process utilities |
| www-client | 3 | Web browser Firejail profiles |

---

## Detailed Package List by Category

### acct-group (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| calibre | 0 | — |
| openlinkhub | 0 | — |

### acct-user (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| calibre | 0 | `acct-group/calibre` |
| openlinkhub | 0 | `acct-group/openlinkhub` |

### app-accessibility (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| speech-dispatcher | 0.12.1-r1 | — |
| whisper-cpp | 1.9.5 | `media-libs/vulkan-loader`, `sci-ml/ggml` |
| whisper-ggml-models | 20250319 | — |

### app-emulation (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| fs-uae | 3.2.35 | — |

### app-misc (7 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| OpenLinkHub | 0.9.5 | `acct-group/openlinkhub`, `acct-user/openlinkhub` |
| ani-cli | 5.1 | — |
| calibre-mcp | 0.2.0_p20261128, 9999 | `dev-python/mcp` |
| crush | 0.105.0 | — |
| crush-firejail | 1-r3 | `app-misc/crush` |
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

### dev-libs (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| imath | 3.2.3 | — |
| jolt | 5.7.0 | — |

### dev-python (48 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| annoy | 1.17.3 | — |
| antlr4-python3-runtime | 4.9.3 | — |
| comfy-aimdo | 0.6.0 | — |
| comfy-kitchen | 0.2.42 | — |
| comfyui-embedded-docs | 0.5.18 | — |
| comfyui-frontend-package | 1.59.15 | — |
| ctranslate2 | 4.9.1 | — |
| curl-cffi | 0.17.0 | `net-misc/curl-impersonate` |
| dataproperty | 1.1.1 | `dev-python/mbstrdecoder`, `dev-python/typepy` |
| einops | 0.8.2 | — |
| flask-limiter | 4.1.1 | `dev-python/limits` |
| geom-median | 0.1.0 | — |
| ghidra-mcp-bridge | 7.1.0 | `dev-python/mcp` |
| ghidrecomp | 0.5.9 | `dev-python/pyghidra` |
| ghidriff | 1.0.0 | `dev-python/mdutils`, `dev-python/pyghidra` |
| hydra-core | 1.3.8 | `dev-python/antlr4-python3-runtime`, `dev-python/omegaconf` |
| il2cpp-ghidrah | 0.2.0 | `dev-util/ghidra` |
| inputs | 0.5 | — |
| iopath | 0.1.10 | — |
| jpype | 1.5.2 | — |
| limits | 5.8.0 | — |
| lm-eval | 0.4.13 | `dev-python/pytablewriter`, `dev-python/rouge-score`, `dev-python/sacrebleu`, `dev-python/word2number`, `sci-ml/evaluate`, `sci-ml/huggingface_hub` |
| mbstrdecoder | 1.1.5 | — |
| mcp | 1.30.0, 2.3.0 | `dev-python/mcp-types` |
| mcp-types | 2.3.0 | — |
| mdutils | 1.6.0 | — |
| nltk | 3.10.4 | — |
| nvidia-ml-py | 13.615.71 | — |
| ollama | 0.6.3 | — |
| omegaconf | 2.3.1 | `dev-python/antlr4-python3-runtime` |
| openai-whisper | 20250625 | — |
| optuna | 5.1.0 | — |
| pacmap | 0.9.1 | `dev-python/annoy` |
| pyghidra | 3.2.0 | `dev-python/jpype`, `dev-util/ghidra` |
| pytablewriter | 1.2.1 | `dev-python/dataproperty`, `dev-python/mbstrdecoder`, `dev-python/tabledata`, `dev-python/typepy` |
| rouge-score | 0.1.2 | `dev-python/nltk` |
| sacrebleu | 2.6.0 | — |
| sam2 | 1.1.0 | `dev-python/antlr4-python3-runtime`, `dev-python/hydra-core`, `dev-python/iopath`, `sci-ml/huggingface_hub` |
| steam | 2.0.0-r1 | — |
| tabledata | 1.3.5 | `dev-python/dataproperty`, `dev-python/typepy` |
| torchcodec | 0.17.0 | — |
| trampoline | 0.1.2 | — |
| typepy | 2.0.0 | `dev-python/mbstrdecoder` |
| ultralytics | 8.4.216 | `dev-python/nvidia-ml-py`, `dev-python/ultralytics-thop` |
| ultralytics-thop | 2.2.5 | — |
| whitenoise | 6.12.0 | — |
| word2number | 1.1 | — |

### dev-util (25 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| breakpad | 2024.02.16 | — |
| c64-assembler-studio | 0.4.0 | — |
| claude-code-firejail | 1-r2 | — |
| codex-firejail | 1-r3 | — |
| ghidra | 12.2 | `dev-java/flatlaf`, `dev-java/h2`, `dev-java/jython`, `dev-python/jpype` |
| ghidra-emotionengine-reloaded | 2.1.39 | `dev-util/ghidra` |
| ghidra-firejail | 1 | `dev-util/ghidra` |
| ghidra-frida-hook-gen | 2026.10.11 | `dev-util/ghidra` |
| ghidra-gamecube-loader | 1.3.1 | `dev-util/ghidra` |
| ghidra-golang-analyzer | 1.4.0 | `dev-util/ghidra` |
| ghidra-lx-loader | 12.0.1 | `dev-util/ghidra` |
| ghidra-mcp | 7.1.0 | `dev-util/ghidra` |
| ghidra-nativeaot | 1.1.0 | `dev-util/ghidra` |
| ghidra-retro-machines | 0_p20261125 | `dev-util/ghidra` |
| ghidra-superfx | 0.3.2 | `dev-util/ghidra` |
| ghidra-switch-loader | 1.6.1_p20260921 | `dev-util/ghidra` |
| goose | 1.60.2 | — |
| goose-firejail | 1-r2 | `dev-util/goose` |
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

### games-simulation (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| gravbattle | 0.1.0 | `dev-libs/jolt`, `media-libs/vulkan-loader` |
| pioneer | 20260907 | — |

### games-util (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| ProtonUp-Qt | 2.16.0 | `dev-python/inputs`, `dev-python/steam` |

### media-gfx (8 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| blender | 5.3.0 | `dev-libs/imath`, `media-gfx/openvdb`, `media-libs/draco`, `media-libs/meshoptimizer`, `media-libs/oidn`, `media-libs/opencolorio`, `media-libs/vulkan-loader` |
| comfyui | 0.47.3 | `dev-python/comfy-aimdo`, `dev-python/comfy-kitchen`, `dev-python/comfyui-embedded-docs`, `dev-python/comfyui-frontend-package`, `dev-python/einops`, `sci-ml/comfy-angle`, `sci-ml/kornia`, `sci-ml/spandrel`, `sci-ml/torchsde` |
| comfyui-firejail | 1 | `media-gfx/comfyui` |
| mandel | 1.3.2 | `media-libs/vulkan-loader` |
| mandel-rs | 0.1.2 | `media-libs/vulkan-loader` |
| openvdb | 12.1.1 | `dev-libs/imath` |
| rnote | 0.14.2 | — |
| weasis-bin | 4.8.1 | — |

### media-libs (13 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| draco | 1.5.9 | — |
| feather-tk | 0.20.0 | `media-libs/lunasvg` |
| lunasvg | 3.5.0 | `media-libs/plutovg` |
| meshoptimizer | 1.3 | — |
| oidn | 2.5.1 | — |
| opencolorio | 2.5.2 | `dev-libs/imath` |
| opentimelineio | 0.18.1-r1 | `dev-libs/imath` |
| openusd | 26.11.1 | `dev-libs/imath`, `media-gfx/openvdb`, `media-libs/opencolorio` |
| plutovg | 1.3.3 | — |
| tlrender | 0.28.0 | `dev-cpp/subprocess-h`, `dev-libs/imath`, `media-libs/feather-tk`, `media-libs/lunasvg`, `media-libs/opencolorio`, `media-libs/opentimelineio`, `media-libs/openusd` |
| vkdevicechooser | 1.0 | `media-libs/vulkan-loader` |
| vulkan-loader | 1.4.357.0-r1, 1.4.363.0-r1 | — |

### media-video (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| djv | 3.7.7 | `media-libs/feather-tk`, `media-libs/tlrender` |
| mp4analyser | 1.1 | — |

### net-libs (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| usockets | 0.8.8 | — |

### net-misc (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| curl-impersonate | 2.3.2 | — |
| searxng | 0_p20261123, 9999 | `dev-python/curl-cffi`, `dev-python/flask-limiter`, `dev-python/whitenoise` |

### net-wireless (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| hcxtools | 8.0.0 | — |

### sci-astronomy (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| swarp | 2.41.5 | — |

### sci-ml (20 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| accelerate | 1.16.0 | `sci-ml/evaluate`, `sci-ml/huggingface_hub` |
| bitsandbytes | 0.50.2 | — |
| comfy-angle | 0.1.1 | — |
| evaluate | 0.4.6-r1 | `sci-ml/huggingface_hub` |
| ggml | 1.2.0 | `media-libs/vulkan-loader` |
| heretic-llm | 2.1.0 | `dev-python/lm-eval`, `dev-python/optuna`, `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/huggingface_hub`, `sci-ml/kernels`, `sci-ml/peft` |
| hf-transfer | 0.1.9 | — |
| huggingface_hub | 1.33.0 | — |
| kernels | 0.19.0 | `sci-ml/huggingface_hub` |
| kornia | 0.9.2 | `sci-ml/kornia-rs` |
| kornia-rs | 0.2.0 | — |
| llama-cpp-scripts | 1.0.0 | — |
| ml-fastframes | 20261118 | `dev-python/einops`, `sci-ml/huggingface_hub` |
| netron | 9.3.7 | — |
| ollama | 0.40.21 | `sci-ml/ggml` |
| onnxruntime | 1.32.0 | — |
| peft | 0.22.0 | `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/huggingface_hub` |
| spandrel | 0.4.2 | `dev-python/einops` |
| strata | 0.2.28 | — |
| torchsde | 0.2.6 | `dev-python/trampoline` |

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
| helium | 0.22.4 | — |

---

## Summary Statistics

- **Total ebuilds**: 166
- **Distinct packages**: 162
- **Categories**: 27
- **Largest category**: dev-python (48 ebuilds, 29%)
- **Masters**: 83; **internal dependencies**: 79
- **Most-depended-on packages**:
  - `dev-util/ghidra` — 14 consumer(s)
  - `media-libs/vulkan-loader` — 8 consumer(s)
  - `sci-ml/huggingface_hub` — 8 consumer(s)
  - `dev-libs/imath` — 6 consumer(s)
  - `dev-python/antlr4-python3-runtime` — 3 consumer(s)
  - `dev-python/einops` — 3 consumer(s)
  - `dev-python/mbstrdecoder` — 3 consumer(s)
  - `dev-python/typepy` — 3 consumer(s)

---

## Repository Metadata

- **Maintainer**: Letonai Gáspár <gletonai@gmail.com>
- **Host**: GitHub (`ssh://git@github.com/gletonai/bakusaiga.git`)
- **Masters**: gentoo guru
- **Priority**: 50
- **Quality**: experimental
- **Status**: unofficial

---

*Generated from `metadata/md5-cache` on 2026-12-09; 166 ebuilds, 162 packages.*
