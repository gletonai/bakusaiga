# bakusaiga Overlay — Complete Ebuild Inventory

**Generated:** 2027-01-02  
**Total ebuilds:** 291  
**Distinct packages:** 282  
**Categories:** 29  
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
| dev-java | 8 | Java libraries |
| dev-libs | 2 | Development libraries |
| dev-python | 82 | Python packages |
| dev-util | 25 | Development tools |
| dev-vcs | 3 | Version control |
| games-action | 6 | Action games |
| games-emulation | 3 | Emulator tools |
| games-fps | 2 | FPS games |
| games-simulation | 2 | Simulation games |
| games-util | 2 | Game utilities |
| media-gfx | 8 | Graphics tools |
| media-libs | 13 | Media/graphics libraries |
| media-video | 2 | Video tools |
| net-libs | 1 | Network libraries |
| net-misc | 3 | Network utilities |
| net-wireless | 3 | Wireless tools |
| sci-astronomy | 83 | Astronomy tools |
| sci-geosciences | 1 |  |
| sci-libs | 1 | Scientific libraries |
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
| whisper-cpp | 1.9.6 | `media-libs/vulkan-loader` |
| whisper-ggml-models | 20250319 | — |

### app-emulation (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| fs-uae | 3.2.35 | — |

### app-misc (7 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| OpenLinkHub | 0.9.6 | `acct-group/openlinkhub`, `acct-user/openlinkhub` |
| ani-cli | 5.2 | — |
| calibre-mcp | 0.2.0_p20261128, 9999 | `dev-python/mcp` |
| crush | 1.2.1 | — |
| crush-firejail | 1-r3 | `app-misc/crush` |
| tmog-bin | 1.1.1 | `sys-libs/libsystemd` |

### dev-cpp (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| subprocess-h | 0.0_p20261105 | — |

### dev-java (8 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| appframework | 1.0.3 | `dev-java/swing-worker` |
| flatlaf | 3.5.4, 3.8 | — |
| h2 | 2.2.220, 2.5.252 | — |
| jython | 2.7.4, 2.7.5 | — |
| swing-worker | 1.1 | — |

### dev-libs (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| imath | 3.2.3 | — |
| jolt | 5.7.0-r1 | — |

