# bakusaiga overlay — master vs dependency grouping

This page lists every ebuild in the overlay and classifies it as either a **master** (top-level installable target) or a **dependency** of another overlay package.  
A package is a *dependency* if another package in this same overlay declares it in `RDEPEND`, `DEPEND`, `BDEPEND`, or `IDEPEND`.  
Account packages (`acct-group/*`, `acct-user/*`) are treated as dependencies of their paired service even when the consumer uses `enewuser`/`enewgroup` rather than a package atom.  
Only **overlay-internal** dependency links are considered for this classification.

- Total distinct packages: **149**
- Masters: **84**
- Dependencies: **65**

## Masters (no other overlay package depends on them)

- `acct-group/litellm` — litellm-0
- `acct-user/litellm` — litellm-0
- `app-accessibility/speech-dispatcher` — speech-dispatcher-0.12.1-r1
- `app-accessibility/whisper-cpp` — whisper-cpp-1.9.1-r1, whisper-cpp-1.9.1-r2, whisper-cpp-1.9.4
- `app-accessibility/whisper-ggml-models` — whisper-ggml-models-20250319
- `app-misc/OpenLinkHub` — OpenLinkHub-0.8.9
- `app-misc/ani-cli` — ani-cli-4.15, ani-cli-5.1
- `app-misc/calibre-full-mcp` — calibre-full-mcp-9999
- `app-misc/hermes-agent-firejail` — hermes-agent-firejail-1
- `app-misc/openclaw` — openclaw-2026.9.4
- `app-misc/tealdeer` — tealdeer-1.8.1
- `dev-embedded/cc65` — cc65-2.19
- `dev-python/antlr4-python3-runtime` — antlr4-python3-runtime-4.13.2, antlr4-python3-runtime-4.9.3
- `dev-python/av` — av-17.0.1
- `dev-python/banks` — banks-2.4.2, banks-2.5.1
- `dev-python/chromadb` — chromadb-1.5.9
- `dev-python/ctranslate2` — ctranslate2-4.7.2
- `dev-python/dataclasses-json` — dataclasses-json-0.6.7
- `dev-python/dirtyjson` — dirtyjson-1.0.8
- `dev-python/ghidrecomp` — ghidrecomp-0.5.9
- `dev-python/ghidriff` — ghidriff-1.0.0
- `dev-python/ghidra-mcp-bridge` — ghidra-mcp-bridge-6.0.0
- `dev-python/durationpy` — durationpy-0.10, durationpy-0.11
- `dev-python/grep-ast` — grep-ast-0.9.0
- `dev-python/hydra-core` — hydra-core-1.3.2
- `dev-python/icalendar-searcher` — icalendar-searcher-1.0.6
- `dev-python/inputs` — inputs-0.5
- `dev-python/iopath` — iopath-0.1.10
- `dev-python/json-logic` — json-logic-0.7.0_alpha0
- `dev-python/kubernetes` — kubernetes-33.1.0
- `dev-python/libvalkey` — libvalkey-4.0.1
- `dev-python/limits` — limits-5.8.0
- `dev-python/llama-index-workflows` — llama-index-workflows-2.22.2
- `dev-python/magika` — magika-0.6.1
- `dev-python/markitdown` — markitdown-0.1.6, markitdown-0.1.7
- `dev-python/mmh3` — mmh3-5.2.1, mmh3-5.3.0
- `dev-python/mslex` — mslex-1.3.0
- `dev-python/ollama` — ollama-0.6.2
- `dev-python/omegaconf` — omegaconf-2.3.0, omegaconf-2.3.1
- `dev-python/opentelemetry-exporter-otlp-proto-grpc` — opentelemetry-exporter-otlp-proto-grpc-1.43.0, opentelemetry-exporter-otlp-proto-grpc-1.44.0
- `dev-python/py-rust-stemmers` — py-rust-stemmers-0.1.8
- `dev-python/pybase64` — pybase64-1.4.3
- `dev-python/pycryptodomex` — pycryptodomex-3.23.0
- `dev-python/pymupdf` — pymupdf-1.27.2.3
- `dev-python/pypika` — pypika-0.51.1
- `dev-python/sam2` — sam2-1.1.0
- `dev-python/steam` — steam-2.0.0-r1
- `dev-python/tiktoken` — tiktoken-0.13.0
- `dev-python/tinytag` — tinytag-2.2.1, tinytag-2.3.2
- `dev-python/torchcodec` — torchcodec-0.15.0, torchcodec-0.16.0
- `dev-python/ultralytics` — ultralytics-8.4.110, ultralytics-8.4.155
- `dev-python/ultralytics-thop` — ultralytics-thop-2.0.19
- `dev-python/wassima` — wassima-2.1.1, wassima-2.1.4
- `dev-qt/qt-creator` — qt-creator-20.0.0
- `dev-util/claude-code-firejail` — claude-code-firejail-1
- `dev-util/ghidra-mcp`
  - `dev-util/ghidra`
  - `dev-python/ghidra-mcp-bridge` (the MCP client side, not a package dependency)
