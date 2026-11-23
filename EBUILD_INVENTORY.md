# bakusaiga Overlay — Complete Ebuild Inventory

**Generated:** 2026-08-10 (updated 2026-09-16)  
**Total ebuilds:** 146  
**Categories:** 24  
**Repository:** `ssh://git@github.com/gletonai/bakusaiga.git`  
**Masters:** gentoo guru (priority 50, quality: experimental, status: unofficial)

---

## Categories & Package Counts

| Category | Count | Description |
|----------|-------|-------------|
| dev-python | 86 | Python packages (ML/AI, web, utilities, Ghidra tooling) |
| sci-ml | 10 | Core ML/AI stack |
| app-misc | 10 | Miscellaneous applications |
| acct-group | 6 | System group definitions |
| acct-user | 6 | System user definitions |
| media-libs | 8 | Media/graphics libraries |
| dev-util | 25 | Development tools, incl. Ghidra and its extensions |
| dev-vcs | 3 | Version control |
| games-emulation | 2 | Emulation tools |
| games-fps | 2 | FPS games |
| games-util | 2 | Game utilities |
| dev-java | 5 | Java libraries |
| app-accessibility | 3 | Accessibility tools |
| media-video | 2 | Video tools |
| www-client | 2 | Web browser Firejail profiles |
| media-gfx | 3 | Graphics tools |
| dev-embedded | 1 | Embedded development |
| dev-libs | 1 | Development libraries |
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
| whisper-cpp | 1.9.5 | — |
| whisper-ggml-models | 20250319 | — |

### app-misc (10)

| Package | Version | Dependencies |
|---------|---------|--------------|
| **OpenLinkHub** | 0.9.4 | `acct-group/openlinkhub`, `acct-user/openlinkhub`, `virtual/libudev`, `virtual/udev`, `sys-apps/usbutils`, `media-video/pipewire` |
| ani-cli | 4.14 | `app-shells/fzf`, `media-video/mpv`, `net-misc/aria2[adns]`, `net-misc/curl`, `net-misc/yt-dlp` |
| **calibre-full-mcp** | 9999 | `acct-group/calibre`, `acct-user/calibre`, `app-text/calibre`, `dev-python/mcp`, `dev-python/python-dateutil`, `dev-python/nltk[nltk_data_tokenizers]`, `sse? ( net-libs/nodejs )` |
| crush | 0.102.0 | Pure-Go build (`CGO_ENABLED=0`), `>=dev-lang/go-1.27.4`; module sources via `EGO_SUM`; `licenses/FSL-1.1-MIT` (source-available); category matches GURU |
| crush-firejail | 1 | `sys-apps/firejail`, `app-misc/crush`; profile restricts home to `Projects`/`Downloads`, `noexec ${HOME}` |
| hermes-agent | 2026.9.24 | **Heavy deps**: `dev-python/anthropic`, `dev-python/click`, `dev-python/croniter`, `dev-python/fastapi`, `dev-python/fire`, `dev-python/httpx`, `dev-python/jinja2`, `dev-python/markdown`, `dev-python/openai`, `dev-python/pathspec`, `dev-python/pillow`, `dev-python/prompt-toolkit`, `dev-python/psutil`, `dev-python/ptyprocess`, `dev-python/pydantic`, `dev-python/pyjwt`, `dev-python/python-dotenv`, `dev-python/pyyaml`, `dev-python/requests`, `dev-python/rich`, `dev-python/ruamel-yaml`, `dev-python/tenacity`, `dev-python/typer`, `dev-python/uvicorn`, `dev-python/websockets`; `mcp? ( dev-python/mcp )`; `torch? ( sci-ml/pytorch )`; `whisper? ( dev-python/openai-whisper )`; `voice? ( dev-python/faster-whisper )`; `whatsapp? ( dev-python/cryptography )`; `PDEPEND: sys-apps/ripgrep, media-video/ffmpeg` |
| hermes-agent-firejail | 1-r1 | `sys-apps/firejail`, `app-misc/hermes-agent` |
| **openclaw** | 2026.9.4 | `net-libs/nodejs` (24.16+ or 26.1+, `[npm]`, `[corepack]`), `RESTRICT="network-sandbox"` for `npm install` |
| tealdeer | 1.8.1 | `!app-text/tldr` |
| tmog-bin | 1.1.1 | Proprietary precompiled binary; `dev-qt/qtbase:6`, `dev-qt/qtsvg:6`, `sys-libs/libsystemd`; `screensaver` pulls `virtual/python` and an X11/MATE/XFCE screensaver |

