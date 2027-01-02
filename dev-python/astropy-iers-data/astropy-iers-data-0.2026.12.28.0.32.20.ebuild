# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
inherit distutils-r1

DESCRIPTION="IERS Earth rotation and leap second tables for Astropy"
HOMEPAGE="https://pypi.org/project/astropy-iers-data/"
SRC_URI="https://files.pythonhosted.org/packages/4f/3d/35363a25e7ca6f74f4e4207f09774a5e09d6133316a0c82dcc27cae322b8/astropy_iers_data-0.2026.12.28.0.32.20.tar.gz"
S="astropy_iers_data-0.2026.12.28.0.32.20"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
BDEPEND="
	dev-python/setuptools-scm[${PYTHON_USEDEP}]
"