- `dev-util/codex-firejail` — codex-firejail-1

- `dev-util/ghidra-emotionengine-reloaded` — ghidra-emotionengine-reloaded-2.1.38
- `dev-util/ghidra-frida-hook-gen` — ghidra-frida-hook-gen-2026.09.03
- `dev-util/ghidra-gamecube-loader` — ghidra-gamecube-loader-1.3.1
- `dev-util/ghidra-golang-analyzer` — ghidra-golang-analyzer-1.4.0
- `dev-util/ghidra-lx-loader` — ghidra-lx-loader-12.0.1
- `dev-util/ghidra-nativeaot` — ghidra-nativeaot-1.1.0
- `dev-util/ghidra-superfx` — ghidra-superfx-0.3.2
- `dev-util/ghidra-switch-loader` — ghidra-switch-loader-1.6.1_p20260921
- `dev-util/ghidra-mcp` — ghidra-mcp-6.0.0
- `dev-util/recoverjumptable` — recoverjumptable-0_p20260716
- `dev-util/ghidra-retro-machines` — ghidra-retro-machines-0_p20261010
- `dev-util/kernelshark` — kernelshark-2.4.0-r1
- `dev-util/kickassembler` — kickassembler-5.25
- `dev-util/kimi-code` — kimi-code-0.43.1
- `dev-util/relaunch64` — relaunch64-3.3.7
- `dev-util/rz-ghidra` — rz-ghidra-0.9.0
- `dev-vcs/gitte` — gitte-0.10.0, gitte-0.10.1
- `dev-vcs/mercurial` — mercurial-7.1.2-r1
- `games-emulation/c64-ultimate-toolbox` — c64-ultimate-toolbox-0.0.1_p20260414
- `games-emulation/retrodebugger` — retrodebugger-0.64.76
- `games-fps/vkQuake` — vkQuake-1.35.0
- `games-util/ProtonUp-Qt` — ProtonUp-Qt-2.15.1
- `media-gfx/mandel` — mandel-1.0.0
- `media-gfx/rnote` — rnote-0.14.2
- `media-gfx/weasis-bin` — weasis-bin-4.7.1, weasis-bin-4.7.3
- `media-libs/feather-tk` — feather-tk-0.9.0
- `media-libs/oidn` — oidn-2.3.3-r1, oidn-2.5.1
- `media-libs/plutovg` — plutovg-1.3.3
- `media-libs/tlrender` — tlrender-0.18.0
- `media-libs/vkdevicechooser` — vkdevicechooser-1.0
- `media-video/djv` — djv-3.4.2, djv-3.6.0
- `media-video/mp4analyser` — mp4analyser-1.1
- `net-misc/ntfy` — ntfy-2.24.0
- `net-misc/searxng` — searxng-0_p20260902, searxng-9999
- `net-wireless/hcxtools` — hcxtools-7.1.2
- `sci-ml/gloo` — gloo-2025.12.02
- `sci-ml/heretic-llm` — heretic-llm-1.4.0
- `sci-ml/hf_xet` — hf_xet-1.5.0
- `sci-ml/netron` — netron-9.1.9, netron-9.2.8
- `sci-ml/ollama` — ollama-0.32.11, ollama-0.32.15, ollama-0.32.6, ollama-0.33.2, ollama-0.33.3, ollama-0.34.0, ollama-0.34.1, ollama-0.34.2
- `sci-ml/onnxruntime` — onnxruntime-1.26.0, onnxruntime-1.30.0
- `www-client/chromium-firejail` — chromium-firejail-1
- `www-client/firefox-firejail` — firefox-firejail-1

