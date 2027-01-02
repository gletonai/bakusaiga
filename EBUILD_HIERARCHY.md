# bakusaiga overlay — master vs dependency grouping

This page lists every ebuild in the overlay and classifies it as either a **master** (top-level installable target) or a **dependency** of another overlay package.  
A package is a *dependency* if another package in this same overlay declares it in `RDEPEND`, `DEPEND`, `BDEPEND`, or `IDEPEND`.  
Only **overlay-internal** dependency links are considered for this classification.  Derived from the expanded dependency strings in `metadata/md5-cache`, so USE conditionals are collapsed.

- Total distinct packages: **282**
- Masters: **91**
- Dependencies: **191**

## Masters (no other overlay package depends on them)

- `acct-user/calibre` — 0
- `app-accessibility/speech-dispatcher` — 0.12.1-r1
- `app-accessibility/whisper-cpp` — 1.9.6
- `app-accessibility/whisper-ggml-models` — 20250319
- `app-emulation/fs-uae` — 3.2.35
- `app-misc/OpenLinkHub` — 0.9.6
- `app-misc/ani-cli` — 5.2
- `app-misc/calibre-mcp` — 0.2.0_p20261128, 9999
- `app-misc/crush-firejail` — 1-r3
- `app-misc/tmog-bin` — 1.1.1
- `dev-python/cratermaker` — 2026.12.3_alpha0
- `dev-python/craterpy` — 0.11.2
- `dev-python/ctranslate2` — 4.9.2
- `dev-python/fiona` — 1.10.1-r1
- `dev-python/geom-median` — 0.1.0
- `dev-python/ghidra-mcp-bridge` — 7.1.0
- `dev-python/ghidrecomp` — 0.5.9
- `dev-python/ghidriff` — 1.1.0
- `dev-python/il2cpp-ghidrah` — 0.2.2
- `dev-python/impact-effect` — 1.0.0
- `dev-python/ollama` — 0.6.5
- `dev-python/openai-whisper` — 20250625
- `dev-python/pacmap` — 0.9.1
- `dev-python/sam2` — 1.1.0
- `dev-python/torchcodec` — 1.0.0
- `dev-python/ultralytics` — 8.4.233
- `dev-util/breakpad` — 2026.07.24
- `dev-util/c64-assembler-studio` — 0.4.0
- `dev-util/claude-code-firejail` — 1-r2
- `dev-util/codex-firejail` — 1-r3
- `dev-util/ghidra-emotionengine-reloaded` — 2.1.39
- `dev-util/ghidra-firejail` — 1
- `dev-util/ghidra-frida-hook-gen` — 2026.10.11
- `dev-util/ghidra-gamecube-loader` — 1.3.1
- `dev-util/ghidra-golang-analyzer` — 1.4.0
- `dev-util/ghidra-lx-loader` — 12.0.1
- `dev-util/ghidra-mcp` — 7.1.0
- `dev-util/ghidra-nativeaot` — 1.1.0
- `dev-util/ghidra-retro-machines` — 0_p20261211
- `dev-util/ghidra-superfx` — 0.3.2
- `dev-util/ghidra-switch-loader` — 1.6.1_p20260921
- `dev-util/goose-firejail` — 1-r2
- `dev-util/iaito` — 6.2.6
- `dev-util/kernelshark` — 2.4.0-r1
- `dev-util/kickassembler` — 5.25
- `dev-util/recoverjumptable` — 0_p20260716
- `dev-util/relaunch64` — 3.3.7
- `dev-util/rz-ghidra` — 0.9.0
- `dev-vcs/git-filter-repo` — 2.47.0-r1
- `dev-vcs/gitte` — 0.11.1
- `dev-vcs/mercurial` — 7.2.6
- `games-action/diaspora` — 1.1.4
- `games-action/fotg` — 2.0.4
- `games-action/oolite` — 1.92.1.0
- `games-action/vegastrike` — 0.9.1
- `games-action/wing-commander-saga` — 0.9.65
- `games-emulation/c64-ultimate-toolbox` — 0.0.1_p20260414
- `games-emulation/c64uv` — 0.4.0
- `games-emulation/retrodebugger` — 0.64.76
- `games-fps/chocolate-doom` — 3.1.1
- `games-fps/vkQuake` — 1.37.0
- `games-simulation/gravbattle` — 0.1.0
- `games-simulation/pioneer` — 20260907
- `games-util/ProtonUp-Qt` — 2.16.0
- `games-util/basis_universal` — 3.0.0
- `media-gfx/blender` — 5.3.0
- `media-gfx/comfyui-firejail` — 1
- `media-gfx/mandel` — 1.3.2
- `media-gfx/mandel-rs` — 0.1.2
- `media-gfx/rnote` — 0.14.2
- `media-gfx/weasis-bin` — 4.8.1
- `media-libs/vkdevicechooser` — 1.0
- `media-video/djv` — 3.8.0
- `media-video/mp4analyser` — 1.1
- `net-misc/searxng` — 0_p20261211, 9999
- `net-wireless/hcxtools` — 8.1.0
- `net-wireless/raven-scope` — 0.1.0_p20260618-r5, 9999
- `sci-astronomy/spice-meta` — 1
- `sci-astronomy/swarp` — 2.41.5
- `sci-ml/heretic-llm` — 2.1.0
- `sci-ml/hf-transfer` — 0.1.9
- `sci-ml/llama-cpp-scripts` — 1.1.1
- `sci-ml/ml-fastframes` — 20261118-r1
- `sci-ml/netron` — 9.3.9
- `sci-ml/ollama` — 0.40.25
- `sci-ml/onnxruntime` — 1.32.0
- `sci-ml/strata` — 0.2.29
- `sys-process/gputaskman` — 0.6.0
- `www-client/chromium-firejail` — 2
- `www-client/firefox-firejail` — 2
- `www-client/helium` — 0.23.1