---

### dev-cpp (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| subprocess-h | 0.0_p20260814 | — |

### dev-embedded (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| cc65 | 2.19 | — |

### dev-java (5)

| Package | Version | Dependencies |
|---------|---------|--------------|
| appframework | 1.0.3 | — |
| **flatlaf** | 3.5.4 | `dev-util/ghidra` uses it instead of bundling; `|| ( virtual/jre:* virtual/jdk:* )` |
| **h2** | 2.2.220 | as `flatlaf` (`bsim`) |
| **jython** | 2.7.4 | as `flatlaf` (`jython`) |
| swing-worker | 1.1 | — |

The three in bold exist only so `dev-util/ghidra` need not bundle those runtimes. Each names
its distfile the way `eclass/gradle.eclass` renames Maven artifacts, so portage fetches the
jar once and both packages share it.

### dev-libs (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| libvalkey | 0.4.0 | `ssl? ( dev-libs/openssl:= )` |

---

### dev-python (84) — Largest Category

#### Core ML/AI Stack (Internal Cross-Reference Dependencies)

| Package | Version | **Internal Overlay Dependencies** |
|---------|---------|-----------------------------------|
| bitsandbytes | 0.49.2 | `sci-ml/pytorch` |
| chromadb | 1.5.9 | `sci-ml/onnxruntime`, `sci-ml/tokenizers` |
| faster-whisper | 1.2.1 | — |
| ggml | 0.23.0 | `vulkan? ( media-libs/vulkan-loader )`, `cuda? ( nvidia-cuda-toolkit )`, `rocm? ( hip, hipBLAS )`, `openmp?` |
| heretic-llm | 1.4.0 | `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/datasets`, `sci-ml/hf-transfer`, `sci-ml/kernels`, `dev-python/lm-eval`, `dev-python/optuna`, `sci-ml/peft`, `dev-python/langdetect`, `sci-ml/pytorch`, `dev-python/questionary`; `research? ( dev-python/geom-median, dev-python/pacmap )` |
| hf-transfer | 0.1.9 | — |
| hf_xet | 1.5.0 | — |
| kernels | 0.14.1 | `sci-ml/kernels-data`, `sci-ml/pytorch` |
| kernels-data | 0.15.2 | — |
| llama-index-instrumentation | 0.5.0 | `>=dev-python/deprecated-1.2.18`, `>=dev-python/pydantic-2.11.5` |
| llama-index-workflows | 2.26.1 | `>=dev-python/llama-index-instrumentation-0.4.3`, `>=dev-python/pydantic-2.11.5`, `>=dev-python/typing-extensions-4.6.0` |
| lm-eval | 0.4.12 | — |
| netron | 9.0.9 | — |
| ollama | 0.6.2 | `>=dev-python/httpx-0.27.0`, `>=dev-python/pydantic-2.9.0` |
| onnxruntime | 1.26.0 | — |
| peft | 0.19.1 | `sci-ml/accelerate`, `sci-ml/pytorch`, `test? ( sci-ml/bitsandbytes )` |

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
| **libvalkey** | 4.2.1 | **`dev-libs/libvalkey:=`** |
| limits | 5.8.0 |
| magika | 0.6.1 |
| mammoth | 1.12.0 |
| markdownify | 1.2.3 |
| markitdown | 0.1.9 |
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

#### Ghidra Tooling (5 packages)

| Package | Version | Internal Deps |
|---------|---------|---------------|
| **jpype** | 1.5.2 | `virtual/jdk` |
| **pyghidra** | 3.1.0 | `=dev-python/jpype-1.5.2`, `dev-python/packaging`, `>=dev-util/ghidra-12.0` |
| mdutils | 1.6.0 | — |
| **ghidriff** | 1.0.0 | `>=dev-python/pyghidra-2.0.0`, `=dev-python/mdutils-1.6.0` |
| **ghidrecomp** | 0.5.9 | `>=dev-python/pyghidra-2.2.1` |
| **ghidra-mcp-bridge** | 6.0.0 | `>=dev-python/mcp-1.28.1`, `<dev-python/mcp-2`, `dev-python/pydantic` |
| **il2cpp-ghidrah** | 0.2.0 | `>=dev-util/ghidra-12.0`; also needs TurboHeader, Il2CppDumper and Cpp2IL at runtime |

`pyghidra` bridges CPython to Ghidra's Java API; `ghidriff` and `ghidrecomp` are the
command-line tools built on it (binary diffing, bulk decompilation), and `mdutils` exists
only as `ghidriff`'s Markdown renderer. `jpype` is pinned to the 1.5.2 that `pyghidra`
requires — also the version Ghidra itself ships jpype1 wheels for, where ::guru carries
1.6.0.

