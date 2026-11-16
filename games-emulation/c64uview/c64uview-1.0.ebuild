# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Video and audio stream viewer for the Commodore 64 Ultimate"
HOMEPAGE="https://github.com/Deybacsi/c64uview"
SRC_URI="https://github.com/Deybacsi/c64uview/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="WTFPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	media-libs/libsdl2[sound,video]
	media-libs/sdl2-net
"
DEPEND="${RDEPEND}"

PATCHES=( "${FILESDIR}/respect-cflags.patch" )

src_compile() {
	# The release tarball ships a prebuilt binary; remove it so make rebuilds.
	rm -f c64uview || die

	emake CC="$(tc-getCC)"
}

src_install() {
	dobin c64uview
	dodoc CHANGELOG.md README.md
}