### dev-python (82 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| annoy | 1.17.3 | — |
| antimeridian | 0.5.0 | — |
| antlr4-python3-runtime | 4.9.3 | — |
| astropy | 8.0.3 | `dev-python/astropy-iers-data`, `dev-python/extension-helpers`, `dev-python/pyerfa` |
| astropy-healpix | 2.0.1 | `dev-python/astropy`, `dev-python/extension-helpers` |
| astropy-iers-data | 0.2026.12.28.0.32.20 | — |
| cligj | 0.7.2-r1 | — |
| comfy-aimdo | 0.6.2 | — |
| comfy-kitchen | 0.2.43 | — |
| comfyui-embedded-docs | 0.5.19 | — |
| comfyui-frontend-package | 1.61.13 | — |
| cratermaker | 2026.12.3_alpha0 | `dev-python/craterstats`, `dev-python/geopandas`, `dev-python/h5netcdf`, `dev-python/pyvista`, `dev-python/uxarray` |
| craterpy | 0.11.2 | `dev-python/antimeridian`, `dev-python/geopandas`, `dev-python/planetarypy`, `dev-python/rasterstats` |
| craterstats | 3.7.1 | `dev-python/astropy-healpix`, `dev-python/palettable`, `dev-python/spherely` |
| ctranslate2 | 4.9.2 | — |
| curl-cffi | 0.17.1 | `net-misc/curl-impersonate` |
| cytoolz | 1.2.0 | — |
| dataproperty | 1.1.1 | `dev-python/mbstrdecoder`, `dev-python/typepy` |
| dustgoggles | 0.7.6 | `dev-python/cytoolz` |
| einops | 0.8.2 | — |
| extension-helpers | 1.5.0 | — |
| fiona | 1.10.1-r1 | `dev-python/cligj` |
| flask-limiter | 4.1.1 | `dev-python/limits` |
| geom-median | 0.1.0 | — |
| geopandas | 1.1.4 | `dev-python/pyogrio` |
| ghidra-mcp-bridge | 7.1.0 | `dev-python/mcp` |
| ghidrecomp | 0.5.9 | `dev-python/pyghidra` |
| ghidriff | 1.1.0 | `dev-python/mdutils`, `dev-python/pyghidra` |
| h5netcdf | 1.9.0 | — |
| healpix | 2025.1 | — |
| hydra-core | 1.3.8 | `dev-python/antlr4-python3-runtime`, `dev-python/omegaconf` |
| il2cpp-ghidrah | 0.2.2 | `dev-util/ghidra` |
| impact-effect | 1.0.0 | — |
| inputs | 0.5 | — |
| iopath | 0.1.10 | — |
| jpype | 1.8.1 | — |
| limits | 5.8.0 | — |
| lm-eval | 0.4.13 | `dev-python/pytablewriter`, `dev-python/rouge-score`, `dev-python/sacrebleu`, `dev-python/word2number`, `sci-ml/datasets`, `sci-ml/evaluate`, `sci-ml/huggingface_hub` |
| mbstrdecoder | 1.1.5 | — |
| mcp | 1.30.0, 2.3.0 | `dev-python/mcp-types` |
| mcp-types | 2.3.0 | — |
| mdutils | 1.6.0, 1.8.1 | — |
| nltk | 3.10.4 | — |
| nvidia-ml-py | 13.620.70 | — |
| ollama | 0.6.5 | — |
| omegaconf | 2.3.1 | `dev-python/antlr4-python3-runtime` |
| openai-whisper | 20250625 | — |
| optuna | 5.1.0 | — |
| pacmap | 0.9.1 | `dev-python/annoy` |
| palettable | 3.3.3 | — |
| pdr | 1.4.4 | `dev-python/dustgoggles`, `dev-python/rms-vax` |
| planetarypy | 0.85.0 | `dev-python/antimeridian`, `dev-python/astropy`, `dev-python/pdr`, `dev-python/pvl`, `dev-python/rioxarray` |
| pvl | 1.3.2 | — |
| pyerfa | 2.0.1.5-r1 | — |
| pyghidra | 3.2.0 | `dev-python/jpype`, `dev-util/ghidra` |
| pyogrio | 0.13.0 | — |
| pytablewriter | 1.2.1 | `dev-python/dataproperty`, `dev-python/mbstrdecoder`, `dev-python/tabledata`, `dev-python/typepy` |
| pyvista | 0.49.3 | `dev-python/pyvista-validation`, `dev-python/scooby` |
| pyvista-validation | 0.2.2 | — |
| rasterstats | 0.23.0 | `dev-python/cligj`, `dev-python/pyogrio` |
| rioxarray | 0.25.3 | — |
| rms-vax | 1.1.0 | — |
| rouge-score | 0.1.2 | `dev-python/nltk` |
| sacrebleu | 2.6.0 | — |
| sam2 | 1.1.0 | `dev-python/antlr4-python3-runtime`, `dev-python/hydra-core`, `dev-python/iopath`, `sci-ml/huggingface_hub` |
| scooby | 0.12.1 | — |
| spatialpandas | 0.6.0 | — |
| spherely | 0.1.1 | `sci-geosciences/s2geography` |
| spiceypy | 8.4.0 | `sci-libs/cspice` |
| steam | 2.0.0-r1 | — |
| tabledata | 1.3.5 | `dev-python/dataproperty`, `dev-python/typepy` |
| torchcodec | 1.0.0 | — |
| trampoline | 0.1.2 | — |
| typepy | 2.0.0 | `dev-python/mbstrdecoder` |
| ultralytics | 8.4.233 | `dev-python/ultralytics-thop` |
| ultralytics-thop | 2.2.5 | — |
| uxarray | 2026.12.0 | `dev-python/antimeridian`, `dev-python/geopandas`, `dev-python/healpix`, `dev-python/spatialpandas` |
| whitenoise | 6.12.0 | — |
| wifi-densepose | 2.0.0 | — |
| word2number | 1.1 | — |

### dev-util (25 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| breakpad | 2026.07.24 | — |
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
| ghidra-retro-machines | 0_p20261211 | `dev-util/ghidra` |
| ghidra-superfx | 0.3.2 | `dev-util/ghidra` |
| ghidra-switch-loader | 1.6.1_p20260921 | `dev-util/ghidra` |
| goose | 1.63.0 | — |
| goose-firejail | 1-r2 | `dev-util/goose` |
| iaito | 6.2.6 | `dev-util/radare2` |
| kernelshark | 2.4.0-r1 | — |
| kickassembler | 5.25 | — |
| radare2 | 6.2.6 | — |
| recoverjumptable | 0_p20260716 | `dev-util/ghidra` |
| relaunch64 | 3.3.7 | `dev-java/appframework` |
| rz-ghidra | 0.9.0 | — |

