#!/usr/bin/env python3
# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
"""Regenerate EBUILD_INVENTORY.md and EBUILD_HIERARCHY.md for this overlay.

Usage: gen-docs.py [REPO]

Reads metadata/md5-cache rather than the ebuilds themselves: the cache holds
the expanded dependency strings, so USE conditionals are already resolved and
every atom is fully versioned.  A package counts as an internal dependency if
another package in this overlay names it in DEPEND, RDEPEND, BDEPEND or
IDEPEND; a master is a package nothing else depends on.

Run it from anywhere after a cache rebuild (see the hand-regeneration notes
in the project memory); REPO defaults to the parent of this script's
directory.
"""

import argparse
import glob
import os
import re
import sys
from datetime import date
from functools import cmp_to_key
from pathlib import Path

from portage.dep import Atom
from portage.versions import vercmp

DESCRIPTIONS = {
    'acct-group': 'System group definitions',
    'acct-user': 'System user definitions',
    'app-accessibility': 'Accessibility tools',
    'app-emulation': 'Emulators',
    'app-misc': 'Miscellaneous applications',
    'dev-cpp': 'C++ libraries',
    'dev-embedded': 'Embedded development',
    'dev-java': 'Java libraries',
    'dev-libs': 'Development libraries',
    'dev-python': 'Python packages',
    'dev-util': 'Development tools',
    'dev-vcs': 'Version control',
    'games-action': 'Action games',
    'games-emulation': 'Emulator tools',
    'games-fps': 'FPS games',
    'games-simulation': 'Simulation games',
    'games-util': 'Game utilities',
    'media-gfx': 'Graphics tools',
    'media-libs': 'Media/graphics libraries',
    'media-video': 'Video tools',
    'net-libs': 'Network libraries',
    'net-misc': 'Network utilities',
    'net-wireless': 'Wireless tools',
    'sci-astronomy': 'Astronomy tools',
    'sci-libs': 'Scientific libraries',
    'sci-ml': 'ML/AI stack',
    'sys-libs': 'System libraries',
    'sys-process': 'Process utilities',
    'www-client': 'Web browser Firejail profiles',
}

DEPKEYS = ('DEPEND', 'RDEPEND', 'BDEPEND', 'IDEPEND')


def load(repo):
    """Return {cat/pn: {cat, pn, vers, desc, deps, ext}} from the cache."""
    pkgs = {}
    for cache in sorted(glob.glob(f'{repo}/metadata/md5-cache/*/*')):
        cat, name = cache.split('/')[-2:]
        ebuilds = glob.glob(f'{repo}/{cat}/*/{name}.ebuild')
        if len(ebuilds) != 1:
            print(f'skipping {cat}/{name}: {len(ebuilds)} ebuilds', file=sys.stderr)
            continue
        kv = {}
        for line in Path(cache).read_text().splitlines():
            if '=' in line:
                key, val = line.split('=', 1)
                kv[key] = val
        pn = os.path.basename(os.path.dirname(ebuilds[0]))
        atom = f'{cat}/{pn}'
        pkg = pkgs.setdefault(atom, {
            'cat': cat, 'pn': pn, 'vers': [],
            'desc': kv.get('DESCRIPTION', ''), 'deps': set(), 'ext': set(),
        })
        pkg['vers'].append(name[len(pn) + 1:])
        for key in DEPKEYS:
            for tok in kv.get(key, '').split():
                tok = tok.strip('()').lstrip('!')
                if not tok or tok in ('||', '^^'):
                    continue
                try:
                    cp = Atom(tok).cp
                except Exception:
                    continue
                if cp:
                    pkg['ext'].add(cp)

    atoms = set(pkgs)
    for atom, pkg in pkgs.items():
        pkg['deps'] = {d for d in pkg['ext'] if d in atoms and d != atom}
        pkg['ext'] = {d for d in pkg['ext']
                      if d not in atoms and not d.startswith('virtual/')}
        pkg['vers'].sort(key=cmp_to_key(vercmp))
    consumers = {a: set() for a in atoms}
    for atom, pkg in pkgs.items():
        for dep in pkg['deps']:
            consumers[dep].add(atom)
    return pkgs, consumers


