# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Native CPython scripting for Ghidra, the successor to Jython"
HOMEPAGE="https://github.com/NationalSecurityAgency/ghidra https://pypi.org/project/pyghidra/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

# Upstream pins Jpype1 exactly at 1.5.2, which is also the version Ghidra itself
# ships jpype1 wheels for. Ghidra 12.0 or later is what upstream requires.
RDEPEND="
	~dev-python/jpype-1.5.2
	dev-python/packaging[${PYTHON_USEDEP}]
	dev-python/typing-extensions[${PYTHON_USEDEP}]
	>=dev-util/ghidra-12.0
"
