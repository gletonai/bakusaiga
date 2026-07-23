# bakusaiga Overlay — Complete Ebuild Inventory

**Generated:** 2026-07-22  
**Total ebuilds:** 145  
**Categories:** 23  
**Repository:** `ssh://git@bitbucket.org/letonga/bakusaiga.git`  
**Masters:** gentoo (priority 50, quality: experimental, status: unofficial)

---

## Categories & Package Counts

| Category | Count | Description |
|----------|-------|-------------|
| dev-python | 87 | Python packages (ML/AI, web, utilities) |
| sci-ml | 14 | Core ML/AI stack (ggml, transformers, ollama, etc.) |
| app-misc | 8 | Miscellaneous applications |
| acct-group | 6 | System group definitions |
| acct-user | 6 | System user definitions |
| media-libs | 8 | Media/graphics libraries |
| dev-util | 6 | Development utilities |
| dev-vcs | 2 | Version control |
| games-emulation | 2 | Emulation tools |
| games-fps | 2 | FPS games |
| games-util | 2 | Game utilities |
| dev-java | 2 | Java libraries |
| app-accessibility | 3 | Accessibility tools |
| media-video | 2 | Video tools |
| media-gfx | 2 | Graphics tools |
| dev-embedded | 1 | Embedded development |
| dev-libs | 1 | Development libraries |
| dev-qt | 1 | Qt development |
| net-libs | 1 | Network libraries |
| net-misc | 1 | Network misc |
| net-wireless | 1 | Wireless tools |
| www-misc | 1 | Web misc |

---

## Detailed Package List by Category

### acct-group (6) — System Group Definitions

| Package | Version | Dependencies |
|---------|---------|--------------|
| calibre | 0 | — |
| litellm | 0 | — |
| ntfy | 0 | — |
| ollama | 0 | — |
| openlinkhub | 0 | — |
| searxng | 0 | — |

### acct-user (6) — System User Definitions

| Package | Version | Dependencies |
|---------|---------|--------------|
| calibre | 0 | acct-group/calibre |
| litellm | 0 | acct-group/litellm |
| ntfy | 0 | acct-group/ntfy |
| ollama | 3 | acct-group/ollama, `cuda? ( video group )` |
| openlinkhub | 0 | acct-group/openlinkhub |
| searxng | 0 | acct-group/searxng |

---

### app-accessibility (3)

| Package | Version | Dependencies |
|---------|---------|--------------|
| speech-dispatcher | 0.12.1-r1 | `python? ( ${PYTHON_DEPS} )` |
| whisper-cpp | 1.9.1-r1 | — |
| whisper-ggml-models | 20250319 | — |

### app-misc (8)

| Package | Version | Dependencies |
|---------|---------|--------------|
| **OpenLinkHub** | 0.8.8 | `acct-group/openlinkhub`, `acct-user/openlinkhub`, `virtual/libudev`, `virtual/udev`, `sys-apps/usbutils`, `media-video/pipewire` |
| ani-cli | 4.14 | `app-shells/fzf`, `media-video/mpv`, `net-misc/aria2[adns]`, `net-misc/curl`, `net-misc/yt-dlp` |
| **calibre-full-mcp** | 9999 | `acct-group/calibre`, `acct-user/calibre`, `app-text/calibre`, `dev-python/mcp`, `dev-python/python-dateutil`, `dev-python/nltk[nltk_data_tokenizers]`, `sse? ( net-libs/nodejs )` |
| hermes-agent | 2026.6.19 | **Heavy deps**: `dev-python/anthropic`, `dev-python/click`, `dev-python/croniter`, `dev-python/fastapi`, `dev-python/fire`, `dev-python/httpx`, `dev-python/jinja2`, `dev-python/markdown`, `dev-python/openai`, `dev-python/pathspec`, `dev-python/pillow`, `dev-python/prompt-toolkit`, `dev-python/psutil`, `dev-python/ptyprocess`, `dev-python/pydantic`, `dev-python/pyjwt`, `dev-python/python-dotenv`, `dev-python/pyyaml`, `dev-python/requests`, `dev-python/rich`, `dev-python/ruamel-yaml`, `dev-python/tenacity`, `dev-python/typer`, `dev-python/uvicorn`, `dev-python/websockets`; `mcp? ( dev-python/mcp )`; `torch? ( sci-ml/pytorch, sci-ml/transformers )`; `whisper? ( dev-python/openai-whisper )`; `voice? ( dev-python/faster-whisper )`; `whatsapp? ( dev-python/cryptography )`; `PDEPEND: sys-apps/ripgrep, media-video/ffmpeg` |
| hermes-agent-firejail | 1 | `sys-apps/firejail`, `app-misc/hermes-agent` |
| tealdeer | 1.8.1 | `!app-text/tldr` |

