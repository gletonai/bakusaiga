# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Summarize geospatial raster datasets with vector polygons"
HOMEPAGE="https://pypi.org/project/rasterstats/"
SRC_URI="https://files.pythonhosted.org/packages/96/98/9514f9681e46af539116a35d2dea35669d247431016833aead6c3811e438/rasterstats-0.23.0.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	sci-geosciences/affine[${PYTHON_USEDEP}]
	>=dev-python/click-7.1[${PYTHON_USEDEP}]
	!=dev-python/click-8.2.1
	dev-python/cligj[${PYTHON_USEDEP}]
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/pyogrio[${PYTHON_USEDEP}]
	sci-geosciences/rasterio[${PYTHON_USEDEP}]
	dev-python/simplejson[${PYTHON_USEDEP}]
	dev-python/shapely[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
