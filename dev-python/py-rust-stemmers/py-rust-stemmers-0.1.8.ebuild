# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{10..14} )

inherit cargo distutils-r1 pypi

DESCRIPTION="Python bindings for the rust-stemmers (snowball stemmers)"
HOMEPAGE="https://github.com/azagniotov/py-rust-stemmers https://pypi.org/project/py-rust-stemmers/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	dev-python/maturin[${PYTHON_USEDEP}]
	${RUST_DEPEND}
"