---

### dev-embedded (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| cc65 | 2.19 | — |

### dev-java (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| appframework | 1.0.3 | — |
| swing-worker | 1.1 | — |

### dev-libs (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| libvalkey | 0.4.0 | `ssl? ( dev-libs/openssl:= )` |

---

### dev-python (87) — Largest Category

#### Core ML/AI Stack (Internal Cross-Reference Dependencies)

| Package | Version | **Internal Overlay Dependencies** |
|---------|---------|-----------------------------------|
| bitsandbytes | 0.49.2 | `sci-ml/pytorch` |
| chromadb | 1.5.9 | `sci-ml/onnxruntime`, `sci-ml/tokenizers` |
| faster-whisper | 1.2.1 | — |
| ggml | 0.16.0, 0.17.0 | `vulkan? ( media-libs/vulkan-loader )`, `cuda? ( nvidia-cuda-toolkit )`, `hip/rocm? ( hip, hipBLAS, rocBLAS )`, `blas? ( openblas )` |
| heretic-llm | 1.3.0 | `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/datasets`, `sci-ml/hf-transfer`, `sci-ml/huggingface_hub`, `sci-ml/kernels`, `dev-python/lm-eval`, `dev-python/optuna`, `sci-ml/peft`, `dev-python/langdetect`, `sci-ml/pytorch`, `dev-python/questionary`, `sci-ml/transformers`; `research? ( dev-python/geom-median, dev-python/pacmap )` |
| hf-transfer | 0.1.9 | — |
| hf_xet | 1.5.0 | — |
| huggingface_hub | 1.16.4 | `sci-ml/hf_xet`, `torch? ( sci-ml/safetensors, sci-ml/pytorch )` |
| kernels | 0.14.1 | `sci-ml/kernels-data`, `sci-ml/pytorch` |
| kernels-data | 0.15.2 | — |
| llama-index-instrumentation | 0.5.0 | `>=dev-python/deprecated-1.2.18`, `>=dev-python/pydantic-2.11.5` |
| llama-index-workflows | 2.22.2 | `dev-python/llama-index-instrumentation`, `>=dev-python/pydantic-2.11.5`, `>=dev-python/typing-extensions-4.6.0` |
| lm-eval | 0.4.12 | — |
| netron | 9.0.9 | — |
| ollama | 0.6.2 | `>=dev-python/httpx-0.27.0`, `>=dev-python/pydantic-2.9.0` |
| onnxruntime | 1.26.0 | — |
| peft | 0.19.1 | `sci-ml/accelerate`, `sci-ml/huggingface_hub`, `sci-ml/pytorch`, `sci-ml/transformers`, `test? ( sci-ml/bitsandbytes )` |
| transformers | 5.9.0 | `>=sci-ml/huggingface_hub-1.5.0`, `<sci-ml/huggingface_hub-2`, `sci-ml/tokenizers`, `torch? ( sci-ml/accelerate, sci-ml/caffe2, sci-ml/pytorch )`, `test? ( sci-ml/datasets, sci-ml/caffe2[distributed] )` |

#### LLM Client Libraries

