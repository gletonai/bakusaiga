# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1 pypi

DESCRIPTION="A Python library to write a table in various formats"
HOMEPAGE="https://github.com/thombashi/pytablewriter"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="doc"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/dataproperty[${PYTHON_USEDEP}]
		dev-python/mbstrdecoder[${PYTHON_USEDEP}]
		dev-python/pathvalidate[${PYTHON_USEDEP}]
		dev-python/tabledata[${PYTHON_USEDEP}]
		dev-python/tcolorpy[${PYTHON_USEDEP}]
		dev-python/typepy[${PYTHON_USEDEP}]
	')
"

BDEPEND="
	doc? (
		$(python_gen_cond_dep '
			dev-python/sphinx[${PYTHON_USEDEP}]
		')
	)
"

python_compile_all() {
	if use doc; then
		cd docs || die
		sphinx-build . _build/html || die
		dodoc -r _build/html
	fi
}
