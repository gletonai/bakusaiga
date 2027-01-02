# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Utilities for building and installing Astropy ecosystem packages"
HOMEPAGE="https://pypi.org/project/extension-helpers/"
SRC_URI="https://files.pythonhosted.org/packages/51/df/b8d87e4161e83a0d8db8564fba4758e2cd1e58ae0f5afec827ca7883919d/extension_helpers-1.5.0.tar.gz"
S="extension_helpers-1.5.0"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	>=dev-python/setuptools-64[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
