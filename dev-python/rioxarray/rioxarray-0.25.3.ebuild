# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Rasterio xarray extension"
HOMEPAGE="https://pypi.org/project/rioxarray/"
SRC_URI="https://files.pythonhosted.org/packages/b4/4a/69aa8d05741a4e049079d17707c5f218c2f9150870c746978e5aad8cde18/rioxarray-0.25.3.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	>=sci-geosciences/rasterio-1.5.1[${PYTHON_USEDEP}]
	>=sci-geosciences/affine-3[${PYTHON_USEDEP}]
	>=dev-python/xarray-2026.2[${PYTHON_USEDEP}]
	>=dev-python/pyproj-3.7[${PYTHON_USEDEP}]
	>=dev-python/numpy-2.1[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
