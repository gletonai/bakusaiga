# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..14} )

inherit distutils-r1 pypi

DESCRIPTION="A small utility collection for building Python command line tools"
HOMEPAGE="https://github.com/abarker/cobble https://pypi.org/project/cobble/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=""
BDEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"