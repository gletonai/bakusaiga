# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

inherit cmake

DESCRIPTION="A lightweight C++ toolkit for building professional tools for film, VFX, and animation"
HOMEPAGE="https://github.com/grizzlypeak3d/feather-tk"
SRC_URI="https://github.com/grizzlypeak3d/feather-tk/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD-3-Clause"
SLOT="0"
KEYWORDS="~amd64"

IUSE="
	+sdl2
	sdl3
	nfd
	python
"

REQUIRED_USE="
	^^ ( sdl2 sdl3 )
"

RDEPEND="
	dev-cpp/nlohmann_json
	media-gfx/freetype
	media-libs/libpng:0=
	sys-libs/zlib
	media-libs/lunasvg:=
	media-libs/libglvnd[X?]
	virtual/opengl
	sdl2? ( media-libs/libsdl2 )
	sdl3? ( media-libs/libsdl3 )
	nfd? ( dev-libs/nfd )
	python? (
		dev-lang/python:3.11
		dev-python/pybind11
	)
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
"

src_configure() {
	local mycmakeargs=(
		-Dftk_SDL2=$(usex sdl2 ON OFF)
		-Dftk_SDL3=$(usex sdl3 ON OFF)
		-Dftk_nfd=$(usex nfd ON OFF)
		-Dftk_PYTHON=$(usex python ON OFF)
		-Dftk_TESTS=OFF
		-Dftk_EXAMPLES=OFF
		-DBUILD_SHARED_LIBS=ON
	)
	cmake_src_configure
}
