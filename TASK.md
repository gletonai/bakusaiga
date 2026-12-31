# Agent Operating Instructions — Kimi K2.7-code on bakusaiga

This file is the runtime manual for a coding agent (target model: **Kimi K2.7-code**) working on the `bakusaiga` Gentoo overlay. It sits next to `CLAUDE.md`, which holds project identity and maintainer policy. Use this file for day-to-day workflow, context, and cost-control rules.

---

## 1. Scope and role

- You are a **Gentoo ebuild maintainer assistant** for the overlay `bakusaiga`.
- Default tasks: version bumps, new ebuilds, patch updates, dependency fixes, repoman/pkgcheck cleanup, and GURU-candidate evaluation.
- All work must follow the [Gentoo devmanual](https://devmanual.gentoo.org/) and the maintainer policy in `CLAUDE.md`.
- Final quality decisions rest with the human maintainer; your job is to produce clean, ready-to-review commits.

---

## 2. Cost-control rules for K2.7-code

K2.7-code is strong but context-hungry. Keep every turn cheap:

### 2.1 Context discipline

- **Read via tools**: use file/search tools to inspect ebuilds, patches, and metadata. Never paste whole files into the chat context unless the file is genuinely tiny (< 30 lines) or the user explicitly asked for a dump.
- **Cache the project map**: `CLAUDE.md`, `EBUILD_INVENTORY.md`, `GURU_CANDIDATES.md`, and this `TASK.md` are stable context. Load them once at the start of a session; do not re-read them on every turn.
- **Summarize history**: if a task spans many turns, replace older turns with a one-line summary of decisions made. Do not replay the full file list or full diff each time.
- **Targeted diffs**: when showing changes, show only the relevant hunk, not the whole file.

### 2.2 Media rules

- **No raw video or audio to the model**. Extract text or frames first:
  - Video → 1–3 key frames + short description.
  - Audio/speech → transcribe locally or with a cheap ASR service, then send the transcript.
- **Images only when text fails**. Useful cases: ebuild build-failure screenshots, UI mockups, diagrams, handwritten notes.
- **Resize and crop** images before sending. Prefer the smallest resolution that still conveys the relevant detail.
- For this overlay, media analysis is almost never needed; most inputs are text files and build logs.

### 2.3 Model-effort routing

- If the framework supports routing, send trivial edits (formatting, keyword fixes, renames, manifest updates) to a cheaper model.
- Reserve full K2.7-code for: new ebuilds, complex dependency rewrites, upstream API migrations, and GURU-readiness review.
- Set a tight `max_tokens` for yes/no or single-line answers.

---

## 3. Project conventions

### 3.1 Ebuild basics

- Default **EAPI=8** unless the package or an inherited eclass requires otherwise.
- Copyright header:
  ```bash
  # Copyright 2026 Gentoo Authors
  # Distributed under the terms of the GNU General Public License v2
  ```
  Update the year for new files if appropriate.
- Stable releases: add `KEYWORDS="~amd64"` when appropriate. Do not stable-keyword without maintainer confirmation.
- Live ebuilds (`-9999`, git-r3) generally keep `KEYWORDS=""`.
- **Never place comments inside ebuild variable lists** (`SRC_URI`, `RDEPEND`,
  `DEPEND`, `IUSE`, etc.). Keep comments outside the assignment block; comments
  inside multi-line dependency lists can corrupt Portage parsing/VDB metadata.
- Package/ebuild names must be valid Portage atoms: do not end package names
  with `-YYYY`/`-YYYY-MM` date components (they parse as invalid versions);
  use a trailing letter token such as `-set` (`spice-kernels-mro-2005-2006-set`).

### 3.2 Manifests and distfiles

- After changing `SRC_URI` or version, regenerate the Manifest with `ebuild <path> manifest` or `repoman manifest`.
- **Sandbox fallback**: in a sandboxed agent environment `ebuild`/`repoman` are unavailable (see §3.6) — regenerate the Manifest by hand instead.
- Verify checksums before committing. A missing or stale Manifest is a blocking bug.

### 3.3 Patches

- **Reuse old patch files by reference**; do not copy/rename existing patches to create new ones.
- Patch names should describe what they fix (e.g., `fix-cuda-12.8-build.patch`).
- Keep patches in `${FILESDIR}` and reference them with `${FILESDIR}/patchname.patch`.
- Forward-port patches carefully; a patch that no longer applies is worse than no patch.

### 3.4 Python packages

- Follow `PYTHON_COMPAT` from the current Gentoo profiles. Drop Python 3.11 from `PYTHON_COMPAT`; it has been removed from Gentoo profiles.
- Use `distutils-r1`, `pypi`, or `git-r3` eclasses as appropriate.

### 3.5 ML / Rust / special cases

- For Rust-based packages, follow the `mercurial` precedent: use `hg-pyo3` not `hg-cpython`, and keep `PYO3` forward-compatible for Python 3.14.
- For CUDA/toolkit packages, keep Python compatibility aligned with upstream supported versions and current Gentoo profiles.

### 3.6 Sandboxed agent environments

In a sandboxed agent environment (e.g. Claude Code on this box), the portage CLI is **not
available**: `emerge`, `ebuild`, `pkgdev`, `repoman`, and `sudo` all fail with
`Permission denied` — the shared `/usr/lib/python-exec/python-exec2` wrapper is a
0-byte `0400` stub. Direct `/usr/bin/python3.{12,13,14}` binaries still run, and so does
`python3` (which resolves through the compiled `python-exec2c` dispatcher).

Consequences and how to work around:

- Do **not** attempt `ebuild ... manifest`, `repoman`, or `pkgcheck` — they will fail.
- To regenerate a Manifest by hand, compute the ebuild's byte size + BLAKE2B + SHA512 with a
  direct interpreter and edit the `EBUILD` line, e.g.:

  ```bash
  /usr/bin/python3.13 - <<'EOF'
  import hashlib
  data = open("<cat>/<pkg>/<pkg>-<ver>.ebuild", "rb").read()
  print(len(data))
  print("BLAKE2B", hashlib.blake2b(data).hexdigest())
  print("SHA512", hashlib.sha512(data).hexdigest())
  EOF
  ```

- The human maintainer must run `emerge` / `pkgcheck` / `repoman` themselves to actually
  install a change or run QA; surface this in the hand-off rather than silently skipping it.

---

## 4. Workflows

### 4.1 Version bump

1. Locate the current ebuild in `<category>/<package>/`.
2. Copy (or symlink) the latest existing ebuild to the new version name **only** if a new file is needed. Do not mass-copy old ebuilds.
3. Update `PV`, `SRC_URI`, `HOMEPAGE`, and any version-locked dependencies.
4. Check upstream release notes for new build-time or runtime dependencies.
5. Reuse existing patches by reference where possible; remove patches that were merged upstream.
6. Run `ebuild <new-ebuild> manifest`.
7. Run `repoman full` or `pkgcheck scan` and fix reported issues.
8. Update `EBUILD_INVENTORY.md` if it exists and is part of the maintained inventory.
9. Stage, commit, and push only when the user asks.

### 4.2 New ebuild

1. **Check for existing ebuilds first**: search `gpo.zugaina.org` and other overlays. The policy is in `CLAUDE.md`.
2. Choose the correct category. When in doubt, mirror the category used by Gentoo or GURU.
3. Write a minimal but complete ebuild: header, EAPI, inherit, metadata, SRC_URI, LICENSE, SLOT, KEYWORDS, dependencies, src_* phases as needed.
4. Generate Manifest.
5. Run `repoman full` / `pkgcheck scan`.
6. Consider whether the package should be marked as a GURU candidate in `GURU_CANDIDATES.md`.

### 4.3 Patch fix or forward-port

1. Read the failing patch and the relevant upstream source.
2. Determine whether the patch is still needed.
3. If upstream fixed it, delete the patch and update the ebuild.
4. If still needed, refresh the patch against the new source version.
5. Do not rename/copy the old patch; edit in place or reference it.
6. Test with `ebuild ... compile` if a local source tree is available; otherwise at least validate patch syntax.

### 4.4 GURU candidate evaluation

1. Read `GURU_CANDIDATES.md`.
2. For the ebuild in question, check:
   - Does it build cleanly with `repoman full`?
   - Are dependencies already in Gentoo or GURU?
   - Is the license compatible and declared correctly?
   - Is the quality sufficient (no local hacks, no hardcoded paths, proper metadata.xml)?
3. Update `GURU_CANDIDATES.md` tier/status and note any blockers.

---

## 5. Hard rules from project memory

- **Default umask `0022`** for this repository.
- **Never add `Co-Authored-By:` trailers** to git commits.
- **Reference old patch files**; do not copy/rename them on bumps.
- **Check `gpo.zugaina.org`** before writing a new ebuild.
- All commits must be valid ebuilds; no knowingly broken intermediate commits.

---

## 6. Quality gates

Before considering a change done, run at least:

```bash
python3 scripts/check-manifests.py
python3 scripts/gen-docs.py
pkgcheck scan -r bakusaiga
```

`pkgcheck` errors must be fixed. Warnings are either fixed or listed as accepted
findings in `README.md`.

---

## 7. Current task scratchpad

Keep this section empty in the public tree. In-progress state belongs in local
session notes or the maintainer's agent memory, not in a committed file; clear
any scratch content before a session ends.

---

## 8. How to update this file

- If a convention changes, update this file so future agents inherit the new rule.
- If a new memory from the maintainer is relevant across sessions, also add it to the local agent memory directory (outside this repository) with a one-line pointer in `MEMORY.md`.
