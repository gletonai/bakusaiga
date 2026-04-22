# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1

DESCRIPTION="ANTLR 4 runtime for Python 3"
HOMEPAGE="https://www.antlr.org/ https://pypi.org/project/antlr4-python3-runtime/"
SRC_URI="https://files.pythonhosted.org/packages/source/a/antlr4-python3-runtime/antlr4-python3-runtime-${PV}.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND=""
BDEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"