| Package | Version | Internal Deps |
|---------|---------|---------------|
| anthropic | 0.104.1 | `mcp? ( >=dev-python/mcp-1.0 )` |
| ollama | 0.6.2 | `>=dev-python/httpx-0.27.0`, `>=dev-python/pydantic-2.9.0` |
| openai | 2.38.0 | — |
| mcp | 1.27.2 | — |

#### Web/API Frameworks

| Package | Version | Internal Deps |
|---------|---------|---------------|
| fastapi | 0.136.3 | — |
| flask-limiter | 4.1.1 | `dev-python/limits` |
| mcp | 1.27.2 | — |

#### Data/ML Utilities (60 packages)

| Package | Version |
|---------|---------|
| annoy | 1.17.3 |
| antlr4-python3-runtime | 4.9.3, 4.13.2 |
| av | 17.0.1 |
| banks | 2.4.2 |
| ctranslate2 | 4.7.2 |
| dataclasses-json | 0.6.7 |
| dataproperty | 1.1.0 |
| dirtyjson | 1.0.8 |
| durationpy | 0.10 |
| geom-median | 0.1.0 |
| grep-ast | 0.9.0 |
| griffe | 2.0.2 |
| hydra-core | 1.3.2 |
| icalendar-searcher | 1.0.6 |
| importlib-resources | 7.1.0 |
| inputs | 0.5 |
| iopath | 0.1.10 |
| json-logic | 0.7.0_alpha0 |
| kubernetes | 33.1.0 |
| langdetect | 1.0.9 |
| **libvalkey** | 4.0.1 | **`dev-libs/libvalkey:=`** |
| limits | 5.8.0 |
| magika | 0.6.1 |
| mammoth | 1.12.0 |
| markdownify | 1.2.3 |
| markitdown | 0.1.6 |
| mbstrdecoder | 1.1.5 |
| mmh3 | 5.2.1 |
| mslex | 1.3.0 |
| nltk | 3.9.4 |
| omegaconf | 2.3.0 |
| opentelemetry-exporter-otlp-proto-grpc | 1.43.0 |
| openai-whisper | 20250625 |
| optuna | 4.8.0 |
| pacmap | 0.9.1 |
| pipcl | 7 |
| py-rust-stemmers | 0.1.8 |
| pybase64 | 1.4.3 |
| pycryptodomex | 3.23.0 |
| pymupdf | 1.27.2.3 |
| pymupdf-fonts | 1.0.5 |
| pypika | 0.51.1 |
| pytablewriter | 1.2.1 |
| python-pptx | 1.0.2 |
| questionary | 2.1.1 |
| sacremoses | 0.1.1 |
| sam2 | 1.1.0 |
| sounddevice | 0.5.5 |
| steam | 2.0.0-r1 |
| tabledata | 1.3.5 |
| tiktoken | 0.13.0 |
| tinytag | 2.2.1 |
| torchcodec | 0.14.0 |
| tree-sitter-language-pack | 1.8.1 |
| typepy | 2.0.0 |
| typing-inspect | 0.9.0 |
| ultralytics | 8.4.56 |
| ultralytics-thop | 2.0.19 |
| wassima | 2.1.1 |
| whitenoise | 6.12.0 |
| word2vec | 0.11.1 |

---

### dev-qt (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| qt-creator | 20.0.0 | — |

---

### dev-util (6)

| Package | Version | Dependencies |
|---------|---------|--------------|
| **claude-code** | 2.1.212 | `sys-apps/ripgrep` |
| claude-code-firejail | 1 | `sys-apps/firejail`, `dev-util/claude-code` |
| codex-firejail | 1 | `sys-apps/firejail`, `dev-util/codex` |
| kernelshark | 2.4.0-r1 | — |
| kickassembler | 5.25 | — |
| relaunch64 | 3.3.7 | — |

---

### dev-vcs (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| gitkraken | 12.0.1 | — |
| mercurial | 7.1.2-r1 | **Rust/PyO3 fixes for Python 3.14** (see project memory) |

---

### games-emulation (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| c64-ultimate-toolbox | 0.0.1_p20260414 | — |
| retrodebugger | 0.64.76 | — |