### dev-vcs (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| git-filter-repo | 2.47.0-r1 | — |
| gitte | 0.11.1 | — |
| mercurial | 7.2.6 | — |

### games-action (6 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| diaspora | 1.1.4 | — |
| fotg | 2.0.4 | — |
| oolite | 1.92.1.0 | — |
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
| gravbattle | 0.1.0 | `dev-libs/jolt`, `dev-python/spiceypy`, `media-libs/opencolorio`, `media-libs/vulkan-loader`, `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-satellites` |
| pioneer | 20260907 | — |

### games-util (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| ProtonUp-Qt | 2.16.0 | `dev-python/inputs`, `dev-python/steam` |
| basis_universal | 3.0.0 | — |

### media-gfx (8 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| blender | 5.3.0 | `dev-libs/imath`, `media-gfx/openvdb`, `media-libs/draco`, `media-libs/meshoptimizer`, `media-libs/oidn`, `media-libs/opencolorio`, `media-libs/vulkan-loader` |
| comfyui | 0.48.2 | `dev-python/comfy-aimdo`, `dev-python/comfy-kitchen`, `dev-python/comfyui-embedded-docs`, `dev-python/comfyui-frontend-package`, `dev-python/einops`, `sci-ml/comfy-angle`, `sci-ml/kornia`, `sci-ml/spandrel`, `sci-ml/torchsde` |
| comfyui-firejail | 1 | `media-gfx/comfyui` |
| mandel | 1.3.2 | `media-libs/vulkan-loader` |
| mandel-rs | 0.1.2 | `media-libs/vulkan-loader` |
| openvdb | 14.0.0 | `dev-libs/imath` |
| rnote | 0.14.2 | — |
| weasis-bin | 4.8.1 | — |

### media-libs (13 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| draco | 1.5.9 | — |
| feather-tk | 0.21.0 | `media-libs/lunasvg` |
| lunasvg | 3.5.0 | `media-libs/plutovg` |
| meshoptimizer | 1.3 | — |
| oidn | 2.5.1 | — |
| opencolorio | 2.6.0 | `dev-libs/imath` |
| opentimelineio | 0.18.1-r1 | `dev-libs/imath` |
| openusd | 26.11.1 | `dev-libs/imath`, `media-gfx/openvdb`, `media-libs/opencolorio` |
| plutovg | 1.3.3 | — |
| tlrender | 0.29.0 | `dev-cpp/subprocess-h`, `dev-libs/imath`, `media-libs/feather-tk`, `media-libs/lunasvg`, `media-libs/opencolorio`, `media-libs/opentimelineio`, `media-libs/openusd` |
| vkdevicechooser | 1.0 | `media-libs/vulkan-loader` |
| vulkan-loader | 1.4.357.0-r1, 1.4.363.0-r1 | — |

### media-video (2 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| djv | 3.8.0 | `media-libs/feather-tk`, `media-libs/tlrender` |
| mp4analyser | 1.1 | — |

### net-libs (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| usockets | 0.8.8 | — |

### net-misc (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| curl-impersonate | 2.4.2 | — |
| searxng | 0_p20261211, 9999 | `dev-python/curl-cffi`, `dev-python/flask-limiter`, `dev-python/whitenoise` |

### net-wireless (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| hcxtools | 8.1.0 | — |
| raven-scope | 0.1.0_p20260618-r5, 9999 | `dev-python/wifi-densepose` |

