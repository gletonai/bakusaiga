# Copyright 1999-2018 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=6

inherit cmake-utils desktop

if [[ "${PV}" == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/RobertBeckebans/RBDOOM-3-BFG.git"
	SRC_URI=""
else
	MY_PV="${PV/_rc/_RC}"
	MY_P="${PN}-${MY_PV}"
	SRC_URI="https://github.com/RobertBeckebans/RBDOOM-3-BFG/archive/${MY_P}.zip -> ${MY_P}.zip"
	KEYWORDS="~amd64 ~x86 ~amd64-linux ~x86-linux"
	S="${WORKDIR}/${MY_P}"
fi

DESCRIPTION="Robert Beckebans Doom 3 BFG fork."
HOMEPAGE="https://github.com/RobertBeckebans/RBDOOM-3-BFG"

LICENSE="GPL-3"
SLOT="0"
IUSE="curl sdl2"

DEPEND="virtual/jpeg:*
	media-libs/libogg
	!sdl2? ( >=media-libs/libsdl-1.2[opengl,video] )
	sdl2? ( media-libs/libsdl2[opengl,video] )
	media-libs/libvorbis
	media-libs/openal
	curl? ( net-misc/curl )
	sys-libs/zlib"
RDEPEND="${DEPEND}"

CMAKE_BUILD_TYPE=RelWithDebInfo

src_prepare() {
	echo "install (TARGETS RBDoom3BFG DESTINATION bin)" >> "${S}/neo/CMakeLists.txt"
	CMAKE_USE_DIR="${S}/neo"
	default
}

src_configure() {
	mycmakeargs=(
		"-DSDL2=$(usex sdl2)"
	)
	cmake-utils_src_configure
}

src_compile() {
	cmake-utils_src_compile
}

src_install() {
	dodir "/usr/share/${PN}"
	make_desktop_entry "RBDoom3BFG" "RBDOOM 3 BFG" "RBDoom3BFG" "Game;ActionGame"
	cmake-utils_src_install
}

pkg_postinst() {
	einfo "Install game data files to \"${ROOT%/}/usr/share/${PN}\" ."
	ewarn "${PN} is only compatible with Doom 3 BFG edition (/mod) data files."
	ewarn
}
