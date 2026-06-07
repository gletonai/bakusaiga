# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..14} )
PYPI_PN="PyPika"
PYPI_NO_NORMALIZE=1

inherit distutils-r1 pypi

DESCRIPTION="A SQL query builder API for Python"
HOMEPAGE="https://github.com/kayak/pypika https://pypi.org/project/pypika/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=""
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
"