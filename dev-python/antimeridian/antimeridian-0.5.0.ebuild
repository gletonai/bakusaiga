# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Fix geographic polygons that cross the antimeridian"
HOMEPAGE="https://pypi.org/project/antimeridian/"
SRC_URI="https://files.pythonhosted.org/packages/ed/b6/fd34e535939e15885d2f0687fa9c0359bdc78ffdd1b9bc996981491806d1/antimeridian-0.5.0.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	>=dev-python/shapely-2.0[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