---

### dev-util (25)

| Package | Version | Dependencies |
|---------|---------|--------------|
| breakpad | 2024.02.16 | `net-misc/curl`; `dev-libs/linux-syscall-support`, `dev-embedded/libdisasm`, `dev-cpp/gtest` (`test`) |
| c64-assembler-studio | 0.4.0 | `>=virtual/jre-1.8:*` |
| claude-code-firejail | 1 | `sys-apps/firejail`, `dev-util/claude-code` |
| codex-firejail | 1 | `sys-apps/firejail`, `dev-util/codex` |
| **ghidra** | 12.1.4 | `dev-java/flatlaf`, `dev-java/jython` (`jython`), `dev-java/h2` (`bsim`), `sci-mathematics/z3[java]` (`z3`); Gradle offline via `eclass/gradle.eclass` |
| ghidra-emotionengine-reloaded | 2.1.38 | `~dev-util/ghidra-12.1.4` |
| ghidra-firejail | 1 | `sys-apps/firejail`, `~dev-util/ghidra-12.1.4` |
| ghidra-frida-hook-gen | 2026.09.03 | `~dev-util/ghidra-12.1.4` |
| ghidra-gamecube-loader | 1.3.1 | `~dev-util/ghidra-12.1.4`; `files/drop-git-rev-parse.patch`; `org.lz4:lz4-java` via `GRADLE_DEPS` |
| ghidra-golang-analyzer | 1.4.0 | `~dev-util/ghidra-12.1.4[bsim]` (needs a Ghidra built with `bsim`) |
| ghidra-lx-loader | 12.0.1 | `~dev-util/ghidra-12.1.4` |
| ghidra-nativeaot | 1.1.0 | `~dev-util/ghidra-12.1.4` |
| ghidra-superfx | 0.3.2 | `~dev-util/ghidra-12.1.4`; SLEIGH-only module, no Gradle build |
| ghidra-switch-loader | 1.6.1_p20260921 | `~dev-util/ghidra-12.1.4`; `files/drop-git-rev-parse.patch`; lz4-java, zstd-jni, commons-primitives via `GRADLE_DEPS` |
| iaito | 6.2.2 | `dev-qt/qtbase:6[gui,network,widgets]`, `dev-qt/qtsvg:6`, `>=dev-util/radare2-6.2` |
| kernelshark | 2.4.0-r1 | — |
| kickassembler | 5.25 | — |
| radare2 | 6.2.4 | `app-arch/lz4`, `>=dev-libs/capstone-5.0_rc4:=`, `dev-libs/libzip:=`, `dev-libs/xxhash`, `sys-apps/file`, `virtual/zlib:=`, `ssl? ( dev-libs/openssl:0= )`; `dev-util/gperf`, `virtual/pkgconfig` |
| relaunch64 | 3.3.7 | — |
| **rz-ghidra** | 0.9.0 | `=dev-util/rizin-0.9*:=`, `dev-libs/pugixml`, `virtual/zlib:=`, `>=dev-util/cutter-2.5` (`cutter`) |
| **ghidra-mcp** | 6.0.0 | `~dev-util/ghidra-12.1.4`; source build with its own `buildExtension` task, writing to `build/distributions` |
| **ghidra-retro-machines** | 0_p20261010 | `~dev-util/ghidra-12.1.4`; commit pin, `snakeyaml` via `GRADLE_DEPS` |
| **recoverjumptable** | 0_p20260716 | `~dev-util/ghidra-12.1.4`; upstream script wrapped in a minimal extension |
| goose | 1.60.2 | Rust, `cargo.eclass`; `aws`/`keyring`/`opentelemetry`/`telemetry` flags, `local-inference` and `update` compiled out; `cudaforge` git patch rewritten in `src_prepare`; 301 MiB source tarball |
| goose-firejail | 1 | `sys-apps/firejail`, `dev-util/goose`; profile whitelists `~/.config/goose`, `~/.local/{share,state}/goose` and `~/.agents`; DBus off, so the keyring is unavailable |

The extensions build with `eclass/ghidra-extension.eclass` against an installed `dev-util/ghidra`
and install into its `Ghidra/Extensions`; the dependency is pinned exactly because Ghidra does not
enforce the version match at load time.

---

