# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit cmake python-single-r1

DESCRIPTION="A lightweight C++ toolkit for building professional tools for film, VFX, and animation"
HOMEPAGE="https://github.com/grizzlypeak3d/feather-tk"
SRC_URI="https://github.com/grizzlypeak3d/feather-tk/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD-3-Clause"
SLOT="0"
KEYWORDS="~amd64"

IUSE="
	+sdl2
	sdl3
	python
"

REQUIRED_USE="
	^^ ( sdl2 sdl3 )
	python? ( ${PYTHON_REQUIRED_USE} )
"

RDEPEND="
	dev-cpp/nlohmann_json
	media-libs/freetype
	media-libs/libpng:0=
	sys-libs/zlib
	media-libs/lunasvg:=
	media-libs/libglvnd
	sdl2? ( media-libs/libsdl2 )
	sdl3? ( media-libs/libsdl3 )
	python? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep 'dev-python/pybind11[${PYTHON_USEDEP}]')
	)
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
	virtual/pkgconfig
"

pkg_setup() {
	use python && python-single-r1_pkg_setup
}

src_prepare() {
	cmake_src_prepare

	# SDL3 >= 3.4.0 renamed SDL_TRUE/SDL_FALSE to true/false.
	# feather-tk 0.9.0 still uses the old enum names.
	sed -i \
		-e 's/SDL_TRUE/true/g' \
		-e 's/SDL_FALSE/false/g' \
		"${S}/lib/ftk/GL/Window.cpp" || die

	# Fix SDL3 window icon pixel format.
	# SDL_PIXELFORMAT_RGBA8888 is packed 0xRRGGBBAA, which on
	# little-endian is ABGR in memory. The icon data is RGBA.
	# SDL_PIXELFORMAT_RGBA32 is the portable alias that maps to
	# the correct byte order for RGBA arrays on each platform.
	sed -i \
		-e 's/SDL_PIXELFORMAT_RGBA8888/SDL_PIXELFORMAT_RGBA32/g' \
		"${S}/lib/ftk/GL/Window.cpp" || die

	# ftkConfig.cmake.in calls find_dependency(Python3). If another
	# package has already hardcoded Python3_EXECUTABLE to a stale
	# temp path, this fails. Patch the source template so the
	# generated ftkConfig.cmake unsets it before calling
	# find_dependency, instead of post-install sed.
	sed -i \
		's|find_dependency(Python3)|unset(Python3_EXECUTABLE)\n    find_dependency(Python3)|' \
		"${S}/ftkConfig.cmake.in" || die

	# feather-tk hardcodes "lib" as the library install directory in
	# all CMakeLists.txt files, ignoring CMAKE_INSTALL_LIBDIR.
	# Patch them so targets are generated with correct lib64/ paths.
	find "${S}" -name "CMakeLists.txt" -exec \
		sed -i -e 's|DESTINATION lib|DESTINATION ${CMAKE_INSTALL_LIBDIR}|g' {} + || die
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
		-Dftk_SDL2=$(usex sdl2 ON OFF)
		-Dftk_SDL3=$(usex sdl3 ON OFF)
		-Dftk_nfd=OFF
		-Dftk_PYTHON=$(usex python ON OFF)
		-Dftk_TESTS=OFF
		-Dftk_EXAMPLES=OFF
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install

	# Safety net: if any CMakeLists.txt was missed and still
	# hardcodes lib/, move the files to the correct multilib path.
	local libdir_target="${ED}/usr/$(get_libdir)"
	if [[ -d "${ED}/usr/lib" && "${ED}/usr/lib" != "${libdir_target}" ]]; then
		mkdir -p "${libdir_target}" || die
		cp -a "${ED}/usr/lib/." "${libdir_target}/" || die
		rm -rf "${ED}/usr/lib" || die
	fi
}
