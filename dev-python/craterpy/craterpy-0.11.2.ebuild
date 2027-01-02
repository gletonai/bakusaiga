# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{13..14} )
inherit distutils-r1

DESCRIPTION="Impact crater data science in Python"
HOMEPAGE="https://pypi.org/project/craterpy/"
SRC_URI="https://files.pythonhosted.org/packages/63/f0/a8a8a0daab7902c23752beac728581e6b29859e1d4afdbbff563ab97ef82/craterpy-0.11.2.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		>=dev-python/numpy-2.2.4[${PYTHON_USEDEP}]
		>=dev-python/matplotlib-3.10.1[${PYTHON_USEDEP}]
		>=dev-python/pandas-2.2.3[${PYTHON_USEDEP}]
		>=sci-geosciences/rasterio-1.3.10[${PYTHON_USEDEP}]
		>=dev-python/rasterstats-0.20.0[${PYTHON_USEDEP}]
		>=dev-python/geopandas-1.0.1[${PYTHON_USEDEP}]
		>=dev-python/scipy-1.13.1[${PYTHON_USEDEP}]
		>=dev-python/antimeridian-0.4.0[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.67.1[${PYTHON_USEDEP}]
		>=dev-python/joblib-1.5.2[${PYTHON_USEDEP}]
		>=dev-python/planetarypy-0.76[${PYTHON_USEDEP}]
	')
	>=sci-libs/cartopy-0.24.0[${PYTHON_SINGLE_USEDEP}]
"
DEPEND="${RDEPEND}"
