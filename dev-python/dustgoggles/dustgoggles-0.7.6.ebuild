# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Utilities for planetary data and scientific Python"
HOMEPAGE="https://pypi.org/project/dustgoggles/"
SRC_URI="https://files.pythonhosted.org/packages/51/7c/1cddec3a6456c4241fc7d2c18994553f85f774601584bd0a9a21e298afa4/dustgoggles-0.7.6.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	dev-python/cytoolz[${PYTHON_USEDEP}]
	dev-python/more-itertools[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