## Dependencies (consumed by other overlay packages)

- `acct-group/calibre` — 0 → consumed by: `acct-user/calibre`
- `acct-group/openlinkhub` — 0 → consumed by: `acct-user/openlinkhub`, `app-misc/OpenLinkHub`
- `acct-user/openlinkhub` — 0 → consumed by: `app-misc/OpenLinkHub`
- `app-misc/crush` — 1.2.1 → consumed by: `app-misc/crush-firejail`
- `dev-cpp/subprocess-h` — 0.0_p20261105 → consumed by: `media-libs/tlrender`
- `dev-java/appframework` — 1.0.3 → consumed by: `dev-util/relaunch64`
- `dev-java/flatlaf` — 3.5.4, 3.8 → consumed by: `dev-util/ghidra`
- `dev-java/h2` — 2.2.220, 2.5.252 → consumed by: `dev-util/ghidra`
- `dev-java/jython` — 2.7.4, 2.7.5 → consumed by: `dev-util/ghidra`
- `dev-java/swing-worker` — 1.1 → consumed by: `dev-java/appframework`
- `dev-libs/imath` — 3.2.3 → consumed by: `media-gfx/blender`, `media-gfx/openvdb`, `media-libs/opencolorio`, `media-libs/opentimelineio`, `media-libs/openusd`, `media-libs/tlrender`
- `dev-libs/jolt` — 5.7.0-r1 → consumed by: `games-simulation/gravbattle`
- `dev-python/annoy` — 1.17.3 → consumed by: `dev-python/pacmap`
- `dev-python/antimeridian` — 0.5.0 → consumed by: `dev-python/craterpy`, `dev-python/planetarypy`, `dev-python/uxarray`
- `dev-python/antlr4-python3-runtime` — 4.9.3 → consumed by: `dev-python/hydra-core`, `dev-python/omegaconf`, `dev-python/sam2`
- `dev-python/astropy` — 8.0.3 → consumed by: `dev-python/astropy-healpix`, `dev-python/planetarypy`
- `dev-python/astropy-healpix` — 2.0.1 → consumed by: `dev-python/craterstats`
- `dev-python/astropy-iers-data` — 0.2026.12.28.0.32.20 → consumed by: `dev-python/astropy`
- `dev-python/cligj` — 0.7.2-r1 → consumed by: `dev-python/fiona`, `dev-python/rasterstats`
- `dev-python/comfy-aimdo` — 0.6.2 → consumed by: `media-gfx/comfyui`
- `dev-python/comfy-kitchen` — 0.2.43 → consumed by: `media-gfx/comfyui`
- `dev-python/comfyui-embedded-docs` — 0.5.19 → consumed by: `media-gfx/comfyui`
- `dev-python/comfyui-frontend-package` — 1.61.13 → consumed by: `media-gfx/comfyui`
- `dev-python/craterstats` — 3.7.1 → consumed by: `dev-python/cratermaker`
- `dev-python/curl-cffi` — 0.17.1 → consumed by: `net-misc/searxng`
- `dev-python/cytoolz` — 1.2.0 → consumed by: `dev-python/dustgoggles`
- `dev-python/dataproperty` — 1.1.1 → consumed by: `dev-python/pytablewriter`, `dev-python/tabledata`
- `dev-python/dustgoggles` — 0.7.6 → consumed by: `dev-python/pdr`
- `dev-python/einops` — 0.8.2 → consumed by: `media-gfx/comfyui`, `sci-ml/ml-fastframes`, `sci-ml/spandrel`
- `dev-python/extension-helpers` — 1.5.0 → consumed by: `dev-python/astropy`, `dev-python/astropy-healpix`
- `dev-python/flask-limiter` — 4.1.1 → consumed by: `net-misc/searxng`
- `dev-python/geopandas` — 1.1.4 → consumed by: `dev-python/cratermaker`, `dev-python/craterpy`, `dev-python/uxarray`
- `dev-python/h5netcdf` — 1.9.0 → consumed by: `dev-python/cratermaker`
- `dev-python/healpix` — 2025.1 → consumed by: `dev-python/uxarray`
- `dev-python/hydra-core` — 1.3.8 → consumed by: `dev-python/sam2`
- `dev-python/inputs` — 0.5 → consumed by: `games-util/ProtonUp-Qt`
- `dev-python/iopath` — 0.1.10 → consumed by: `dev-python/sam2`
- `dev-python/jpype` — 1.8.1 → consumed by: `dev-python/pyghidra`, `dev-util/ghidra`
- `dev-python/limits` — 5.8.0 → consumed by: `dev-python/flask-limiter`
- `dev-python/lm-eval` — 0.4.13 → consumed by: `sci-ml/heretic-llm`
- `dev-python/mbstrdecoder` — 1.1.5 → consumed by: `dev-python/dataproperty`, `dev-python/pytablewriter`, `dev-python/typepy`
- `dev-python/mcp` — 1.30.0, 2.3.0 → consumed by: `app-misc/calibre-mcp`, `dev-python/ghidra-mcp-bridge`
- `dev-python/mcp-types` — 2.3.0 → consumed by: `dev-python/mcp`
- `dev-python/mdutils` — 1.6.0, 1.8.1 → consumed by: `dev-python/ghidriff`
- `dev-python/nltk` — 3.10.4 → consumed by: `dev-python/rouge-score`
- `dev-python/nvidia-ml-py` — 13.620.70 → consumed by: `sys-process/gputaskman`
- `dev-python/omegaconf` — 2.3.1 → consumed by: `dev-python/hydra-core`
- `dev-python/optuna` — 5.1.0 → consumed by: `sci-ml/heretic-llm`
- `dev-python/palettable` — 3.3.3 → consumed by: `dev-python/craterstats`
- `dev-python/pdr` — 1.4.4 → consumed by: `dev-python/planetarypy`
- `dev-python/planetarypy` — 0.85.0 → consumed by: `dev-python/craterpy`
- `dev-python/pvl` — 1.3.2 → consumed by: `dev-python/planetarypy`
- `dev-python/pyerfa` — 2.0.1.5-r1 → consumed by: `dev-python/astropy`
- `dev-python/pyghidra` — 3.2.0 → consumed by: `dev-python/ghidrecomp`, `dev-python/ghidriff`
- `dev-python/pyogrio` — 0.13.0 → consumed by: `dev-python/geopandas`, `dev-python/rasterstats`
- `dev-python/pytablewriter` — 1.2.1 → consumed by: `dev-python/lm-eval`
- `dev-python/pyvista` — 0.49.3 → consumed by: `dev-python/cratermaker`
- `dev-python/pyvista-validation` — 0.2.2 → consumed by: `dev-python/pyvista`
- `dev-python/rasterstats` — 0.23.0 → consumed by: `dev-python/craterpy`
- `dev-python/rioxarray` — 0.25.3 → consumed by: `dev-python/planetarypy`
- `dev-python/rms-vax` — 1.1.0 → consumed by: `dev-python/pdr`
- `dev-python/rouge-score` — 0.1.2 → consumed by: `dev-python/lm-eval`
- `dev-python/sacrebleu` — 2.6.0 → consumed by: `dev-python/lm-eval`
- `dev-python/scooby` — 0.12.1 → consumed by: `dev-python/pyvista`
- `dev-python/spatialpandas` — 0.6.0 → consumed by: `dev-python/uxarray`
- `dev-python/spherely` — 0.1.1 → consumed by: `dev-python/craterstats`
- `dev-python/spiceypy` — 8.4.0 → consumed by: `games-simulation/gravbattle`, `sci-astronomy/spice-meta`
- `dev-python/steam` — 2.0.0-r1 → consumed by: `games-util/ProtonUp-Qt`
- `dev-python/tabledata` — 1.3.5 → consumed by: `dev-python/pytablewriter`
- `dev-python/trampoline` — 0.1.2 → consumed by: `sci-ml/torchsde`
- `dev-python/typepy` — 2.0.0 → consumed by: `dev-python/dataproperty`, `dev-python/pytablewriter`, `dev-python/tabledata`
- `dev-python/ultralytics-thop` — 2.2.5 → consumed by: `dev-python/ultralytics`
- `dev-python/uxarray` — 2026.12.0 → consumed by: `dev-python/cratermaker`
- `dev-python/whitenoise` — 6.12.0 → consumed by: `net-misc/searxng`
- `dev-python/wifi-densepose` — 2.0.0 → consumed by: `net-wireless/raven-scope`
- `dev-python/word2number` — 1.1 → consumed by: `dev-python/lm-eval`
- `dev-util/ghidra` — 12.2 → consumed by: `dev-python/il2cpp-ghidrah`, `dev-python/pyghidra`, `dev-util/ghidra-emotionengine-reloaded`, `dev-util/ghidra-firejail`, `dev-util/ghidra-frida-hook-gen`, `dev-util/ghidra-gamecube-loader`, `dev-util/ghidra-golang-analyzer`, `dev-util/ghidra-lx-loader`, `dev-util/ghidra-mcp`, `dev-util/ghidra-nativeaot`, `dev-util/ghidra-retro-machines`, `dev-util/ghidra-superfx`, `dev-util/ghidra-switch-loader`, `dev-util/recoverjumptable`
- `dev-util/goose` — 1.63.0 → consumed by: `dev-util/goose-firejail`
- `dev-util/radare2` — 6.2.6 → consumed by: `dev-util/iaito`
- `games-action/vegastrike-data-vsutcs` — 0.9.1 → consumed by: `games-action/vegastrike`
- `media-gfx/comfyui` — 0.48.2 → consumed by: `media-gfx/comfyui-firejail`
- `media-gfx/openvdb` — 14.0.0 → consumed by: `media-gfx/blender`, `media-libs/openusd`
- `media-libs/draco` — 1.5.9 → consumed by: `media-gfx/blender`
- `media-libs/feather-tk` — 0.21.0 → consumed by: `media-libs/tlrender`, `media-video/djv`
- `media-libs/lunasvg` — 3.5.0 → consumed by: `media-libs/feather-tk`, `media-libs/tlrender`
- `media-libs/meshoptimizer` — 1.3 → consumed by: `media-gfx/blender`
- `media-libs/oidn` — 2.5.1 → consumed by: `media-gfx/blender`
- `media-libs/opencolorio` — 2.6.0 → consumed by: `games-simulation/gravbattle`, `media-gfx/blender`, `media-libs/openusd`, `media-libs/tlrender`
- `media-libs/opentimelineio` — 0.18.1-r1 → consumed by: `media-libs/tlrender`
- `media-libs/openusd` — 26.11.1 → consumed by: `media-libs/tlrender`
- `media-libs/plutovg` — 1.3.3 → consumed by: `media-libs/lunasvg`
- `media-libs/tlrender` — 0.29.0 → consumed by: `media-video/djv`
- `media-libs/vulkan-loader` — 1.4.357.0-r1, 1.4.363.0-r1 → consumed by: `app-accessibility/whisper-cpp`, `games-fps/vkQuake`, `games-simulation/gravbattle`, `media-gfx/blender`, `media-gfx/mandel`, `media-gfx/mandel-rs`, `media-libs/vkdevicechooser`
- `net-libs/usockets` — 0.8.8 → consumed by: `games-emulation/retrodebugger`
- `net-misc/curl-impersonate` — 2.4.2 → consumed by: `dev-python/curl-cffi`
- `sci-astronomy/spice-kernels` — 20261211 → consumed by: `games-simulation/gravbattle`, `sci-astronomy/spice-kernels-apollo`, `sci-astronomy/spice-kernels-artemis`, `sci-astronomy/spice-kernels-bepicolombo`, `sci-astronomy/spice-kernels-cassini-2000-2017-set`, `sci-astronomy/spice-kernels-chandra`, `sci-astronomy/spice-kernels-clementine-v01`, `sci-astronomy/spice-kernels-contour`, `sci-astronomy/spice-kernels-dawn-2011-2015-set`, `sci-astronomy/spice-kernels-deepimpact-2005-2010-set`, `sci-astronomy/spice-kernels-ds1-v01`, `sci-astronomy/spice-kernels-europaclipper-2024-2030-set`, `sci-astronomy/spice-kernels-exomars2016-ops`, `sci-astronomy/spice-kernels-fido`, `sci-astronomy/spice-kernels-generic-extra`, `sci-astronomy/spice-kernels-giotto`, `sci-astronomy/spice-kernels-gll`, `sci-astronomy/spice-kernels-gns-2001-2004-set`, `sci-astronomy/spice-kernels-grail-v03`, `sci-astronomy/spice-kernels-hayabusa-v01`, `sci-astronomy/spice-kernels-helios`, `sci-astronomy/spice-kernels-hst`, `sci-astronomy/spice-kernels-insight-2018-2022-set`, `sci-astronomy/spice-kernels-iue`, `sci-astronomy/spice-kernels-juice-s011`, `sci-astronomy/spice-kernels-juno-2016-2024-set`, `sci-astronomy/spice-kernels-jwst`, `sci-astronomy/spice-kernels-ladee-v03`, `sci-astronomy/spice-kernels-lpm`, `sci-astronomy/spice-kernels-lro-2009-set`, `sci-astronomy/spice-kernels-lucy-2021-2025-set`, `sci-astronomy/spice-kernels-lunarorbiter`, `sci-astronomy/spice-kernels-m01-2001-2002-set`, `sci-astronomy/spice-kernels-m10`, `sci-astronomy/spice-kernels-m2`, `sci-astronomy/spice-kernels-m9`, `sci-astronomy/spice-kernels-mars2020-2020-2021-set`, `sci-astronomy/spice-kernels-maven-2013-2014-set`, `sci-astronomy/spice-kernels-mco`, `sci-astronomy/spice-kernels-mer-2003-2018-set`, `sci-astronomy/spice-kernels-messenger-2015-set`, `sci-astronomy/spice-kernels-mex`, `sci-astronomy/spice-kernels-mgn-1990-1994-set`, `sci-astronomy/spice-kernels-mgs-2006-v02`, `sci-astronomy/spice-kernels-mpl`, `sci-astronomy/spice-kernels-mro-2005-2006-set`, `sci-astronomy/spice-kernels-msl-2011-2012-set`, `sci-astronomy/spice-kernels-msr`, `sci-astronomy/spice-kernels-near-v01`, `sci-astronomy/spice-kernels-newhorizons-v11`, `sci-astronomy/spice-kernels-nozomi`, `sci-astronomy/spice-kernels-orx-2016-2023-set`, `sci-astronomy/spice-kernels-phobos88`, `sci-astronomy/spice-kernels-phoenix`, `sci-astronomy/spice-kernels-phsrm-2011-2012-set`, `sci-astronomy/spice-kernels-pioneer10`, `sci-astronomy/spice-kernels-pioneer11`, `sci-astronomy/spice-kernels-pioneer12`, `sci-astronomy/spice-kernels-pioneer6`, `sci-astronomy/spice-kernels-pioneer8`, `sci-astronomy/spice-kernels-planets-extra`, `sci-astronomy/spice-kernels-planets-long`, `sci-astronomy/spice-kernels-psyche-2023-2030-set`, `sci-astronomy/spice-kernels-rocky7`, `sci-astronomy/spice-kernels-rosetta`, `sci-astronomy/spice-kernels-satellites`, `sci-astronomy/spice-kernels-satellites-extra`, `sci-astronomy/spice-kernels-sdu-v03`, `sci-astronomy/spice-kernels-sirtf-2003-set`, `sci-astronomy/spice-kernels-smap-2015-set`, `sci-astronomy/spice-kernels-stereo`, `sci-astronomy/spice-kernels-tdrss`, `sci-astronomy/spice-kernels-themis-2007-2013-set`, `sci-astronomy/spice-kernels-tno`, `sci-astronomy/spice-kernels-ulysses`, `sci-astronomy/spice-kernels-vega`, `sci-astronomy/spice-kernels-vex-v01`, `sci-astronomy/spice-kernels-viking`, `sci-astronomy/spice-kernels-voyager`, `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-apollo` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-artemis` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-bepicolombo` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-cassini-2000-2017-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-chandra` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-clementine-v01` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-common` — 20261231 → consumed by: `sci-astronomy/spice-kernels-apollo`, `sci-astronomy/spice-kernels-artemis`, `sci-astronomy/spice-kernels-bepicolombo`, `sci-astronomy/spice-kernels-cassini-2000-2017-set`, `sci-astronomy/spice-kernels-chandra`, `sci-astronomy/spice-kernels-clementine-v01`, `sci-astronomy/spice-kernels-contour`, `sci-astronomy/spice-kernels-dawn-2011-2015-set`, `sci-astronomy/spice-kernels-deepimpact-2005-2010-set`, `sci-astronomy/spice-kernels-ds1-v01`, `sci-astronomy/spice-kernels-europaclipper-2024-2030-set`, `sci-astronomy/spice-kernels-exomars2016-ops`, `sci-astronomy/spice-kernels-fido`, `sci-astronomy/spice-kernels-generic-extra`, `sci-astronomy/spice-kernels-giotto`, `sci-astronomy/spice-kernels-gll`, `sci-astronomy/spice-kernels-gns-2001-2004-set`, `sci-astronomy/spice-kernels-grail-v03`, `sci-astronomy/spice-kernels-hayabusa-v01`, `sci-astronomy/spice-kernels-helios`, `sci-astronomy/spice-kernels-hst`, `sci-astronomy/spice-kernels-insight-2018-2022-set`, `sci-astronomy/spice-kernels-iue`, `sci-astronomy/spice-kernels-juice-s011`, `sci-astronomy/spice-kernels-juno-2016-2024-set`, `sci-astronomy/spice-kernels-jwst`, `sci-astronomy/spice-kernels-ladee-v03`, `sci-astronomy/spice-kernels-lpm`, `sci-astronomy/spice-kernels-lro-2009-set`, `sci-astronomy/spice-kernels-lucy-2021-2025-set`, `sci-astronomy/spice-kernels-lunarorbiter`, `sci-astronomy/spice-kernels-m01-2001-2002-set`, `sci-astronomy/spice-kernels-m10`, `sci-astronomy/spice-kernels-m2`, `sci-astronomy/spice-kernels-m9`, `sci-astronomy/spice-kernels-mars2020-2020-2021-set`, `sci-astronomy/spice-kernels-maven-2013-2014-set`, `sci-astronomy/spice-kernels-mco`, `sci-astronomy/spice-kernels-mer-2003-2018-set`, `sci-astronomy/spice-kernels-messenger-2015-set`, `sci-astronomy/spice-kernels-mex`, `sci-astronomy/spice-kernels-mgn-1990-1994-set`, `sci-astronomy/spice-kernels-mgs-2006-v02`, `sci-astronomy/spice-kernels-mpl`, `sci-astronomy/spice-kernels-mro-2005-2006-set`, `sci-astronomy/spice-kernels-msl-2011-2012-set`, `sci-astronomy/spice-kernels-msr`, `sci-astronomy/spice-kernels-near-v01`, `sci-astronomy/spice-kernels-newhorizons-v11`, `sci-astronomy/spice-kernels-nozomi`, `sci-astronomy/spice-kernels-orx-2016-2023-set`, `sci-astronomy/spice-kernels-phobos88`, `sci-astronomy/spice-kernels-phoenix`, `sci-astronomy/spice-kernels-phsrm-2011-2012-set`, `sci-astronomy/spice-kernels-pioneer10`, `sci-astronomy/spice-kernels-pioneer11`, `sci-astronomy/spice-kernels-pioneer12`, `sci-astronomy/spice-kernels-pioneer6`, `sci-astronomy/spice-kernels-pioneer8`, `sci-astronomy/spice-kernels-planets-extra`, `sci-astronomy/spice-kernels-planets-long`, `sci-astronomy/spice-kernels-psyche-2023-2030-set`, `sci-astronomy/spice-kernels-rocky7`, `sci-astronomy/spice-kernels-rosetta`, `sci-astronomy/spice-kernels-satellites`, `sci-astronomy/spice-kernels-satellites-extra`, `sci-astronomy/spice-kernels-sdu-v03`, `sci-astronomy/spice-kernels-sirtf-2003-set`, `sci-astronomy/spice-kernels-smap-2015-set`, `sci-astronomy/spice-kernels-stereo`, `sci-astronomy/spice-kernels-tdrss`, `sci-astronomy/spice-kernels-themis-2007-2013-set`, `sci-astronomy/spice-kernels-tno`, `sci-astronomy/spice-kernels-ulysses`, `sci-astronomy/spice-kernels-vega`, `sci-astronomy/spice-kernels-vex-v01`, `sci-astronomy/spice-kernels-viking`, `sci-astronomy/spice-kernels-voyager`
- `sci-astronomy/spice-kernels-contour` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-dawn-2011-2015-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-deepimpact-2005-2010-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-ds1-v01` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-europaclipper-2024-2030-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-exomars2016-ops` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-fido` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-generic-extra` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-giotto` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-gll` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-gns-2001-2004-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-grail-v03` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-hayabusa-v01` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-helios` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-hst` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-insight-2018-2022-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-iue` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-juice-s011` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-juno-2016-2024-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-jwst` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-ladee-v03` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-lpm` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-lro-2009-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-lucy-2021-2025-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-lunarorbiter` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-m01-2001-2002-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-m10` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-m2` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-m9` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-mars2020-2020-2021-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-maven-2013-2014-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-mco` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-mer-2003-2018-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-messenger-2015-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-mex` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-mgn-1990-1994-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-mgs-2006-v02` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-mpl` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-mro-2005-2006-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-msl-2011-2012-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-msr` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-near-v01` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-newhorizons-v11` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-nozomi` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-orx-2016-2023-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-phobos88` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-phoenix` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-phsrm-2011-2012-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-pioneer10` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-pioneer11` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-pioneer12` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-pioneer6` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-pioneer8` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-planets-extra` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-planets-long` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-psyche-2023-2030-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-rocky7` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-rosetta` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-satellites` — 20261211-r2 → consumed by: `games-simulation/gravbattle`, `sci-astronomy/spice-kernels-satellites-all`
- `sci-astronomy/spice-kernels-satellites-all` — 20261211 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-satellites-extra` — 20261211 → consumed by: `sci-astronomy/spice-kernels-satellites-all`
- `sci-astronomy/spice-kernels-sdu-v03` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-sirtf-2003-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-smap-2015-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-stereo` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-tdrss` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-themis-2007-2013-set` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-tno` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-ulysses` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-vega` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-vex-v01` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-viking` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-astronomy/spice-kernels-voyager` — 20261231 → consumed by: `sci-astronomy/spice-meta`
- `sci-geosciences/s2geography` — 0.4.0 → consumed by: `dev-python/spherely`
- `sci-libs/cspice` — 67_p20250927 → consumed by: `dev-python/spiceypy`, `sci-astronomy/spice-meta`
- `sci-ml/accelerate` — 1.16.0 → consumed by: `sci-ml/heretic-llm`, `sci-ml/peft`
- `sci-ml/bitsandbytes` — 0.50.2 → consumed by: `sci-ml/heretic-llm`, `sci-ml/peft`
- `sci-ml/comfy-angle` — 0.1.1 → consumed by: `media-gfx/comfyui`
- `sci-ml/datasets` — 5.1.0-r1 → consumed by: `dev-python/lm-eval`, `sci-ml/evaluate`, `sci-ml/heretic-llm`
- `sci-ml/evaluate` — 0.4.6-r1 → consumed by: `dev-python/lm-eval`, `sci-ml/accelerate`
- `sci-ml/huggingface_hub` — 1.33.0 → consumed by: `dev-python/lm-eval`, `dev-python/sam2`, `sci-ml/accelerate`, `sci-ml/datasets`, `sci-ml/evaluate`, `sci-ml/heretic-llm`, `sci-ml/kernels`, `sci-ml/ml-fastframes`, `sci-ml/peft`
- `sci-ml/kernels` — 0.19.1 → consumed by: `sci-ml/heretic-llm`
- `sci-ml/kornia` — 0.9.2 → consumed by: `media-gfx/comfyui`
- `sci-ml/kornia-rs` — 0.2.0 → consumed by: `sci-ml/kornia`
- `sci-ml/peft` — 0.22.0 → consumed by: `sci-ml/heretic-llm`
- `sci-ml/spandrel` — 0.4.2 → consumed by: `media-gfx/comfyui`
- `sci-ml/torchsde` — 0.2.6 → consumed by: `media-gfx/comfyui`
- `sys-libs/libsystemd` — 262.2 → consumed by: `app-misc/tmog-bin`

