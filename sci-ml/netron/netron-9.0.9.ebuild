# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..13} )
inherit distutils-r1

DESCRIPTION="Viewer for neural network, deep learning and machine learning models"
HOMEPAGE="https://github.com/lutzroeder/netron"
SRC_URI="https://github.com/lutzroeder/${PN}/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="doc"

RDEPEND=""

src_prepare() {
	distutils-r1_src_prepare
	mv source netron || die
}

src_install() {
	distutils-r1_src_install
	if use doc; then
		dodoc README.md
	fi
}
