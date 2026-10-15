# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Command-line Ghidra decompiler, for producing decompiled C from binaries"
HOMEPAGE="https://github.com/clearbluejar/ghidrecomp https://pypi.org/project/ghidrecomp/"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/pyghidra-2.2.1[${PYTHON_USEDEP}]
"
