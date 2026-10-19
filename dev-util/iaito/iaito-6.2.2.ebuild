# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop meson xdg-utils

DESCRIPTION="A Qt and C++ GUI for radare2 reverse engineering framework"
HOMEPAGE="https://github.com/radareorg/iaito"
SRC_URI="https://github.com/radareorg/iaito/archive/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-qt/qtbase:6[gui,network,widgets]
	dev-qt/qtsvg:6
	>=dev-util/radare2-6.2
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

EMESON_SOURCE="${S}/src"

src_configure() {
	local emesonargs=(
		-Dwith_qt6=true
	)
	meson_src_configure
}

src_install() {
	meson_src_install

	domenu "${S}/src/org.radare.iaito.desktop"

	insinto /usr/share/metainfo
	doins "${S}/src/org.radare.iaito.appdata.xml"

	newicon -s scalable "${S}/src/img/iaito.svg" org.radare.iaito.svg
}

pkg_postinst() {
	xdg_icon_cache_update
}

pkg_postrm() {
	xdg_icon_cache_update
}
