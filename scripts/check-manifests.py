#!/usr/bin/env python3
# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
"""Verify that every Manifest matches the files in its package directory.

Usage: check-manifests.py [REPO]

Checks the entries that refer to files inside the repository — EBUILD, MISC and
AUX — for size, BLAKE2B-512 and SHA512.  It also checks the reverse direction:
every file under files/ must have an AUX entry, and every *.ebuild in a package
directory must have an EBUILD entry.  DIST entries are only checked for shape,
because distfiles live in DISTDIR rather than in the repository.

Exits non-zero if anything is missing, stale or mismatched.  REPO defaults to
the parent of this script's directory.
"""

import argparse
import glob
import hashlib
import os
import re
import sys


LOCAL_KINDS = ('AUX', 'EBUILD', 'MISC')
LINE_RE = re.compile(
    r'^(?P<kind>[A-Z]+) (?P<name>\S+) (?P<size>\d+) '
    r'BLAKE2B (?P<blake2b>[0-9a-f]{128}) SHA512 (?P<sha512>[0-9a-f]{128})$')


def local_path(pkgdir, kind, name):
    if kind == 'AUX':
        return os.path.join(pkgdir, 'files', name)
    return os.path.join(pkgdir, name)


def verify_entry(path, line):
    data = open(path, 'rb').read()
    m = LINE_RE.match(line)
    if not m:
        return 'malformed'
    if int(m.group('size')) != len(data):
        return f'size {len(data)} != {m.group("size")}'
    if m.group('blake2b') != hashlib.blake2b(data, digest_size=64).hexdigest():
        return 'BLAKE2B mismatch'
    if m.group('sha512') != hashlib.sha512(data).hexdigest():
        return 'SHA512 mismatch'
    return None


def check_package(pkgdir, failures):
    manifest = os.path.join(pkgdir, 'Manifest')
    entries = {}
    for line in open(manifest).read().splitlines():
        m = LINE_RE.match(line)
        if not m:
            failures.append((manifest, 'malformed line', line[:80]))
            continue
        kind, name = m.group('kind'), m.group('name')
        if kind == 'DIST':
            continue
        if kind not in LOCAL_KINDS:
            failures.append((manifest, 'unknown entry type', kind))
            continue
        if name in entries:
            failures.append((manifest, 'duplicate entry', f'{kind} {name}'))
        entries[(kind, name)] = line

    for (kind, name), line in entries.items():
        path = local_path(pkgdir, kind, name)
        if not os.path.exists(path):
            failures.append((manifest, f'{kind} listed but file missing', name))
            continue
        problem = verify_entry(path, line)
        if problem:
            failures.append((manifest, f'{kind} {name}', problem))

    filesdir = os.path.join(pkgdir, 'files')
    for root, _, files in os.walk(filesdir):
        for f in files:
            rel = os.path.relpath(os.path.join(root, f), filesdir)
            if ('AUX', rel) not in entries:
                failures.append((manifest, 'file not listed as AUX', rel))

    for ebuild in glob.glob(os.path.join(pkgdir, '*.ebuild')):
        name = os.path.basename(ebuild)
        if ('EBUILD', name) not in entries:
            failures.append((manifest, 'ebuild not listed', name))
    for (kind, name) in entries:
        if kind == 'EBUILD' and not os.path.exists(os.path.join(pkgdir, name)):
            failures.append((manifest, 'EBUILD listed but ebuild missing', name))


def main():
    default = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('repo', nargs='?', default=default,
                        help=f'overlay checkout (default: {default})')
    args = parser.parse_args()
    repo = os.path.abspath(args.repo)
    if not os.path.isdir(os.path.join(repo, 'metadata')):
        parser.error(f'{repo} is not an overlay checkout (no metadata/)')

    failures = []
    manifests = sorted(glob.glob(os.path.join(repo, '*', '*', 'Manifest')))
    for manifest in manifests:
        check_package(os.path.dirname(manifest), failures)

    for manifest, what, detail in failures:
        print(f'{os.path.relpath(manifest, repo)}: {what}: {detail}', file=sys.stderr)
    print(f'{len(manifests)} manifests checked, {len(failures)} problem(s)')
    return 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main())