## Local dependency chains by master

Overlay-internal dependency trees rooted at each master. Only dependencies that exist inside this overlay are shown.

### `acct-user/calibre`

- `acct-group/calibre`

### `app-accessibility/whisper-cpp`

- `media-libs/vulkan-loader`

### `app-misc/OpenLinkHub`

- `acct-group/openlinkhub`
- `acct-user/openlinkhub`
  - `acct-group/openlinkhub`

### `app-misc/calibre-mcp`

- `dev-python/mcp`
  - `dev-python/mcp-types`

### `app-misc/crush-firejail`

- `app-misc/crush`

### `app-misc/tmog-bin`

- `sys-libs/libsystemd`

### `dev-python/cratermaker`

- `dev-python/craterstats`
  - `dev-python/astropy-healpix`
    - `dev-python/astropy`
      - `dev-python/astropy-iers-data`
      - `dev-python/extension-helpers`
      - `dev-python/pyerfa`
    - `dev-python/extension-helpers`
  - `dev-python/palettable`
  - `dev-python/spherely`
    - `sci-geosciences/s2geography`
- `dev-python/geopandas`
  - `dev-python/pyogrio`
- `dev-python/h5netcdf`
- `dev-python/pyvista`
  - `dev-python/pyvista-validation`
  - `dev-python/scooby`
