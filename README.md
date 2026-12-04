# bakusaiga

A personal Gentoo overlay: bugfixes, newer versions of packages already in
::gentoo/::guru/::science, and ebuilds for software that is not packaged
elsewhere.
It is marked experimental and unofficial, its masters are `gentoo`, `guru` and
`science`, and it is being prepared for public use ahead of submitting selected
packages to GURU.

## Installation

```sh
eselect repository enable guru
eselect repository enable science
eselect repository add bakusaiga git https://github.com/gletonai/bakusaiga.git
emaint sync -r bakusaiga
```

`guru` and `science` are declared masters, so both must be enabled: Portage
will not load the overlay if a master is missing. `::science` is required for
`dev-python/openai-whisper` (`numba`).

The SSH URL (`ssh://git@github.com/gletonai/bakusaiga.git`) works the same way
in `repos.conf`. Packages are `~amd64`; accept keywords per package, or with
`*/*::bakusaiga` if you want the whole overlay.

Same-version copies of packages from ::gentoo, ::guru or ::science are
deliberate: they carry local fixes or newer dependency sets and are configured
to take precedence over the master repositories' copies.

## Layout

- `category/package/` — ebuilds, Manifests and per-package metadata
- `LICENSE` — GPL-2.0 text for the overlay itself
- `eclass/` — `gradle.eclass` (offline Maven artefacts for Ghidra) and
  `ghidra-extension.eclass`
- `licenses/` — licences that ::gentoo does not carry
- `metadata/md5-cache/` — committed, so pkgcheck and `emerge` see the same data
- `scripts/` — `gen-docs.py`, `check-manifests.py`, `gradle-deps.py`
- `CLAUDE.md`, `TASK.md` — the maintainer's agent-assisted workflow notes

## Policy

- Ebuilds follow Gentoo devmanual conventions; changes are made as valid ebuilds
  in one commit, never as knowingly broken intermediate states.
- Packages are vendored from other overlays where possible; hand-written ebuilds
  are used only when no other source exists.
- Patches live in `files/`; patched upstream trees are not committed. Existing
  patch files are rebased and reused rather than renamed per version.
- Live (`9999`) ebuilds are unkeyworded; accept them explicitly if wanted.
- Maturing packages are proposed to GURU on a case-by-case basis.
- No host-specific configuration, paths or credentials are committed.

## Checks

```sh
python3 scripts/check-manifests.py    # Manifests vs. the files in the tree
python3 scripts/gen-docs.py           # regenerate EBUILD_INVENTORY.md / EBUILD_HIERARCHY.md
pkgcheck scan -r bakusaiga            # full QA scan
```

## Accepted pkgcheck findings

These are known and intentional; everything else should be treated as a bug.

- `NonsolvableDepsInDev` / `NonsolvableDepsInStable` — profile-specific
  solvability on arm64, x32 and musl profiles. The overlay targets amd64, and
  some dependencies are not keyworded for those profiles.
- `PythonCompatUpdate` suggesting `python3_15` — `PYTHON_COMPAT` mirrors what
  each packaged upstream release declares; targets are added when upstream
  supports them, not in advance.
- `DeprecatedDep dev-python/httpx` — ::gentoo deprecates httpx in favour of
  httpx2, but `huggingface_hub-1.33.0` and `dev-python/mcp-1.30.0` are the
  httpx-generation releases and pin its API.
- `DeprecatedEclassVariable` `EGO_SUM` / `DeprecatedEclassFunction`
  `go-module_set_globals` in the Go packages (`app-misc/crush`,
  `app-misc/OpenLinkHub`) — the eclass has no replacement yet; migrating would
  need a hosted module tarball the overlay has nowhere to put.
- `MissingUseDepDefault` for `~dev-util/ghidra-12.2[bsim]` in
  `dev-util/ghidra-golang-analyzer` — ::guru also ships a `dev-util/ghidra-12.2`
  ebuild, with `IUSE="+python"` only, so the check sees a candidate without the
  `bsim` flag. The overlay's copy is the one that has it, and portage's USE
  filtering selects it.
- `MissingUseDepDefault` for `media-libs/vulkan-loader[headers]` in
  `media-libs/vkdevicechooser` — the `headers` flag exists only in this
  overlay's `-r1` copies of vulkan-loader, which install the loader-internal
  headers a Vulkan layer needs to build. pkgcheck also evaluates ::gentoo's
  unrevised copies of the same package, which lack the flag; version resolution
  picks the overlay's `-r1`.
- `RedundantVersion dev-python/mcp-1.30.0` — the check is keyword-only and does
  not consider reverse dependencies; `app-misc/calibre-full-mcp` and
  `dev-python/ghidra-mcp-bridge` require `<dev-python/mcp-2`, so both versions
  are needed.
- `EPYTestPluginsSuggestion` and `PotentialStable` — suggestions, not defects.

## Licence and attribution

The ebuilds are distributed under the GNU GPL v2, like ::gentoo. Ebuilds copied
from other overlays keep their original copyright headers (usually Gentoo
Authors); packaged software keeps its own licence, and `licenses/` supplies the
licences ::gentoo does not carry.

## Maintainer

Letonai Gáspár <gletonai@gmail.com> (@gletonai)
