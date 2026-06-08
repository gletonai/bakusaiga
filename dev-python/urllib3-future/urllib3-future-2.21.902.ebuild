# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{10..14} )

inherit distutils-r1 pypi

DESCRIPTION="HTTP/3-ready urllib3 fork with extended features"
HOMEPAGE="https://github.com/youknowone/urllib3-future https://pypi.org/project/urllib3-future/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	!dev-python/urllib3
	>=dev-python/h11-0.11.0[${PYTHON_USEDEP}]
	>=dev-python/jh2-5.0.3[${PYTHON_USEDEP}]
	>=dev-python/qh3-1.5.4[${PYTHON_USEDEP}]
"
BDEPEND="dev-python/hatchling[${PYTHON_USEDEP}]"