- `dev-python/uxarray`
  - `dev-python/antimeridian`
  - `dev-python/geopandas`
    - `dev-python/pyogrio`
  - `dev-python/healpix`
  - `dev-python/spatialpandas`

### `dev-python/craterpy`

- `dev-python/antimeridian`
- `dev-python/geopandas`
  - `dev-python/pyogrio`
- `dev-python/planetarypy`
  - `dev-python/antimeridian`
  - `dev-python/astropy`
    - `dev-python/astropy-iers-data`
    - `dev-python/extension-helpers`
    - `dev-python/pyerfa`
  - `dev-python/pdr`
    - `dev-python/dustgoggles`
      - `dev-python/cytoolz`
    - `dev-python/rms-vax`
  - `dev-python/pvl`
  - `dev-python/rioxarray`
- `dev-python/rasterstats`
  - `dev-python/cligj`
  - `dev-python/pyogrio`

### `dev-python/fiona`

- `dev-python/cligj`

### `dev-python/ghidra-mcp-bridge`

- `dev-python/mcp`
  - `dev-python/mcp-types`

### `dev-python/ghidrecomp`

- `dev-python/pyghidra`
  - `dev-python/jpype`
  - `dev-util/ghidra`
    - `dev-java/flatlaf`
    - `dev-java/h2`
    - `dev-java/jython`
    - `dev-python/jpype`

