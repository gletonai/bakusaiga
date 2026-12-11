# bakusaiga — Personal Gentoo Overlay

## Identity
- **Repo name:** bakusaiga
- **Host:** GitHub (`https://github.com/gletonai/bakusaiga.git`)
- **Masters:** gentoo guru science
- **Priority:** 50, quality: experimental, status: unofficial

## Maintainer
- **Name:** Letonai Gáspár
- **Email:** gletonai@gmail.com

## Policy
- All ebuilds must be valid and follow Gentoo devmanual conventions
- Ebuilds that mature to sufficient quality should be submitted to the **GURU overlay** for broader Gentoo community use
- Decision to publish to GURU is per-ebuild and case-by-case
- Use `gpo.zugaina.org` to check if an ebuild already exists in any overlay before writing a new one

## Agent runtime instructions
For coding-agent workflows, cost controls, and day-to-day overlay conventions, see `TASK.md` in this directory. This file (`CLAUDE.md`) is the project identity and policy source; `TASK.md` is the operational manual for agents such as Kimi K2.7-code.

## Workspace notes (moved from Projects/AGENTS.md)

```sh
cd bakusaiga
python3 scripts/check-manifests.py      # verify EBUILD/MISC/AUX hashes and coverage
python3 scripts/gen-docs.py             # regenerate EBUILD_INVENTORY.md / EBUILD_HIERARCHY.md
ebuild <cat>/<pkg>/<pkg>-<ver>.ebuild manifest   # maintainer host only
repoman full | pkgcheck scan                     # maintainer host only
```

Critical sandbox limitation, documented in `TASK.md` section 3.6: in the usual
agent sandbox `emerge`, `ebuild`, `pkgdev`, `repoman`, `pkgcheck`, and `sudo`
are unavailable. Do not burn time invoking them. Instead:

- Regenerate a Manifest by hand with a direct interpreter. The expected format
  is size, `BLAKE2B`, and `SHA512`, all hex digests of the ebuild bytes. The
  exact snippet is in `TASK.md` section 3.6.
- `scripts/check-manifests.py` can still validate the repository without
  portage.
- Surface the need for the maintainer to run `emerge` / `pkgcheck` / `repoman`
  in the hand-off.

Other hard rules from `TASK.md`:

- Default `EAPI=8`, Gentoo copyright header, `KEYWORDS="~amd64"` only where
  appropriate; live ebuilds keep empty `KEYWORDS`.
- Check `gpo.zugaina.org` before writing a new ebuild.
- Reuse existing patch files by reference; never copy or rename them on a bump.
- No `Co-Authored-By:` trailers in commits. Umask `0022`.
- `metadata/layout.conf` sets `masters = gentoo guru`, `sign-manifests = false`,
  `cache-formats = md5-dict`; `scripts/gen-docs.py` reads `metadata/md5-cache`,
  so regenerate cache/docs together.

Recent overlay packages that track workspace projects (keep versions aligned
with the upstream source):

- `dev-libs/jolt` `5.7.0` (default `+double-precision`)
- `games-simulation/gravbattle` `0.1.0` — dependency meta package only
- `media-gfx/mandel` `1.3.1`, `media-gfx/mandel-rs` `0.1.1`
- `app-misc/calibre-mcp`, plus `acct-user/calibre` used by Calibre's service
