# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Network viewer and remote control for the Commodore 64 Ultimate"
HOMEPAGE="https://github.com/crustovsky/C64UV"
SRC_URI="https://github.com/crustovsky/C64UV/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/C64UV-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="mouse"

RDEPEND="
	media-libs/libsdl3
	net-misc/curl
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

# Optional upstream-unreleased feature: the mouse drives the C64 joystick
# through the REST input API (GEOS's JOYSTICK driver).
src_prepare() {
	if use mouse; then
		eapply "${FILESDIR}/${P}-mouse-joystick.patch"
	fi
	eapply_user
}

src_compile() {
	emake CC="$(tc-getCC)"
}

src_install() {
	emake DESTDIR="${D}" PREFIX=/usr install
	dodoc README.md
}