### dev-vcs (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| gitkraken | 12.0.1 | — |
| gitte | 0.10.0 | GTK4/libadwaita Git client; Rust + Meson, `>=gui-libs/gtk-4.20`, `>=gui-libs/libadwaita-1.8`, `>=dev-libs/libgit2-1.9.7[ssh]` |
| mercurial | 7.1.2-r1 | **Rust/PyO3 fixes for Python 3.14** (see project memory) |

---

### games-emulation (3)

| Package | Version | Dependencies |
|---------|---------|--------------|
| c64-ultimate-toolbox | 0.0.1_p20260414 | — |
| c64uv | 0.3.5 | SDL3 viewer with video/audio, keyboard and gamepad control, optional mouse-as-joystick (`mouse` USE flag); `media-libs/libsdl3`, `net-misc/curl` |
| retrodebugger | 0.64.76 | — |

### games-fps (1)

| Package | Version | Dependencies |
|---------|---------|--------------|
| vkQuake | 1.37.0 | `virtual/pkgconfig` |

### games-util (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| protonup-qt | 2.15.1 | `dev-python/pyside-6.3.0:6[dbus,designer,gui,uitools(+),widgets]`, `dev-python/requests`, `dev-python/vdf`, `dev-python/inputs`, `dev-python/pyxdg`, `dev-python/steam`, `dev-python/pyyaml`, `dev-python/zstandard` |
| xone | 0.5.8 | — |

---

### media-gfx (3)

| Package | Version | Dependencies |
|---------|---------|--------------|
| mandel | 1.0.0 | — |
| rnote | 0.14.2 | `>=gui-libs/gtk-4.18:4`, `>=gui-libs/libadwaita-1.7:1`, `>=dev-libs/glib-2.76:2`, `media-libs/alsa-lib`, `>=x11-libs/cairo-1.18[glib]`, `>=x11-libs/pango-1.50` |
| weasis-bin | 4.7.0 | — |

### media-libs (9) — Graphics/Media Stack with Internal Dependencies

| Package | Version | Dependencies |
|---------|---------|--------------|
| **feather-tk** | 0.17.0 | `dev-cpp/nlohmann_json`, `media-libs/freetype`, `media-libs/libpng`, `sys-libs/zlib`, **`media-libs/lunasvg:=`**, `media-libs/libglvnd`, `sdl2? ( media-libs/libsdl2 )`, `sdl3? ( media-libs/libsdl3 )`, `python? ( dev-python/nanobind )` |
| **lunasvg** | 3.5.0 | **`>=media-libs/plutovg-1.3.0`** |
| **oidn** | 2.3.3-r1 | `dev-cpp/tbb:=`, `dev-lang/ispc`, `cuda? ( nvidia-cuda-toolkit, dev-libs/cutlass )`, `hip? ( dev-util/hip )` |
| **openusd** | 26.05-r1 | `dev-cpp/tbb:=`, `sys-libs/zlib`, `dev-libs/imath:=`, `python? ( dev-python/jinja2 )`, `imaging? ( media-libs/libglvnd, media-libs/opensubdiv, x11-libs/libX11, ptex? ( media-libs/ptex ), opencolorio? ( media-libs/opencolorio ), openimageio? ( media-libs/openimageio ), embree? ( media-libs/embree ), openvdb? ( media-gfx/openvdb, dev-libs/boost ) )`, `usdview? ( dev-python/pyside, dev-python/pyopengl )` |
| **opentimelineio** | 0.18.1-r1 | `dev-libs/imath:=`, `python? ( dev-python/pybind11 )` |
| **plutovg** | 1.3.3 | — |
| **tlrender** | 0.25.0 | `dev-libs/imath:=`, `dev-cpp/nlohmann_json`, `virtual/zlib`, `sys-libs/minizip-ng:=`, **`>=media-libs/opentimelineio-0.18.1-r1:=[python=]`**, **`>=media-libs/feather-tk-0.17`**, `opencolorio? ( media-libs/opencolorio )`, `openexr? ( media-libs/openexr )`, `ffmpeg? ( media-video/ffmpeg dev-cpp/subprocess-h )`, `openimageio? ( media-libs/openimageio )`, `svg? ( media-libs/lunasvg )`, **`openusd? ( media-libs/openusd )`**, `python? ( dev-python/nanobind )` |
| **vkdevicechooser** | 1.0 | **`media-libs/vulkan-loader`** |
| **vulkan-loader** | 1.4.363.0 | `~dev-util/vulkan-headers-${PV}`, `wayland? ( dev-libs/wayland )`, `X? ( x11-base/xorg-proto, x11-libs/libX11, x11-libs/libXrandr )` |

---

### media-video (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| djv | 3.7.5-r1 | — |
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

