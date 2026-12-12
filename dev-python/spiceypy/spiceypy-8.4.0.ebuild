# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=scikit-build-core
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python wrapper for the NAIF CSPICE toolkit"
HOMEPAGE="
	https://github.com/AndrewAnnex/SpiceyPy
	https://pypi.org/project/spiceypy/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Build against the packaged CSPICE instead of the copy upstream pins through
# FetchContent: that needs network access at build time and would vendor a
# second libcspice. The system library is the same toolkit version (N0067)
# and load_cspice() finds it through find_library("cspice").
DEPEND="
	sci-libs/cspice
"
RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	sci-libs/cspice
"
BDEPEND="
	dev-python/cython[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
"

# Upstream's test suite fetches kernels from NAIF over the network.
RESTRICT="test"