## Dependencies (consumed by other overlay packages)

- `acct-group/calibre` — calibre-0 → consumed by: `app-misc/calibre-full-mcp`
- `acct-group/ntfy` — ntfy-0 → consumed by: `net-misc/ntfy`
- `acct-group/ollama` — ollama-0 → consumed by: `sci-ml/ollama`
- `acct-group/openlinkhub` — openlinkhub-0 → consumed by: `app-misc/OpenLinkHub`
- `acct-group/searxng` — searxng-0 → consumed by: `net-misc/searxng`
- `acct-user/calibre` — calibre-0 → consumed by: `app-misc/calibre-full-mcp`
- `acct-user/ntfy` — ntfy-0 → consumed by: `net-misc/ntfy`
- `acct-user/ollama` — ollama-3 → consumed by: `sci-ml/ollama`
- `acct-user/openlinkhub` — openlinkhub-0 → consumed by: `app-misc/OpenLinkHub`
- `acct-user/searxng` — searxng-0 → consumed by: `net-misc/searxng`
- `app-misc/hermes-agent` — hermes-agent-2026.7.20, hermes-agent-2026.9.14 → consumed by: `app-misc/hermes-agent-firejail`
- `dev-java/appframework` — appframework-1.0.3 → consumed by: `dev-util/relaunch64`
- `dev-java/flatlaf` — flatlaf-3.5.4 → consumed by: `dev-util/ghidra`
- `dev-java/h2` — h2-2.2.220 → consumed by: `dev-util/ghidra` (`bsim`)
- `dev-java/jython` — jython-2.7.4 → consumed by: `dev-util/ghidra` (`jython`)
- `dev-java/swing-worker` — swing-worker-1.1 → consumed by: `dev-java/appframework`
- `dev-libs/libvalkey` — libvalkey-0.4.0 → consumed by: `dev-python/libvalkey`
- `dev-python/annoy` — annoy-1.17.3 → consumed by: `dev-python/pacmap`
- `dev-python/anthropic` — anthropic-0.104.1, anthropic-1.6.0 → consumed by: `app-misc/hermes-agent`
- `dev-python/cobble` — cobble-0.1.4 → consumed by: `dev-python/mammoth`
- `dev-python/dataproperty` — dataproperty-1.1.0, dataproperty-1.1.1 → consumed by: `dev-python/pytablewriter`, `dev-python/tabledata`
- `dev-python/fastapi` — fastapi-0.136.3 → consumed by: `app-misc/hermes-agent`
- `dev-python/faster-whisper` — faster-whisper-1.2.1 → consumed by: `app-misc/hermes-agent`
- `dev-python/fire` — fire-0.7.1 → consumed by: `app-misc/hermes-agent`
- `dev-python/flask-limiter` — flask-limiter-4.1.1 → consumed by: `net-misc/searxng`
- `dev-python/geom-median` — geom-median-0.1.0 → consumed by: `sci-ml/heretic-llm`
- `dev-python/griffe` — griffe-2.0.2, griffe-2.3.0 → consumed by: `dev-python/banks`
- `dev-python/importlib-resources` — importlib-resources-7.1.0 → consumed by: `dev-python/chromadb`
- `dev-python/langdetect` — langdetect-1.0.9 → consumed by: `sci-ml/heretic-llm`
- `dev-python/llama-index-instrumentation` — llama-index-instrumentation-0.5.0 → consumed by: `dev-python/llama-index-workflows`
- `dev-python/lm-eval` — lm-eval-0.4.12, lm-eval-0.4.13 → consumed by: `sci-ml/heretic-llm`
- `dev-python/mammoth` — mammoth-1.12.0, mammoth-1.12.2 → consumed by: `dev-python/markitdown`
- `dev-python/markdownify` — markdownify-1.2.3 → consumed by: `dev-python/markitdown`
- `dev-python/mbstrdecoder` — mbstrdecoder-1.1.5 → consumed by: `dev-python/dataproperty`, `dev-python/pytablewriter`, `dev-python/typepy`
- `dev-python/mcp` — mcp-1.27.2, mcp-2.2.0 → consumed by: `app-misc/calibre-full-mcp`, `app-misc/hermes-agent`
- `dev-python/nltk` — nltk-3.9.4 → consumed by: `app-misc/calibre-full-mcp`
- `dev-python/openai` — openai-2.38.0, openai-3.15.0 → consumed by: `app-misc/hermes-agent`
- `dev-python/openai-whisper` — openai-whisper-20250625 → consumed by: `app-misc/hermes-agent`
- `dev-python/optuna` — optuna-4.8.0, optuna-5.0.0 → consumed by: `sci-ml/heretic-llm`
- `dev-python/pacmap` — pacmap-0.9.1 → consumed by: `sci-ml/heretic-llm`
- `dev-python/pipcl` — pipcl-7 → consumed by: `dev-python/pymupdf`
- `dev-python/pymupdf-fonts` — pymupdf-fonts-1.0.5 → consumed by: `dev-python/pymupdf`
- `dev-python/pytablewriter` — pytablewriter-1.2.1 → consumed by: `dev-python/lm-eval`
- `dev-python/python-pptx` — python-pptx-1.0.2 → consumed by: `dev-python/markitdown`
- `dev-python/questionary` — questionary-2.1.1 → consumed by: `sci-ml/heretic-llm`
- `dev-python/sacremoses` — sacremoses-0.1.1, sacremoses-0.2.0 → consumed by: `dev-python/lm-eval`
- `dev-python/sounddevice` — sounddevice-0.5.5, sounddevice-0.5.6 → consumed by: `app-misc/hermes-agent`
- `dev-python/tabledata` — tabledata-1.3.5 → consumed by: `dev-python/pytablewriter`
- `dev-python/tree-sitter-language-pack` — tree-sitter-language-pack-1.8.1 → consumed by: `dev-python/grep-ast`
- `dev-python/typepy` — typepy-2.0.0 → consumed by: `dev-python/dataproperty`, `dev-python/pytablewriter`, `dev-python/tabledata`
- `dev-python/typing-inspect` — typing-inspect-0.9.0 → consumed by: `dev-python/dataclasses-json`
- `dev-python/whitenoise` — whitenoise-6.12.0 → consumed by: `net-misc/searxng`
- `dev-python/word2vec` — word2vec-0.11.1 → consumed by: `dev-python/lm-eval`
- `dev-python/jpype` — jpype-1.5.2 → consumed by: `dev-python/pyghidra`
- `dev-python/mdutils` — mdutils-1.6.0 → consumed by: `dev-python/ghidriff`
- `dev-python/pyghidra` — pyghidra-3.1.0 → consumed by: `dev-python/ghidrecomp`, `dev-python/ghidriff`
- `dev-util/claude-code` — claude-code-2.1.263 → consumed by: `dev-util/claude-code-firejail`
- `dev-util/ghidra` — ghidra-12.1.4 → consumed by: `dev-util/ghidra-emotionengine-reloaded`, `dev-util/ghidra-frida-hook-gen`, `dev-util/ghidra-gamecube-loader`, `dev-util/ghidra-golang-analyzer`, `dev-util/ghidra-lx-loader`, `dev-util/ghidra-nativeaot`, `dev-util/ghidra-superfx`, `dev-util/ghidra-switch-loader`, `dev-util/ghidra-mcp`, `dev-util/ghidra-retro-machines`, `dev-util/recoverjumptable`
- `media-libs/lunasvg` — lunasvg-3.5.0 → consumed by: `media-libs/feather-tk`
- `media-libs/opensubdiv` — opensubdiv-3.6.1 → consumed by: `media-libs/openusd`
- `media-libs/openusd` — openusd-26.05 → consumed by: `media-libs/tlrender`
- `media-libs/vulkan-loader` — vulkan-loader-1.4.341.0, vulkan-loader-1.4.350.0 → consumed by: `app-accessibility/whisper-cpp`, `games-fps/vkQuake`, `media-libs/vkdevicechooser`, `sci-ml/ggml`
- `net-libs/usockets` — usockets-0.8.8 → consumed by: `games-emulation/retrodebugger`
- `sci-ml/accelerate` — accelerate-1.13.0-r1 → consumed by: `sci-ml/heretic-llm`, `sci-ml/peft`
- `sci-ml/bitsandbytes` — bitsandbytes-0.49.2 → consumed by: `sci-ml/heretic-llm`, `sci-ml/peft`
- `sci-ml/datasets` — datasets-4.8.5 → consumed by: `sci-ml/heretic-llm`
- `sci-ml/ggml` — ggml-0.18.1, ggml-0.19.0, ggml-0.20.2, ggml-0.21.0, ggml-0.22.0, ggml-0.23.0, ggml-0.24.0 → consumed by: `app-accessibility/whisper-cpp`, `sci-ml/ollama`
- `sci-ml/hf-transfer` — hf-transfer-0.1.9 → consumed by: `sci-ml/heretic-llm`
- `sci-ml/kernels` — kernels-0.14.1 → consumed by: `sci-ml/heretic-llm`
- `sci-ml/kernels-data` — kernels-data-0.15.2 → consumed by: `sci-ml/kernels`
- `sci-ml/peft` — peft-0.19.1 → consumed by: `sci-ml/heretic-llm`
- `sci-ml/pytorch` — pytorch-2.13.0-r3 → consumed by: `app-misc/hermes-agent`, `dev-python/torchcodec`, `dev-python/ultralytics-thop`, `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/datasets`, `sci-ml/heretic-llm`, `sci-ml/kernels`, `sci-ml/peft`