### sci-astronomy (83 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| spice-kernels | 20261211 | — |
| spice-kernels-apollo | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-artemis | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-bepicolombo | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-cassini-2000-2017-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-chandra | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-clementine-v01 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-common | 20261231 | — |
| spice-kernels-contour | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-dawn-2011-2015-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-deepimpact-2005-2010-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-ds1-v01 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-europaclipper-2024-2030-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-exomars2016-ops | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-fido | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-generic-extra | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-giotto | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-gll | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-gns-2001-2004-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-grail-v03 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-hayabusa-v01 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-helios | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-hst | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-insight-2018-2022-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-iue | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-juice-s011 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-juno-2016-2024-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-jwst | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-ladee-v03 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-lpm | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-lro-2009-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-lucy-2021-2025-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-lunarorbiter | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-m01-2001-2002-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-m10 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-m2 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-m9 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-mars2020-2020-2021-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-maven-2013-2014-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-mco | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-mer-2003-2018-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-messenger-2015-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-mex | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-mgn-1990-1994-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-mgs-2006-v02 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-mpl | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-mro-2005-2006-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-msl-2011-2012-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-msr | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-near-v01 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-newhorizons-v11 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-nozomi | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-orx-2016-2023-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-phobos88 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-phoenix | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-phsrm-2011-2012-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-pioneer10 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-pioneer11 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-pioneer12 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-pioneer6 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-pioneer8 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-planets-extra | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-planets-long | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-psyche-2023-2030-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-rocky7 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-rosetta | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-satellites | 20261211-r2 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-satellites-all | 20261211 | `sci-astronomy/spice-kernels-satellites`, `sci-astronomy/spice-kernels-satellites-extra` |
| spice-kernels-satellites-extra | 20261211 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-sdu-v03 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-sirtf-2003-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-smap-2015-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-stereo | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-tdrss | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-themis-2007-2013-set | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-tno | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-ulysses | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-vega | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-vex-v01 | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-viking | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-kernels-voyager | 20261231 | `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-common` |
| spice-meta | 1 | `dev-python/spiceypy`, `sci-astronomy/spice-kernels`, `sci-astronomy/spice-kernels-apollo`, `sci-astronomy/spice-kernels-artemis`, `sci-astronomy/spice-kernels-bepicolombo`, `sci-astronomy/spice-kernels-cassini-2000-2017-set`, `sci-astronomy/spice-kernels-chandra`, `sci-astronomy/spice-kernels-clementine-v01`, `sci-astronomy/spice-kernels-contour`, `sci-astronomy/spice-kernels-dawn-2011-2015-set`, `sci-astronomy/spice-kernels-deepimpact-2005-2010-set`, `sci-astronomy/spice-kernels-ds1-v01`, `sci-astronomy/spice-kernels-europaclipper-2024-2030-set`, `sci-astronomy/spice-kernels-exomars2016-ops`, `sci-astronomy/spice-kernels-fido`, `sci-astronomy/spice-kernels-generic-extra`, `sci-astronomy/spice-kernels-giotto`, `sci-astronomy/spice-kernels-gll`, `sci-astronomy/spice-kernels-gns-2001-2004-set`, `sci-astronomy/spice-kernels-grail-v03`, `sci-astronomy/spice-kernels-hayabusa-v01`, `sci-astronomy/spice-kernels-helios`, `sci-astronomy/spice-kernels-hst`, `sci-astronomy/spice-kernels-insight-2018-2022-set`, `sci-astronomy/spice-kernels-iue`, `sci-astronomy/spice-kernels-juice-s011`, `sci-astronomy/spice-kernels-juno-2016-2024-set`, `sci-astronomy/spice-kernels-jwst`, `sci-astronomy/spice-kernels-ladee-v03`, `sci-astronomy/spice-kernels-lpm`, `sci-astronomy/spice-kernels-lro-2009-set`, `sci-astronomy/spice-kernels-lucy-2021-2025-set`, `sci-astronomy/spice-kernels-lunarorbiter`, `sci-astronomy/spice-kernels-m01-2001-2002-set`, `sci-astronomy/spice-kernels-m10`, `sci-astronomy/spice-kernels-m2`, `sci-astronomy/spice-kernels-m9`, `sci-astronomy/spice-kernels-mars2020-2020-2021-set`, `sci-astronomy/spice-kernels-maven-2013-2014-set`, `sci-astronomy/spice-kernels-mco`, `sci-astronomy/spice-kernels-mer-2003-2018-set`, `sci-astronomy/spice-kernels-messenger-2015-set`, `sci-astronomy/spice-kernels-mex`, `sci-astronomy/spice-kernels-mgn-1990-1994-set`, `sci-astronomy/spice-kernels-mgs-2006-v02`, `sci-astronomy/spice-kernels-mpl`, `sci-astronomy/spice-kernels-mro-2005-2006-set`, `sci-astronomy/spice-kernels-msl-2011-2012-set`, `sci-astronomy/spice-kernels-msr`, `sci-astronomy/spice-kernels-near-v01`, `sci-astronomy/spice-kernels-newhorizons-v11`, `sci-astronomy/spice-kernels-nozomi`, `sci-astronomy/spice-kernels-orx-2016-2023-set`, `sci-astronomy/spice-kernels-phobos88`, `sci-astronomy/spice-kernels-phoenix`, `sci-astronomy/spice-kernels-phsrm-2011-2012-set`, `sci-astronomy/spice-kernels-pioneer10`, `sci-astronomy/spice-kernels-pioneer11`, `sci-astronomy/spice-kernels-pioneer12`, `sci-astronomy/spice-kernels-pioneer6`, `sci-astronomy/spice-kernels-pioneer8`, `sci-astronomy/spice-kernels-planets-extra`, `sci-astronomy/spice-kernels-planets-long`, `sci-astronomy/spice-kernels-psyche-2023-2030-set`, `sci-astronomy/spice-kernels-rocky7`, `sci-astronomy/spice-kernels-rosetta`, `sci-astronomy/spice-kernels-satellites-all`, `sci-astronomy/spice-kernels-sdu-v03`, `sci-astronomy/spice-kernels-sirtf-2003-set`, `sci-astronomy/spice-kernels-smap-2015-set`, `sci-astronomy/spice-kernels-stereo`, `sci-astronomy/spice-kernels-tdrss`, `sci-astronomy/spice-kernels-themis-2007-2013-set`, `sci-astronomy/spice-kernels-tno`, `sci-astronomy/spice-kernels-ulysses`, `sci-astronomy/spice-kernels-vega`, `sci-astronomy/spice-kernels-vex-v01`, `sci-astronomy/spice-kernels-viking`, `sci-astronomy/spice-kernels-voyager`, `sci-libs/cspice` |
| swarp | 2.41.5 | — |

