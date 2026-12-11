# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit cmake python-single-r1

DESCRIPTION="Library for building playback and review tools for VFX and animation"
HOMEPAGE="https://github.com/grizzlypeak3d/tlRender"
SRC_URI="https://github.com/grizzlypeak3d/tlRender/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/tlRender-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

IUSE="
	+opencolorio
	+openexr
	+ffmpeg
	+openimageio
	+svg
	openusd
	python
	+programs
	tests
"

REQUIRED_USE="
	python? ( ${PYTHON_REQUIRED_USE} )
"

RDEPEND="
	dev-libs/imath:=
	dev-cpp/nlohmann_json
	virtual/zlib
	sys-libs/minizip-ng:=
	>=media-libs/opentimelineio-0.18.1-r1:=[python=]
	>=media-libs/feather-tk-0.20
	opencolorio? ( media-libs/opencolorio:= )
	openexr? ( media-libs/openexr:0= )
	ffmpeg? ( media-video/ffmpeg dev-cpp/subprocess-h )
	openimageio? ( media-libs/openimageio:= )
	svg? ( media-libs/lunasvg )
	openusd? ( media-libs/openusd )
	python? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep '>=dev-python/nanobind-3.0.1[${PYTHON_USEDEP}]')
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
		# minizip-ng >=4.2 links these names from its own CMakeLists.
		if(NOT TARGET zstd::libzstd_shared)
			add_library(zstd::libzstd_shared SHARED IMPORTED)
			set_target_properties(zstd::libzstd_shared PROPERTIES
				IMPORTED_LOCATION "/usr/$(get_libdir)/libzstd.so"
				INTERFACE_INCLUDE_DIRECTORIES "/usr/include"
			)
		endif()
		if(NOT TARGET zstd::libzstd_static AND EXISTS "/usr/$(get_libdir)/libzstd.a")
			add_library(zstd::libzstd_static STATIC IMPORTED)
			set_target_properties(zstd::libzstd_static PROPERTIES
				IMPORTED_LOCATION "/usr/$(get_libdir)/libzstd.a"
				INTERFACE_INCLUDE_DIRECTORIES "/usr/include"
			)
		endif()
		set(zstd_FOUND TRUE)
	EOF

	# tlIO links against USD libraries but misses usdUtils which
	# provides UsdUtilsGetPrimaryCameraName.
	if use openusd; then
		sed -i \
			-e 's|usdAppUtils hd)|usdAppUtils hd usdUtils)|' \
			"${S}/lib/tlRender/IO/CMakeLists.txt" || die
	fi

	# tlrender hardcodes "lib" as the library install directory in
	# all CMakeLists.txt files, ignoring CMAKE_INSTALL_LIBDIR.
	# Some use quotes (DESTINATION "lib/...) and some don't.
	find "${S}" -name "CMakeLists.txt" -exec \
		sed -i \
			-e 's|DESTINATION lib|DESTINATION ${CMAKE_INSTALL_LIBDIR}|g' \
			-e 's|DESTINATION "lib|DESTINATION "${CMAKE_INSTALL_LIBDIR}|g' \
			{} + || die
}

src_configure() {
	local mycmakeargs=(
		-DTLRENDER_FTK_PACKAGE=ON
		-DTLRENDER_OCIO=$(usex opencolorio ON OFF)
		-DTLRENDER_EXR=$(usex openexr ON OFF)
		-DTLRENDER_FFMPEG=$(usex ffmpeg ON OFF)
		-DTLRENDER_FFMPEG_PLUGIN=$(usex ffmpeg ON OFF)
		-DTLRENDER_OIIO=$(usex openimageio ON OFF)
		-DTLRENDER_SVG=$(usex svg ON OFF)
		-DTLRENDER_USD=$(usex openusd ON OFF)
		-DTLRENDER_PYTHON=$(usex python ON OFF)
		-DTLRENDER_PROGRAMS=$(usex programs ON OFF)
		-DTLRENDER_TESTS=$(usex tests ON OFF)
		-DTLRENDER_EXAMPLES=$(usex tests ON OFF)
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
		-DZLIBNG_DIR="${BUILD_DIR}/cmake"
		-Dzstd_DIR="${BUILD_DIR}/cmake"
	)

	if use python; then
		# nanobind ships its CMake config inside the Python site-packages
		# rather than a standard cmake location; point find_package() at it.
		local nanobind_dir sitedir
		nanobind_dir="$("${PYTHON}" -c 'import nanobind; print(nanobind.cmake_dir())')" || die
		sitedir="$("${PYTHON}" -c 'import sysconfig; print(sysconfig.get_path("purelib"))')" || die
		sitedir="${sitedir#"${EPREFIX}/usr/"}"
		mycmakeargs+=(
			-DPython3_EXECUTABLE="${PYTHON}"
			-Dnanobind_DIR="${nanobind_dir}"
			-DTLRENDER_PYTHON_INSTALL_DIR="${sitedir}/tlrender"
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
		# minizip-ng >=4.2 links these names from its own CMakeLists,
		# so a stub with only zstd::libzstd breaks its configure.
		if(NOT TARGET zstd::libzstd_shared)
			add_library(zstd::libzstd_shared SHARED IMPORTED)
			set_target_properties(zstd::libzstd_shared PROPERTIES
				IMPORTED_LOCATION "/usr/$(get_libdir)/libzstd.so"
				INTERFACE_INCLUDE_DIRECTORIES "/usr/include"
			)
		endif()
		if(NOT TARGET zstd::libzstd_static AND EXISTS "/usr/$(get_libdir)/libzstd.a")
			add_library(zstd::libzstd_static STATIC IMPORTED)
			set_target_properties(zstd::libzstd_static PROPERTIES
				IMPORTED_LOCATION "/usr/$(get_libdir)/libzstd.a"
				INTERFACE_INCLUDE_DIRECTORIES "/usr/include"
			)
		endif()
		set(zstd_FOUND TRUE)
	EOF

	# Safety net: if any CMakeLists.txt was missed and still hardcodes
	# lib/, move only stray libraries to the multilib path; leave Python
	# modules and other non-library files (site-packages, pkgconfig) alone.
	local libdir_target="${ED}/usr/$(get_libdir)"
	if [[ -d "${ED}/usr/lib" && "${ED}/usr/lib" != "${libdir_target}" ]]; then
		local f rel
		while IFS= read -r -d '' f; do
			rel="${f#"${ED}/usr/lib/"}"
			mkdir -p "$(dirname "${libdir_target}/${rel}")" || die
			mv "${f}" "${libdir_target}/${rel}" || die
		done < <(find "${ED}/usr/lib" -type f \
			\( -name '*.so' -o -name '*.so.*' -o -name '*.a' \) \
			! -path '*/site-packages/*' -print0)
		find "${ED}/usr/lib" -type d -empty -delete 2>/dev/null || true
	fi
}
