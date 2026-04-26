# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python Fire is a library for automatically generating command line interfaces from absolutely any Python object"
HOMEPAGE="
	https://github.com/google/python-fire
	https://pypi.org/project/fire/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/termcolor[${PYTHON_USEDEP}]
"

distutils_enable_tests pytest