def write_inventory(repo, pkgs, consumers, today):
    total = sum(len(p['vers']) for p in pkgs.values())
    cats = sorted({p['cat'] for p in pkgs.values()})
    biggest = max(cats, key=lambda c: sum(len(p['vers']) for p in pkgs.values()
                                          if p['cat'] == c))
    biggest_n = sum(len(p['vers']) for p in pkgs.values() if p['cat'] == biggest)
    masters = [a for a in pkgs if not consumers[a]]
    deps = [a for a in pkgs if consumers[a]]
    hubs = sorted(consumers.items(), key=lambda kv: (-len(kv[1]), kv[0]))[:8]

    out = [
        '# bakusaiga Overlay — Complete Ebuild Inventory',
        '',
        f'**Generated:** {today}  ',
        f'**Total ebuilds:** {total}  ',
        f'**Distinct packages:** {len(pkgs)}  ',
        f'**Categories:** {len(cats)}  ',
        '**Repository:** `ssh://git@github.com/gletonai/bakusaiga.git`  ',
        '**Masters:** gentoo guru (priority 50, quality: experimental, '
        'status: unofficial)',
        '',
        '---',
        '',
        '## Categories & Package Counts',
        '',
        '| Category | Ebuilds | Description |',
        '|----------|---------|-------------|',
    ]
    for cat in cats:
        n = sum(len(p['vers']) for p in pkgs.values() if p['cat'] == cat)
        out.append(f'| {cat} | {n} | {DESCRIPTIONS.get(cat, "")} |')
    out += ['', '---', '', '## Detailed Package List by Category', '']
    for cat in cats:
        items = [p for _, p in sorted(pkgs.items()) if p['cat'] == cat]
        out.append(f'### {cat} ({sum(len(p["vers"]) for p in items)} ebuilds)')
        out += ['',
                '| Package | Version | Internal overlay dependencies |',
                '|---------|---------|-------------------------------|']
        for pkg in items:
            internal = ', '.join(f'`{d}`' for d in sorted(pkg['deps'])) or '—'
            out.append(f'| {pkg["pn"]} | {", ".join(pkg["vers"])} | {internal} |')
        out.append('')
    out += [
        '---',
        '',
        '## Summary Statistics',
        '',
        f'- **Total ebuilds**: {total}',
        f'- **Distinct packages**: {len(pkgs)}',
        f'- **Categories**: {len(cats)}',
        f'- **Largest category**: {biggest} ({biggest_n} ebuilds, '
        f'{round(100 * biggest_n / total)}%)',
        f'- **Masters**: {len(masters)}; **internal dependencies**: {len(deps)}',
        '- **Most-depended-on packages**:',
    ]
    for atom, cs in hubs:
        if cs:
            out.append(f'  - `{atom}` — {len(cs)} consumer(s)')
    out += [
        '',
        '---',
        '',
        '## Repository Metadata',
        '',
        '- **Maintainer**: Letonai Gáspár <gletonai@gmail.com>',
        '- **Host**: GitHub (`ssh://git@github.com/gletonai/bakusaiga.git`)',
        '- **Masters**: gentoo guru',
        '- **Priority**: 50',
        '- **Quality**: experimental',
        '- **Status**: unofficial',
        '',
        '---',
        '',
        f'*Generated from `metadata/md5-cache` on {today}; '
        f'{total} ebuilds, {len(pkgs)} packages.*',
    ]
    Path(repo, 'EBUILD_INVENTORY.md').write_text('\n'.join(out) + '\n')


def write_hierarchy(repo, pkgs, consumers, today):
    masters = sorted(a for a in pkgs if not consumers[a])
    deps = sorted(a for a in pkgs if consumers[a])
    out = [
        '# bakusaiga overlay — master vs dependency grouping',
        '',
        'This page lists every ebuild in the overlay and classifies it as either '
        'a **master** (top-level installable target) or a **dependency** of '
        'another overlay package.  ',
        'A package is a *dependency* if another package in this same overlay '
        'declares it in `RDEPEND`, `DEPEND`, `BDEPEND`, or `IDEPEND`.  ',
        'Only **overlay-internal** dependency links are considered for this '
        'classification.  Derived from the expanded dependency strings in '
        '`metadata/md5-cache`, so USE conditionals are collapsed.',
        '',
        f'- Total distinct packages: **{len(pkgs)}**',
        f'- Masters: **{len(masters)}**',
        f'- Dependencies: **{len(deps)}**',
        '',
        '## Masters (no other overlay package depends on them)',
        '',
    ]
    for atom in masters:
        out.append(f'- `{atom}` — {", ".join(pkgs[atom]["vers"])}')
    out += ['', '## Dependencies (consumed by other overlay packages)', '']
    for atom in deps:
        by = ', '.join(f'`{c}`' for c in sorted(consumers[atom]))
        out.append(f'- `{atom}` — {", ".join(pkgs[atom]["vers"])} '
                   f'→ consumed by: {by}')
    out += [
        '',
        '## Local dependency chains by master',
        '',
        'Overlay-internal dependency trees rooted at each master. Only '
        'dependencies that exist inside this overlay are shown.',
        '',
    ]

    def tree(atom, indent, seen):
        for dep in sorted(pkgs[atom]['deps']):
            if dep in seen:
                out.append(f'{indent}- `{dep}` (cycle)')
                continue
            out.append(f'{indent}- `{dep}`')
            tree(dep, indent + '  ', seen | {dep})

    for atom in masters:
        if not pkgs[atom]['deps']:
            continue
        out += [f'### `{atom}`', '']
        tree(atom, '', {atom})
        out.append('')
    Path(repo, 'EBUILD_HIERARCHY.md').write_text('\n'.join(out) + '\n')


def main():
    default = str(Path(__file__).resolve().parent.parent)
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('repo', nargs='?', default=default,
                        help=f'overlay checkout (default: {default})')
    args = parser.parse_args()
    repo = os.path.abspath(args.repo)
    if not Path(repo, 'metadata/md5-cache').is_dir():
        parser.error(f'{repo} has no metadata/md5-cache; run egencache first')

    today = date.today().isoformat()
    pkgs, consumers = load(repo)
    write_inventory(repo, pkgs, consumers, today)
    write_hierarchy(repo, pkgs, consumers, today)

    total = sum(len(p['vers']) for p in pkgs.values())
    masters = sum(1 for a in pkgs if not consumers[a])
    print(f'ebuilds={total} packages={len(pkgs)} masters={masters} '
          f'deps={len(pkgs) - masters}')


if __name__ == '__main__':
    main()