### `dev-python/ghidriff`

- `dev-python/mdutils`
- `dev-python/pyghidra`
  - `dev-python/jpype`
  - `dev-util/ghidra`
    - `dev-java/flatlaf`
    - `dev-java/h2`
    - `dev-java/jython`
    - `dev-python/jpype`

### `dev-python/il2cpp-ghidrah`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-python/pacmap`

- `dev-python/annoy`

### `dev-python/sam2`

- `dev-python/antlr4-python3-runtime`
- `dev-python/hydra-core`
  - `dev-python/antlr4-python3-runtime`
  - `dev-python/omegaconf`
    - `dev-python/antlr4-python3-runtime`
- `dev-python/iopath`
- `sci-ml/huggingface_hub`

### `dev-python/ultralytics`

- `dev-python/ultralytics-thop`

### `dev-util/ghidra-emotionengine-reloaded`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-firejail`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-frida-hook-gen`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-gamecube-loader`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-golang-analyzer`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-lx-loader`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-mcp`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-nativeaot`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-retro-machines`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-superfx`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/ghidra-switch-loader`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/goose-firejail`

- `dev-util/goose`

### `dev-util/iaito`

- `dev-util/radare2`

### `dev-util/recoverjumptable`

- `dev-util/ghidra`
  - `dev-java/flatlaf`
  - `dev-java/h2`
  - `dev-java/jython`
  - `dev-python/jpype`

