# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

PYTHON_COMPAT=( python3_{12..13} )

inherit cmake python-single-r1

DESCRIPTION="Open source library for building playback and review applications for visual effects, film, and animation"
HOMEPAGE="https://github.com/grizzlypeak3d/tlRender"
SRC_URI="https://github.com/grizzlypeak3d/tlRender/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/tlRender-${PV}"

LICENSE="BSD-3-Clause"
SLOT="0"
KEYWORDS="~amd64"

IUSE="
	+opencolorio
	+sdl2
	sdl3
	jpeg
	tiff
	png
	+openexr
	+ffmpeg
	+openimageio
	openusd
	qt6
	python
	programs
	tests
"

RDEPEND="
	dev-libs/imath:=
	dev-cpp/nlohmann_json
	sys-libs/zlib
	sys-libs/minizip-ng:=
	>=media-libs/opentimelineio-0.15:=
	>=media-libs/feather-tk-0.9.0[sdl2?,sdl3?]
	opencolorio? ( media-libs/opencolorio )
	sdl2? ( media-libs/libsdl2 )
	sdl3? ( media-libs/libsdl3 )
	jpeg? ( media-libs/libjpeg-turbo:0= )
	tiff? ( media-libs/tiff:0= )
	png? ( media-libs/libpng:0= )
	openexr? ( media-libs/openexr:0= )
	ffmpeg? ( media-video/ffmpeg )
	openimageio? ( media-libs/openimageio )
	openusd? ( media-libs/openusd )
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

REQUIRED_USE="
	^^ ( sdl2 sdl3 )
	python? ( ${PYTHON_REQUIRED_USE} )
"

pkg_setup() {
	use python && python-single-r1_pkg_setup
}

src_prepare() {
	cmake_src_prepare

	# minizip-ng's cmake config calls find_dependency() for
	# ZLIBNG and zstd, but these don't provide cmake config
	# files under those names. Create compat wrappers.
	local libdir="/usr/$(get_libdir)/cmake"
	mkdir -p "${BUILD_DIR}/cmake" || die
	cat <<-EOF > "${BUILD_DIR}/cmake/ZLIBNGConfig.cmake" || die
		include("${libdir}/zlib-ng/zlib-ng-config.cmake")
	EOF
	cat <<-EOF > "${BUILD_DIR}/cmake/zstdConfig.cmake" || die
		# zstd in ::gentoo doesn't provide cmake config files.
		# Minizip-ng only links against it at the C level.
		if(NOT TARGET zstd::libzstd)
			add_library(zstd::libzstd SHARED IMPORTED)
			set_target_properties(zstd::libzstd PROPERTIES
				IMPORTED_LOCATION "/usr/$(get_libdir)/libzstd.so"
				INTERFACE_INCLUDE_DIRECTORIES "/usr/include"
			)
		endif()
		set(zstd_FOUND TRUE)
	EOF

	# tlrender hardcodes SDL2 includes in source files even when
	# TLRENDER_SDL3 is enabled. Patch them to use SDL3 headers.
	if use sdl3; then
		find "${S}" -type f \( -name "*.cpp" -o -name "*.h" \) -exec \
			sed -i -e 's|#include <SDL2/SDL.h>|#include <SDL3/SDL.h>|g' {} + || die

		# SDL3 renamed SDL_GL_DeleteContext to SDL_GL_DestroyContext.
		sed -i -e 's/SDL_GL_DeleteContext/SDL_GL_DestroyContext/g' \
			"${S}/lib/tlRender/IO/USDRender.cpp" || die

		# SDL3 changed SDL_CreateWindow signature from
		# (title, x, y, w, h, flags) to (title, w, h, flags).
		sed -i \
			-e '/SDL_WINDOWPOS_UNDEFINED/d' \
			"${S}/lib/tlRender/IO/USDRender.cpp" || die
	fi

	# tlIO links against USD libraries but misses usdUtils which
	# provides UsdUtilsGetPrimaryCameraName.
	if use openusd; then
		sed -i \
			-e 's|list(APPEND LIBRARIES_PRIVATE tf usd usdGeom usdImagingGL usdAppUtils hd)|list(APPEND LIBRARIES_PRIVATE tf usd usdGeom usdImagingGL usdAppUtils hd usdUtils)|g' \
			"${S}/lib/tlRender/IO/CMakeLists.txt" || die
	fi

	# tlrender hardcodes "lib" as the library install directory in
	# all CMakeLists.txt files, ignoring CMAKE_INSTALL_LIBDIR.
	# Patch them so targets are generated with correct lib64/ paths.
	# Some use quotes (DESTINATION "lib/...) and some don't.
	find "${S}" -name "CMakeLists.txt" -exec \
		sed -i \
			-e 's|DESTINATION lib|DESTINATION ${CMAKE_INSTALL_LIBDIR}|g' \
			-e 's|DESTINATION "lib|DESTINATION "${CMAKE_INSTALL_LIBDIR}|g' \
			{} + || die
}

