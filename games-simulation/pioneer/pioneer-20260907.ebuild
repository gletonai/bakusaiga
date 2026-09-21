# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

DESCRIPTION="Pioneer: a space adventure game set in our galaxy"
HOMEPAGE="https://pioneerspacesim.net/"
SRC_URI="https://github.com/pioneerspacesim/pioneer/archive/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-3 CC-BY-SA-3.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-libs/libsigc++:2
	media-libs/assimp
	media-libs/freetype
	media-libs/glew
	media-libs/libsdl2
	media-libs/libvorbis
	media-libs/openal
	media-libs/sdl2-image
	virtual/opengl
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_configure() {
	local mycmakeargs=(
		-DUSE_SYSTEM_LIBGLEW=ON
		-DUSE_SYSTEM_LIBLUA=OFF
		-DUSE_SSE42=OFF
		-DPIONEER_DATA_DIR="${EPREFIX}/usr/share/${PN}/data"
	)
	cmake_src_configure
}

src_compile() {
	cmake_src_compile
	cmake_build build-data
}