### `dev-util/relaunch64`

- `dev-java/appframework`
  - `dev-java/swing-worker`

### `games-action/vegastrike`

- `games-action/vegastrike-data-vsutcs`

### `games-emulation/retrodebugger`

- `net-libs/usockets`

### `games-fps/vkQuake`

- `media-libs/vulkan-loader`

### `games-simulation/gravbattle`

- `dev-libs/jolt`
- `dev-python/spiceypy`
  - `sci-libs/cspice`
- `media-libs/opencolorio`
  - `dev-libs/imath`
- `media-libs/vulkan-loader`
- `sci-astronomy/spice-kernels`
- `sci-astronomy/spice-kernels-satellites`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`

### `games-util/ProtonUp-Qt`

- `dev-python/inputs`
- `dev-python/steam`

### `media-gfx/blender`

- `dev-libs/imath`
- `media-gfx/openvdb`
  - `dev-libs/imath`
- `media-libs/draco`
- `media-libs/meshoptimizer`
- `media-libs/oidn`
- `media-libs/opencolorio`
  - `dev-libs/imath`
- `media-libs/vulkan-loader`

### `media-gfx/comfyui-firejail`

- `media-gfx/comfyui`
  - `dev-python/comfy-aimdo`
  - `dev-python/comfy-kitchen`
  - `dev-python/comfyui-embedded-docs`
  - `dev-python/comfyui-frontend-package`
  - `dev-python/einops`
  - `sci-ml/comfy-angle`
  - `sci-ml/kornia`
    - `sci-ml/kornia-rs`
  - `sci-ml/spandrel`
    - `dev-python/einops`
  - `sci-ml/torchsde`
    - `dev-python/trampoline`

### `media-gfx/mandel`

- `media-libs/vulkan-loader`

### `media-gfx/mandel-rs`

- `media-libs/vulkan-loader`

### `media-libs/vkdevicechooser`

- `media-libs/vulkan-loader`

### `media-video/djv`

- `media-libs/feather-tk`
  - `media-libs/lunasvg`
    - `media-libs/plutovg`
- `media-libs/tlrender`
  - `dev-cpp/subprocess-h`
  - `dev-libs/imath`
  - `media-libs/feather-tk`
    - `media-libs/lunasvg`
      - `media-libs/plutovg`
  - `media-libs/lunasvg`
    - `media-libs/plutovg`
  - `media-libs/opencolorio`
    - `dev-libs/imath`
  - `media-libs/opentimelineio`
    - `dev-libs/imath`
  - `media-libs/openusd`
    - `dev-libs/imath`
    - `media-gfx/openvdb`
      - `dev-libs/imath`
    - `media-libs/opencolorio`
      - `dev-libs/imath`

### `net-misc/searxng`

- `dev-python/curl-cffi`
  - `net-misc/curl-impersonate`
- `dev-python/flask-limiter`
  - `dev-python/limits`
- `dev-python/whitenoise`

### `net-wireless/raven-scope`

- `dev-python/wifi-densepose`

### `sci-astronomy/spice-meta`

- `dev-python/spiceypy`
  - `sci-libs/cspice`
- `sci-astronomy/spice-kernels`
- `sci-astronomy/spice-kernels-apollo`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-artemis`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-bepicolombo`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-cassini-2000-2017-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-chandra`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-clementine-v01`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-contour`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-dawn-2011-2015-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-deepimpact-2005-2010-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-ds1-v01`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-europaclipper-2024-2030-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-exomars2016-ops`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-fido`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-generic-extra`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-giotto`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-gll`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-gns-2001-2004-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-grail-v03`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-hayabusa-v01`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-helios`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-hst`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-insight-2018-2022-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-iue`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-juice-s011`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-juno-2016-2024-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-jwst`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-ladee-v03`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-lpm`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-lro-2009-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-lucy-2021-2025-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-lunarorbiter`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-m01-2001-2002-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-m10`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-m2`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-m9`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-mars2020-2020-2021-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-maven-2013-2014-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-mco`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-mer-2003-2018-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-messenger-2015-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-mex`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-mgn-1990-1994-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-mgs-2006-v02`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-mpl`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-mro-2005-2006-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-msl-2011-2012-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-msr`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-near-v01`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-newhorizons-v11`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-nozomi`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-orx-2016-2023-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-phobos88`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-phoenix`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-phsrm-2011-2012-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-pioneer10`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-pioneer11`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-pioneer12`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-pioneer6`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-pioneer8`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-planets-extra`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-planets-long`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-psyche-2023-2030-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-rocky7`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-rosetta`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-satellites-all`
  - `sci-astronomy/spice-kernels-satellites`
    - `sci-astronomy/spice-kernels`
    - `sci-astronomy/spice-kernels-common`
  - `sci-astronomy/spice-kernels-satellites-extra`
    - `sci-astronomy/spice-kernels`
    - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-sdu-v03`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-sirtf-2003-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-smap-2015-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-stereo`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-tdrss`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-themis-2007-2013-set`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-tno`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-ulysses`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-vega`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-vex-v01`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-viking`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-astronomy/spice-kernels-voyager`
  - `sci-astronomy/spice-kernels`
  - `sci-astronomy/spice-kernels-common`
- `sci-libs/cspice`

### `sci-ml/heretic-llm`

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
  - `dev-python/rouge-score`
    - `dev-python/nltk`
  - `dev-python/sacrebleu`
  - `dev-python/word2number`
  - `sci-ml/datasets`
    - `sci-ml/huggingface_hub`
  - `sci-ml/evaluate`
    - `sci-ml/datasets`
      - `sci-ml/huggingface_hub`
    - `sci-ml/huggingface_hub`
  - `sci-ml/huggingface_hub`
- `dev-python/optuna`
- `sci-ml/accelerate`
  - `sci-ml/evaluate`
    - `sci-ml/datasets`
      - `sci-ml/huggingface_hub`
    - `sci-ml/huggingface_hub`
  - `sci-ml/huggingface_hub`
- `sci-ml/bitsandbytes`
- `sci-ml/datasets`
  - `sci-ml/huggingface_hub`
- `sci-ml/huggingface_hub`
- `sci-ml/kernels`
  - `sci-ml/huggingface_hub`
- `sci-ml/peft`
  - `sci-ml/accelerate`
    - `sci-ml/evaluate`
      - `sci-ml/datasets`
        - `sci-ml/huggingface_hub`
      - `sci-ml/huggingface_hub`
    - `sci-ml/huggingface_hub`
  - `sci-ml/bitsandbytes`
  - `sci-ml/huggingface_hub`

### `sci-ml/ml-fastframes`

- `dev-python/einops`
- `sci-ml/huggingface_hub`

### `sys-process/gputaskman`

- `dev-python/nvidia-ml-py`

