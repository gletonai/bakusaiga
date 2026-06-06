# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{10..14} )

inherit cargo distutils-r1 pypi

DESCRIPTION="Pure-Rust QUIC handshake/header processing for HTTP/3"
HOMEPAGE="https://github.com/jawah/qh3 https://pypi.org/project/qh3/"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	dev-python/maturin[${PYTHON_USEDEP}]
	${RUST_DEPEND}
"