## Local dependency chains by master

Overlay-internal dependency trees rooted at each master.  Only dependencies that exist inside this overlay are shown.

### `app-accessibility/whisper-cpp`

- `media-libs/vulkan-loader`
- `sci-ml/ggml`
  - `media-libs/vulkan-loader`

### `app-misc/OpenLinkHub`

- `acct-group/openlinkhub`
- `acct-user/openlinkhub`

### `app-misc/calibre-full-mcp`

- `acct-group/calibre`
- `acct-user/calibre`
- `dev-python/mcp`
- `dev-python/nltk`

### `app-misc/hermes-agent-firejail`

- `app-misc/hermes-agent`
  - `dev-python/anthropic`
  - `dev-python/fastapi`
  - `dev-python/faster-whisper`
  - `dev-python/fire`
  - `dev-python/mcp`
  - `dev-python/openai`
  - `dev-python/openai-whisper`
  - `dev-python/sounddevice`
  - `sci-ml/pytorch`

### `dev-python/banks`

- `dev-python/griffe`

### `dev-python/chromadb`

- `dev-python/importlib-resources`

### `dev-python/dataclasses-json`

- `dev-python/typing-inspect`

### `dev-python/grep-ast`

- `dev-python/tree-sitter-language-pack`

### `dev-python/libvalkey`

