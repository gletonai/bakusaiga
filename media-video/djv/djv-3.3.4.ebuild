# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

inherit cmake

DESCRIPTION="Free, open-source high bit-depth image sequence player for professional film, VFX and animation workflows"
HOMEPAGE="https://github.com/grizzlypeak3d/DJV"
SRC_URI="https://github.com/grizzlypeak3d/DJV/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/DJV-${PV}"

LICENSE="BSD-3-Clause"
SLOT="0"
KEYWORDS="~amd64"

IUSE="
	+sdl2
	sdl3
	ffmpeg
	+openexr
	openimageio
	+opencolorio
	openusd
	+programs
	qt6
"

REQUIRED_USE="
	^^ ( sdl2 sdl3 )
"

RDEPEND="
	>=media-libs/tlrender-0.16[sdl2?,sdl3?,ffmpeg?,openexr?,openimageio?,opencolorio?,openusd?,qt6?,programs?]
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
"

src_configure() {
	local mycmakeargs=(
		-DDJV_MACOS_PACKAGE=OFF
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
	)
	cmake_src_configure
}