### games-fps (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| gzdoom | 4.14.2 | `media-libs/libsdl2[gles2?,opengl,vulkan?]`, `media-libs/libvpx:=`, `media-libs/openal`, `media-libs/zmusic`, `gtk? ( x11-libs/gtk+:3 )` |
| vkQuake | 1.34.1 | `virtual/pkgconfig` |

### games-util (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| protonup-qt | 2.15.1 | `dev-python/pyside-6.3.0:6[dbus,designer,gui,uitools(+),widgets]`, `dev-python/requests`, `dev-python/vdf`, `dev-python/inputs`, `dev-python/pyxdg`, `dev-python/steam`, `dev-python/pyyaml`, `dev-python/zstandard` |
| xone | 0.5.8 | — |

---

### media-gfx (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| mandel | 1.0.0 | — |
| weasis-bin | 4.7.0 | — |

### media-libs (8) — Graphics/Media Stack with Internal Dependencies

| Package | Version | Dependencies |
|---------|---------|--------------|
| **feather-tk** | 0.9.0 | `dev-cpp/nlohmann_json`, `media-libs/freetype`, `media-libs/libpng`, `sys-libs/zlib`, **`media-libs/lunasvg:=`**, `media-libs/libglvnd`, `sdl2? ( media-libs/libsdl2 )`, `sdl3? ( media-libs/libsdl3 )`, `python? ( dev-python/pybind11 )` |
| **lunasvg** | 3.5.0 | **`>=media-libs/plutovg-1.3.0`** |
| **oidn** | 2.3.3-r1 | `dev-cpp/tbb:=`, `dev-lang/ispc`, `cuda? ( nvidia-cuda-toolkit, dev-libs/cutlass )`, `hip? ( dev-util/hip )` |
| **openusd** | 26.05 | `dev-cpp/tbb:=`, `sys-libs/zlib`, `dev-libs/imath:=`, `python? ( dev-python/jinja2 )`, `imaging? ( media-libs/libglvnd, media-libs/opensubdiv, x11-libs/libX11, ptex? ( media-libs/ptex ), opencolorio? ( media-libs/opencolorio ), openimageio? ( media-libs/openimageio ), embree? ( media-libs/embree ), openvdb? ( media-gfx/openvdb, dev-libs/boost ) )`, `usdview? ( dev-python/pyside, dev-python/pyopengl )` |
| **plutovg** | 1.3.3 | — |
| **tlrender** | 0.18.0 | `dev-libs/imath:=`, `dev-cpp/nlohmann_json`, `sys-libs/zlib`, `sys-libs/minizip-ng:=`, `>=media-libs/opentimelineio-0.15:=`, **`>=media-libs/feather-tk-0.9.0[sdl2?,sdl3?]`**, `opencolorio? ( media-libs/opencolorio )`, `sdl2? ( media-libs/libsdl2 )`, `sdl3? ( media-libs/libsdl3 )`, `jpeg? ( media-libs/libjpeg-turbo )`, `tiff? ( media-libs/tiff )`, `png? ( media-libs/libpng )`, `openexr? ( media-libs/openexr )`, `ffmpeg? ( media-video/ffmpeg )`, `openimageio? ( media-libs/openimageio )`, **`openusd? ( media-libs/openusd )`**, `python? ( dev-python/pybind11 )` |
| **vkdevicechooser** | 1.0 | **`media-libs/vulkan-loader`** |
| **vulkan-loader** | 1.4.341.0 | `~dev-util/vulkan-headers-${PV}`, `wayland? ( dev-libs/wayland )`, `X? ( x11-base/xorg-proto, x11-libs/libX11, x11-libs/libXrandr )` |

---

### media-video (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| djv | 3.4.2 | — |
| mp4analyser | 1.1 | `dev-lang/python[tk]` |

---

### net-libs (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| usockets | 0.8.8 | — |

### net-misc (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| ntfy | 2.24.0 | — |

### net-wireless (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| hcxtools | 7.1.2 | — |

---

### sci-ml (14) — Core ML Stack (Internal Dependencies Highlighted)