- `dev-libs/libvalkey`

### `dev-python/llama-index-workflows`

- `dev-python/llama-index-instrumentation`

### `dev-python/markitdown`

- `dev-python/mammoth`
  - `dev-python/cobble`
- `dev-python/markdownify`
- `dev-python/python-pptx`

### `dev-python/pymupdf`

- `dev-python/pipcl`
- `dev-python/pymupdf-fonts`

### `dev-python/torchcodec`

- `sci-ml/pytorch`

### `dev-python/ultralytics-thop`

- `sci-ml/pytorch`

### `dev-python/ghidriff` and `dev-python/ghidrecomp`

Both drive Ghidra headless through `pyghidra`, which needs a Ghidra install and the jpype
version that Ghidra's PyGhidra is built against.

- `dev-python/pyghidra`
  - `dev-python/jpype`
  - `dev-python/packaging`
  - `dev-util/ghidra`
- `dev-python/mdutils` (`ghidriff` only)

### `dev-util/claude-code-firejail`

- `dev-util/claude-code`

### `dev-util/ghidra-*` (the extension family)

Each extension builds with `eclass/ghidra-extension.eclass` against an installed
`dev-util/ghidra`, which is itself built with `eclass/gradle.eclass`. Ghidra uses the
packaged runtimes instead of shipping its own copies of them.

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2` (`bsim`)
  - `dev-java/jython` (`jython`)
  - `sci-mathematics/z3[java]` (`z3`)

### `dev-util/relaunch64`

- `dev-java/appframework`
  - `dev-java/swing-worker`

### `games-emulation/retrodebugger`

- `net-libs/usockets`

### `games-fps/vkQuake`

- `media-libs/vulkan-loader`

### `media-libs/feather-tk`

- `media-libs/lunasvg`

### `media-libs/tlrender`

- `media-libs/openusd`
  - `media-libs/opensubdiv`

### `media-libs/vkdevicechooser`

- `media-libs/vulkan-loader`

### `net-misc/ntfy`

- `acct-group/ntfy`
- `acct-user/ntfy`

### `net-misc/searxng`

- `acct-group/searxng`
- `acct-user/searxng`
- `dev-python/flask-limiter`
- `dev-python/whitenoise`

### `sci-ml/heretic-llm`

- `dev-python/geom-median`
- `dev-python/langdetect`
- `dev-python/lm-eval`
  - `dev-python/pytablewriter`
    - `dev-python/dataproperty`
      - `dev-python/mbstrdecoder`
      - `dev-python/typepy`
        - `dev-python/mbstrdecoder`
    - `dev-python/mbstrdecoder`
    - `dev-python/tabledata`
      - `dev-python/dataproperty`
        - `dev-python/mbstrdecoder`
        - `dev-python/typepy`
          - `dev-python/mbstrdecoder`
      - `dev-python/typepy`
        - `dev-python/mbstrdecoder`
    - `dev-python/typepy`
      - `dev-python/mbstrdecoder`
  - `dev-python/sacremoses`
  - `dev-python/word2vec`
- `dev-python/optuna`
- `dev-python/pacmap`
  - `dev-python/annoy`
- `dev-python/questionary`
- `sci-ml/accelerate`
  - `sci-ml/pytorch`
- `sci-ml/bitsandbytes`
  - `sci-ml/pytorch`
- `sci-ml/datasets`
  - `sci-ml/pytorch`
- `sci-ml/hf-transfer`
- `sci-ml/kernels`
  - `sci-ml/kernels-data`
  - `sci-ml/pytorch`
- `sci-ml/peft`
  - `sci-ml/accelerate`
    - `sci-ml/pytorch`
  - `sci-ml/bitsandbytes`
    - `sci-ml/pytorch`
  - `sci-ml/pytorch`
- `sci-ml/pytorch`

### `sci-ml/ollama`

- `acct-group/ollama`
- `acct-user/ollama`
- `sci-ml/ggml`
  - `media-libs/vulkan-loader`