src_configure() {
	local mycmakeargs=(
		-DTLRENDER_OCIO=$(usex opencolorio ON OFF)
		-DTLRENDER_SDL2=$(usex sdl2 ON OFF)
		-DTLRENDER_SDL3=$(usex sdl3 ON OFF)
		-DTLRENDER_JPEG=$(usex jpeg ON OFF)
		-DTLRENDER_TIFF=$(usex tiff ON OFF)
		-DTLRENDER_PNG=$(usex png ON OFF)
		-DTLRENDER_EXR=$(usex openexr ON OFF)
		-DTLRENDER_FFMPEG=$(usex ffmpeg ON OFF)
		-DTLRENDER_FFMPEG_MINIMAL=OFF
		-DTLRENDER_FFMPEG_PLUGIN=$(usex ffmpeg ON OFF)
		-DTLRENDER_OIIO=$(usex openimageio ON OFF)
		-DTLRENDER_USD=$(usex openusd ON OFF)
		-DTLRENDER_QT6=$(usex qt6 ON OFF)
		-DTLRENDER_PYTHON=$(usex python ON OFF)
		-DTLRENDER_PROGRAMS=$(usex programs ON OFF)
		-DTLRENDER_TESTS=$(usex tests ON OFF)
		-DTLRENDER_EXAMPLES=$(usex tests ON OFF)
		-DTLRENDER_NET=OFF
		-DTLRENDER_WMF=OFF
		-DTLRENDER_AVF=OFF
		-DTLRENDER_BMD=OFF
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
		-DZLIBNG_DIR="${BUILD_DIR}/cmake"
		-Dzstd_DIR="${BUILD_DIR}/cmake"
	)

	if use python; then
		mycmakeargs+=(
			-DPython3_EXECUTABLE="${PYTHON}"
		)
	fi

	cmake_src_configure
}

src_install() {
	cmake_src_install

	# tlRenderConfig.cmake propagates find_package(minizip-ng) to
	# downstream packages. minizip-ng's cmake config calls
	# find_dependency(ZLIBNG) but zlib-ng doesn't provide that
	# config file. Install the compat stub system-wide so DJV and
	# other downstream consumers can resolve it.
	local cmakedir="${ED}/usr/$(get_libdir)/cmake/ZLIBNG"
	mkdir -p "${cmakedir}" || die
	cat <<-EOF > "${cmakedir}/ZLIBNGConfig.cmake" || die
		include("/usr/$(get_libdir)/cmake/zlib-ng/zlib-ng-config.cmake")
	EOF

	# minizip-ng also calls find_dependency(zstd) but ::gentoo zstd
	# doesn't provide cmake config files. Install a compat stub.
	cmakedir="${ED}/usr/$(get_libdir)/cmake/zstd"
	mkdir -p "${cmakedir}" || die
	cat <<-EOF > "${cmakedir}/zstdConfig.cmake" || die
		if(NOT TARGET zstd::libzstd)
			add_library(zstd::libzstd SHARED IMPORTED)
			set_target_properties(zstd::libzstd PROPERTIES
				IMPORTED_LOCATION "/usr/$(get_libdir)/libzstd.so"
				INTERFACE_INCLUDE_DIRECTORIES "/usr/include"
			)
		endif()
		set(zstd_FOUND TRUE)
	EOF

	# Safety net: if any CMakeLists.txt was missed and still
	# hardcodes lib/, move the files to the correct multilib path.
	local libdir_target="${ED}/usr/$(get_libdir)"
	if [[ -d "${ED}/usr/lib" && "${ED}/usr/lib" != "${libdir_target}" ]]; then
		mkdir -p "${libdir_target}" || die
		cp -a "${ED}/usr/lib/." "${libdir_target}/" || die
		rm -rf "${ED}/usr/lib" || die
	fi
}