| Package | Version | **Internal Overlay Dependencies** |
|---------|---------|-----------------------------------|
| **bitsandbytes** | 0.49.2 | `cuda? ( nvidia-cuda-toolkit )`, `rocm? ( dev-util/hip )`, `dev-python/numpy`, **`sci-ml/pytorch`** |
| **ggml** | 0.16.0, 0.17.0 | `blas? ( sci-libs/openblas )`, `cuda? ( nvidia-cuda-toolkit:= )`, `hip/rocm? ( hip, hipBLAS, rocBLAS )`, `opencl? ( dev-libs/opencl-icd-loader )`, `vulkan? ( media-libs/vulkan-loader )` |
| **heretic-llm** | 1.3.0 | `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/datasets`, `sci-ml/hf-transfer`, `sci-ml/huggingface_hub`, `sci-ml/kernels`, `dev-python/lm-eval`, `dev-python/optuna`, `sci-ml/peft`, `dev-python/langdetect`, `sci-ml/pytorch`, `dev-python/questionary`, `sci-ml/transformers`; `research? ( dev-python/geom-median, dev-python/pacmap )` |
| **hf-transfer** | 0.1.9 | `dev-python/requests` |
| **hf_xet** | 1.5.0 | — |
| **huggingface_hub** | 1.16.4 | **`sci-ml/hf_xet`**, `torch? ( sci-ml/safetensors, sci-ml/pytorch )` |
| **kernels** | 0.14.1 | **`sci-ml/kernels-data`**, **`sci-ml/pytorch`** |
| **kernels-data** | 0.15.2 | — |
| **netron** | 9.0.9 | — |
| **ollama** | 0.32.1 | **`system-ggml? ( sci-ml/ggml[backend-dl,blas?,cuda?,vulkan?] )`**, `rocm? ( sci-ml/ggml[hip] )`, `cuda? ( nvidia-cuda-toolkit )`, `rocm? ( hip, hipBLAS, rocBLAS )`, `blas? ( blis/mkl/openblas/flexiblas )`, `acct-group/ollama`, `>=acct-user/ollama-3[cuda?]` |
| **onnxruntime** | 1.26.0 | `dev-python/flatbuffers`, `dev-python/numpy`, `dev-python/packaging`, `dev-python/protobuf` |
| **peft** | 0.19.1 | **`sci-ml/accelerate`**, **`sci-ml/huggingface_hub`**, **`sci-ml/pytorch`**, **`sci-ml/transformers`**, `test? ( sci-ml/bitsandbytes )` |
| **transformers** | 5.9.0 | **`>=sci-ml/huggingface_hub-1.5.0`**, **`<sci-ml/huggingface_hub-2`**, **`sci-ml/tokenizers`**, `torch? ( sci-ml/accelerate, sci-ml/caffe2, sci-ml/pytorch )`, `test? ( sci-ml/datasets, sci-ml/caffe2[distributed] )` |

---

### www-misc (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| searxng | 9999 | `acct-user/searxng`, `acct-group/searxng`, `dev-libs/openssl`, `tor? ( net-vpn/tor )`, massive Python deps; `limiter? ( dev-python/flask-limiter )`, `redis? ( dev-python/redis )`, `proxy? ( dev-python/pysocks )` |

---

## Dependency Graphs

### Core ML/AI Internal Dependency Chain

```
sci-ml/kernels-data
       │
       └─► sci-ml/kernels ◄─────────────────────┐
                                              │
sci-ml/hf_xet ◄── sci-ml/huggingface_hub ◄─────┤
       ▲                    │                  │
       │                    ▼                  ▼
       │         sci-ml/transformers ◄───── sci-ml/peft
       │                    │                  ▲
       │                    ▼                  │
       └──── sci-ml/bitsandbytes ◄── sci-ml/pytorch (external)
                                              ▲
                    sci-ml/ollama ─────────────┘
                         │
                         ▼
                  sci-ml/ggml (0.16.0, 0.17.0)
                         │
              ┌──────────┼──────────┐
              ▼          ▼          ▼
         cuda/hip    vulkan      blas
         toolkit    loader    (openblas/mkl/blis)
              ▲          ▲          ▲
              │          │          │
       nvidia-cuda  media-libs  sci-libs/
       toolkit      /vulkan     openblas
```

