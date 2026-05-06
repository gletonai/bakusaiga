# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..13} )
inherit distutils-r1 pypi

DESCRIPTION="Python library to manipulate tabular data"
HOMEPAGE="https://github.com/thombashi/tabledata"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/dataproperty[${PYTHON_USEDEP}]
		dev-python/typepy[${PYTHON_USEDEP}]
	')
"