### sci-geosciences (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| s2geography | 0.4.0 | — |

### sci-libs (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| cspice | 67_p20250927 | — |

### sci-ml (20 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| accelerate | 1.16.0 | `sci-ml/evaluate`, `sci-ml/huggingface_hub` |
| bitsandbytes | 0.50.2 | — |
| comfy-angle | 0.1.1 | — |
| datasets | 5.1.0-r1 | `sci-ml/huggingface_hub` |
| evaluate | 0.4.6-r1 | `sci-ml/datasets`, `sci-ml/huggingface_hub` |
| heretic-llm | 2.1.0 | `dev-python/lm-eval`, `dev-python/optuna`, `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/datasets`, `sci-ml/huggingface_hub`, `sci-ml/kernels`, `sci-ml/peft` |
| hf-transfer | 0.1.9 | — |
| huggingface_hub | 1.33.0 | — |
| kernels | 0.19.1 | `sci-ml/huggingface_hub` |
| kornia | 0.9.2 | `sci-ml/kornia-rs` |
| kornia-rs | 0.2.0 | — |
| llama-cpp-scripts | 1.1.1 | — |
| ml-fastframes | 20261118-r1 | `dev-python/einops`, `sci-ml/huggingface_hub` |
| netron | 9.3.9 | — |
| ollama | 0.40.25 | — |
| onnxruntime | 1.32.0 | — |
| peft | 0.22.0 | `sci-ml/accelerate`, `sci-ml/bitsandbytes`, `sci-ml/huggingface_hub` |
| spandrel | 0.4.2 | `dev-python/einops` |
| strata | 0.2.29 | — |
| torchsde | 0.2.6 | `dev-python/trampoline` |

### sys-libs (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| libsystemd | 262.2 | — |

### sys-process (1 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| gputaskman | 0.6.0 | `dev-python/nvidia-ml-py` |

### www-client (3 ebuilds)

| Package | Version | Internal overlay dependencies |
|---------|---------|-------------------------------|
| chromium-firejail | 2 | — |
| firefox-firejail | 2 | — |
| helium | 0.23.1 | — |

---

## Summary Statistics

- **Total ebuilds**: 291
- **Distinct packages**: 282
- **Categories**: 29
- **Largest category**: sci-astronomy (83 ebuilds, 29%)
- **Masters**: 91; **internal dependencies**: 191
- **Most-depended-on packages**:
  - `sci-astronomy/spice-kernels` — 80 consumer(s)
  - `sci-astronomy/spice-kernels-common` — 78 consumer(s)
  - `dev-util/ghidra` — 14 consumer(s)
  - `sci-ml/huggingface_hub` — 9 consumer(s)
  - `media-libs/vulkan-loader` — 7 consumer(s)
  - `dev-libs/imath` — 6 consumer(s)
  - `media-libs/opencolorio` — 4 consumer(s)
  - `dev-python/antimeridian` — 3 consumer(s)

---

## Repository Metadata

- **Maintainer**: Letonai Gáspár <gletonai@gmail.com>
- **Host**: GitHub (`ssh://git@github.com/gletonai/bakusaiga.git`)
- **Masters**: gentoo guru
- **Priority**: 50
- **Quality**: experimental
- **Status**: unofficial

---

*Generated from `metadata/md5-cache` on 2027-01-02; 291 ebuilds, 282 packages.*
