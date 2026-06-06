# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{10..14} )

inherit cargo distutils-r1 pypi

DESCRIPTION="Fast base64 encoding/decoding for Python with SIMD acceleration"
HOMEPAGE="https://github.com/nuxi-framework/pybase64 https://pypi.org/project/pybase64/"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	dev-python/maturin[${PYTHON_USEDEP}]
	${RUST_DEPEND}
"