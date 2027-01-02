# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )
export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
inherit distutils-r1

DESCRIPTION="Xarray extension for unstructured Earth system meshes"
HOMEPAGE="https://pypi.org/project/uxarray/"
SRC_URI="https://files.pythonhosted.org/packages/04/08/41cf9c3fbee7f5e42554c67c532a07623bc820b9b2c23e49a36d0d0cfc5b/uxarray-2026.12.0.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE="geo"
RESTRICT="test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '

		>=dev-python/antimeridian-0.3.0[${PYTHON_USEDEP}]
		>=dev-python/dask-2024.12.0[${PYTHON_USEDEP}]
		dev-python/pyarrow[${PYTHON_USEDEP}]
		>=dev-python/netcdf4-1.7.2[${PYTHON_USEDEP}]
		>=dev-python/numba-0.63[${PYTHON_USEDEP}]
		>=dev-python/numpy-2.0[${PYTHON_USEDEP}]
		>=dev-python/pandas-2.2.2[${PYTHON_USEDEP}]
		>=dev-python/scikit-learn-1.4.2[${PYTHON_USEDEP}]
		dev-python/scipy[${PYTHON_USEDEP}]
		>=dev-python/shapely-2.0.6[${PYTHON_USEDEP}]
		>=dev-python/xarray-2025.11.0[${PYTHON_USEDEP}]
	')
	geo? (
		$(python_gen_cond_dep '
			>=dev-python/geopandas-1.0[${PYTHON_USEDEP}]
			>=dev-python/healpix-2024.2[${PYTHON_USEDEP}]
			dev-python/pyproj[${PYTHON_USEDEP}]
			>=dev-python/spatialpandas-0.4.10[${PYTHON_USEDEP}]
		')
		>=sci-libs/cartopy-0.23[${PYTHON_SINGLE_USEDEP}]
	)
"
DEPEND="${RDEPEND}"
BDEPEND="
	$(python_gen_cond_dep '
		dev-python/setuptools-scm[${PYTHON_USEDEP}]
	')
"

src_prepare() {
	eapply "${FILESDIR}"/uxarray-2026.12.0-no-polars.patch
	distutils-r1_src_prepare
}
