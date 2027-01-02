# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )
export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
inherit distutils-r1

DESCRIPTION="Pandas extension arrays for spatial and geometric data"
HOMEPAGE="https://pypi.org/project/spatialpandas/"
SRC_URI="https://files.pythonhosted.org/packages/05/a3/a38486ef4c1425c5f7b9be4d2b7f1fa37532c8f9c115824d28280e3d2893/spatialpandas-0.6.0.tar.gz"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	>=dev-python/dask-2025.1[${PYTHON_USEDEP}]
	dev-python/fsspec[${PYTHON_USEDEP}]
	dev-python/numba[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
	>=dev-python/pandas-2.0[${PYTHON_USEDEP}]
	>=dev-python/pyarrow-14.0.1[${PYTHON_USEDEP}]
	dev-python/retrying[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
