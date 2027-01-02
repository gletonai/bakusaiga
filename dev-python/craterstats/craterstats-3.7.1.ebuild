# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Crater count analysis and planetary surface dating"
HOMEPAGE="https://pypi.org/project/craterstats/"
SRC_URI="https://files.pythonhosted.org/packages/c7/9b/15d2f3b7763020bb1f65545c678034ac99f416142baa539f634471434f52/craterstats-3.7.1.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	dev-python/astropy-healpix[${PYTHON_USEDEP}]
	dev-python/colorama[${PYTHON_USEDEP}]
	dev-python/matplotlib[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/palettable[${PYTHON_USEDEP}]
	dev-python/progressbar2[${PYTHON_USEDEP}]
	dev-python/pyproj[${PYTHON_USEDEP}]
	sci-libs/pyshp[${PYTHON_USEDEP}]
	>=dev-python/scipy-1.14[${PYTHON_USEDEP}]
	dev-python/shapely[${PYTHON_USEDEP}]
	dev-python/spherely[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
