# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=scikit-build-core
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Manipulation and analysis of geometric objects on the sphere"
HOMEPAGE="https://github.com/benbovy/spherely"
SRC_URI="https://files.pythonhosted.org/packages/3f/26/82f2508c8084b110f290139e2987cb28889845a5bad74d0f2e375b01494c/spherely-0.1.1.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	sci-geosciences/s2geography
	sci-geosciences/s2geometry
	dev-cpp/abseil-cpp
	dev-libs/openssl
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
	dev-build/ninja
	dev-python/numpy[${PYTHON_USEDEP}]
	>=dev-python/pybind11-2.11[${PYTHON_USEDEP}]
	dev-python/scikit-build-core[${PYTHON_USEDEP}]
"