### sci-ml (10) — Core ML Stack (Internal Dependencies Highlighted)

| Package | Version | **Internal Overlay Dependencies** |
|---------|---------|-----------------------------------|
| **bitsandbytes** | 0.49.2 | `cuda? ( nvidia-cuda-toolkit )`, `rocm? ( dev-util/hip )`, `dev-python/numpy`, **`sci-ml/pytorch`** |
| **datasets** | 4.8.5 | `sci-ml/huggingface_hub`, `sci-ml/pytorch` *(temporary overlay copy; Gentoo still RDEPENDs on sci-ml/caffe2)* |
| **ggml** | 0.23.0 | `cuda? ( nvidia-cuda-toolkit:= )`, `rocm? ( hip, hipBLAS )`, `vulkan? ( media-libs/vulkan-loader )`, `openmp?` |
| **heretic-llm** | 1.4.0 | `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/datasets`, `sci-ml/hf-transfer`, `sci-ml/kernels`, `dev-python/lm-eval`, `dev-python/optuna`, `sci-ml/peft`, `dev-python/langdetect`, `sci-ml/pytorch`, `dev-python/questionary`; `research? ( dev-python/geom-median, dev-python/pacmap )` |
| **hf-transfer** | 0.1.9 | `dev-python/requests` |
| **hf_xet** | 1.5.0 | — |
| **kernels** | 0.14.1 | **`sci-ml/kernels-data`**, **`sci-ml/pytorch`** |
| **kernels-data** | 0.15.2 | — |
| **netron** | 9.0.9 | — |
| **ollama** | 0.34.0 | `>=sci-ml/ggml-0.20.0:=`, `acct-group/ollama`, `acct-user/ollama`, `net-misc/curl:=`, `>=dev-lang/go-1.26.0`, `dev-libs/stb` |
| **onnxruntime** | 1.26.0 | `dev-python/flatbuffers`, `dev-python/numpy`, `dev-python/packaging`, `dev-python/protobuf` |
| **peft** | 0.19.1 | **`sci-ml/accelerate`**, **`sci-ml/pytorch`**, `test? ( sci-ml/bitsandbytes )` |

---

### www-client (2)

| Package | Version | Dependencies |
|---------|---------|--------------|
| firefox-firejail | 2 | `sys-apps/firejail` |
| chromium-firejail | 2 | `sys-apps/firejail` |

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
       └─► sci-ml/kernels
                          │
                          ▼
sci-ml/peft ─────────► sci-ml/pytorch (external) ◄── sci-ml/bitsandbytes
       ▲                                              ▲
       │                                              │
       └──────────── sci-ml/ollama ───────────────────┘
                         │
                         ▼
                  sci-ml/ggml (0.23.0)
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
app-misc/hermes-agent ──► sci-ml/pytorch (external)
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
| **ML Frameworks** | `sci-ml/pytorch` (external), `sci-ml/tokenizers` (external), `sci-ml/safetensors` (external), `sci-ml/huggingface_hub` (external), `sci-ml/transformers` (external) |
| **Media/USD** | `media-libs/openusd`, `media-libs/opencolorio`, `media-libs/openimageio`, `media-video/ffmpeg` |
| **System** | `sys-apps/ripgrep`, `sys-apps/firejail`, `virtual/libudev`, `virtual/udev` |

---

## GURU Candidate Status

Per `GURU_CANDIDATES.md` and project memory, packages ready for GURU submission include:

- **sci-ml/ollama** (with ggml integration)
- **dev-python/mcp** (Model Context Protocol)
- **app-misc/calibre-full-mcp** (unique integration)
- Various **dev-python** packages not in Gentoo

> **Policy**: Ebuilds that mature to sufficient quality should be submitted to the **GURU overlay** for broader Gentoo community use. Decision to publish is per-ebuild and case-by-case.

---

## Summary Statistics

- **Total ebuilds**: 146
- **Categories**: 24
- **Largest category**: dev-python (87 ebuilds, 60%)
- **Internal cross-dependencies**: ~24 packages reference other bakusaiga packages
- **Key dependency hubs**:
  - `sci-ml/pytorch` (external, central ML framework)

---

## Repository Metadata

- **Maintainer**: Letonai Gáspár <gletonai@gmail.com>
- **Host**: GitHub (`ssh://git@github.com/gletonai/bakusaiga.git`)
- **Masters**: gentoo guru
- **Priority**: 50
- **Quality**: experimental
- **Status**: unofficial

---

*Generated from ebuild analysis on 2026-07-22*
