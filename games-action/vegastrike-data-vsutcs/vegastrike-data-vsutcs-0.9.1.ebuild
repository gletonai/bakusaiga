# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Vega Strike: 'Upon the Coldest Sea' (vsUTCS) campaign data"
HOMEPAGE="https://www.vega-strike.org/"
SRC_URI="https://github.com/vegastrike/Assets-Production/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/Assets-Production-${PV}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

src_configure() {
	export SHORT_SHA="${PV}"
	cmake_src_configure
}

src_compile() {
	: # data-only package, nothing to compile
}