### Application-Level Dependency Chains

**MCP Ecosystem:**
```
app-misc/calibre-full-mcp ──► dev-python/mcp
       │                         ▲
       │                         │
       └─────────────────────────┘
              (MCP protocol)
```

**Hermes Agent Stack:**
```
app-misc/hermes-agent ──► sci-ml/transformers
       │                       ▲
       │                       │
       └─────► sci-ml/pytorch ─┘
       (via torch USE)
```

**Python Ollama Client:**
```
dev-python/ollama ──► (Python client for sci-ml/ollama daemon)
```

**Valkey Stack:**
```
dev-python/libvalkey ──► dev-libs/libvalkey:=
```

**OpenLinkHub Service:**
```
app-misc/OpenLinkHub ──► acct-user/openlinkhub + acct-group/openlinkhub
```

**Media Rendering Chain:**
```
media-libs/tlrender ──► media-libs/feather-tk ──► media-libs/lunasvg ──► media-libs/plutovg
       │
       └──► media-libs/openusd (optional)
```

**Vulkan Tools:**
```
media-libs/vkdevicechooser ──► media-libs/vulkan-loader
```

### System/User Account Pairs
Each service has matching `acct-group/*` + `acct-user/*` pairs:
- calibre, litellm, ntfy, ollama, openlinkhub, searxng

---

## External Key Dependencies

| Category | Key External Packages |
|----------|----------------------|
| **GPU Compute** | `dev-util/nvidia-cuda-toolkit`, `dev-util/hip`, `sci-libs/hipBLAS`, `sci-libs/rocBLAS` |
| **BLAS** | `sci-libs/openblas`, `sci-libs/blis`, `sci-libs/mkl`, `sci-libs/flexiblas` |
| **Vulkan** | `media-libs/vulkan-loader`, `dev-util/vulkan-headers`, `media-libs/shaderc` |
| **ML Frameworks** | `sci-ml/pytorch` (external), `sci-ml/tokenizers` (external), `sci-ml/safetensors` (external) |
| **Media/USD** | `media-libs/openusd`, `media-libs/opencolorio`, `media-libs/openimageio`, `media-video/ffmpeg` |
| **System** | `sys-apps/ripgrep`, `sys-apps/firejail`, `virtual/libudev`, `virtual/udev` |

---

## GURU Candidate Status

Per `GURU_CANDIDATES.md` and project memory, packages ready for GURU submission include:

- **dev-util/claude-code** (mature, popular)
- **sci-ml/ollama** (with ggml integration)
- **dev-python/mcp** (Model Context Protocol)
- **app-misc/calibre-full-mcp** (unique integration)
- Various **dev-python** packages not in Gentoo

> **Policy**: Ebuilds that mature to sufficient quality should be submitted to the **GURU overlay** for broader Gentoo community use. Decision to publish is per-ebuild and case-by-case.

---

## Summary Statistics

- **Total ebuilds**: 145
- **Categories**: 23
- **Largest category**: dev-python (87 ebuilds, 60%)
- **Internal cross-dependencies**: ~25 packages reference other bakusaiga packages
- **Key dependency hubs**: 
  - `sci-ml/ggml` (GPU backend provider)
  - `sci-ml/huggingface_hub` (HF ecosystem hub)
  - `sci-ml/transformers` (model loading)
  - `sci-ml/pytorch` (external, central ML framework)

---

## Repository Metadata

- **Maintainer**: Letonai Gáspár <gletonai@gmail.com>
- **Host**: BitBucket (`ssh://git@bitbucket.org/letonga/bakusaiga.git`)
- **Masters**: gentoo
- **Priority**: 50
- **Quality**: experimental
- **Status**: unofficial

---

*Generated from ebuild analysis on 2026-07-22*