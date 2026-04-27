# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

PYTHON_COMPAT=( python3_{11..13} )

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
	media-libs/feather-tk[sdl2?,sdl3?]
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
			-DPython3_EXECUTABLE="$(python_get_interpreter)"
		)
	fi

	cmake_src_configure
}
