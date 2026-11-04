# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the TOSL-1.0 License (Tomorrow Open Source Technology License 1.0)

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit cmake python-single-r1

DESCRIPTION="Pixar's Universal Scene Description system for authoring and streaming scenes"
HOMEPAGE="https://openusd.org https://github.com/PixarAnimationStudios/OpenUSD"
SRC_URI="https://github.com/PixarAnimationStudios/OpenUSD/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/OpenUSD-${PV}"

LICENSE="TOSL-1.0"
SLOT="0"
KEYWORDS="~amd64"

IUSE="
	imaging
	+python
	tools
	+validation
	+usdview
	opencolorio
	openimageio
	embree
	openvdb
	ptex
	test
"

REQUIRED_USE="
	python? ( ${PYTHON_REQUIRED_USE} )
	usdview? ( python )
"

# Notes on required deps:
# - OpenSubdiv and X11 are required unconditionally when imaging=ON
#   (upstream CMake calls find_package(OpenSubdiv) / find_package(X11)
#    outside any option guards)
# - Imath is required when openimageio or openvdb is enabled
# - Boost is required when openvdb is enabled
RDEPEND="
	dev-cpp/tbb:=
	virtual/zlib
	dev-libs/imath:=
	python? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep 'dev-python/jinja2[${PYTHON_USEDEP}]')
	)
	imaging? (
		media-libs/libglvnd
		media-libs/opensubdiv
		x11-libs/libX11
		ptex? ( media-libs/ptex )
		opencolorio? ( media-libs/opencolorio )
		openimageio? ( media-libs/openimageio )
		embree? ( media-libs/embree )
		openvdb? (
			media-gfx/openvdb
			dev-libs/boost
		)
	)
	usdview? (
		$(python_gen_cond_dep '
			dev-python/pyside[${PYTHON_USEDEP}]
			dev-python/pyopengl[${PYTHON_USEDEP}]
		')
	)
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
	virtual/pkgconfig
"

RESTRICT="!test? ( test )"

src_prepare() {
	cmake_src_prepare

	# Fix string(REPLACE) in boost/python CMakeLists.txt: unquoted
	# multi-line args fail when CMAKE_CXX_FLAGS_<config> is empty.
	local sedscript='/^    string(REPLACE$/,/^    )$/c\'
	sedscript+='    string(REPLACE "${ndebug_flag}" "" CMAKE_CXX_FLAGS_${config} "${CMAKE_CXX_FLAGS_${config}}")'
	sed -i "${sedscript}" "${S}/pxr/external/boost/python/CMakeLists.txt" || die

	# pxrConfig.cmake.in hardcodes Python3_EXECUTABLE/Library/IncludeDir
	# from the build environment. Downstream packages inherit this stale
	# temp path and fail cmake. Strip the set() calls so
	# find_dependency(Python3) discovers the system python.
	sed -i \
		-e '/set(Python3_EXECUTABLE/d' \
		-e '/set(Python3_LIBRARY/d' \
		-e '/set(Python3_INCLUDE_DIR/d' \
		"${S}/pxr/pxrConfig.cmake.in" || die

	# pxrConfig.cmake.in pins the exact Python version used at build time.
	# A patch-level update (e.g. 3.14.7 -> 3.14.10) is ABI compatible but
	# then breaks every downstream cmake configure. Pin only major.minor.
	sed -i \
		-e 's|"@Python3_VERSION@" EXACT|"@Python3_VERSION_MAJOR@.@Python3_VERSION_MINOR@" EXACT|' \
		"${S}/pxr/pxrConfig.cmake.in" || die

	# OpenUSD hardcodes "lib" as the library install directory in its
	# cmake macros, ignoring CMAKE_INSTALL_LIBDIR. Patch them so
	# pxrTargets.cmake is generated with correct lib64/ paths from the
	# start instead of requiring post-install sed.
	sed -i \
		-e 's|_get_install_dir("lib" libInstallPrefix)|_get_install_dir("${CMAKE_INSTALL_LIBDIR}" libInstallPrefix)|g' \
		"${S}/cmake/macros/Public.cmake" \
		"${S}/cmake/macros/Private.cmake" || die

	# Plugin metadata is installed to a hardcoded lib/usd path.
	sed -i \
		-e 's|DESTINATION lib/usd|DESTINATION ${CMAKE_INSTALL_LIBDIR}/usd|g' \
		"${S}/cmake/macros/Public.cmake" || die
}

pkg_setup() {
	use python && python-single-r1_pkg_setup
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
		-DPXR_BUILD_MONOLITHIC=OFF
		-DPXR_ENABLE_PYTHON_SUPPORT=$(usex python ON OFF)
		-DPXR_BUILD_IMAGING=$(usex imaging ON OFF)
		-DPXR_BUILD_USD_TOOLS=$(usex tools ON OFF)
		-DPXR_BUILD_USD_VALIDATION=$(usex validation ON OFF)
		-DPXR_BUILD_USDVIEW=$(usex usdview ON OFF)
		-DPXR_BUILD_TESTS=$(usex test ON OFF)
		-DPXR_BUILD_EXAMPLES=OFF
		-DPXR_BUILD_TUTORIALS=OFF
		-DPXR_BUILD_OPENIMAGEIO_PLUGIN=$(usex openimageio ON OFF)
		-DPXR_BUILD_OPENCOLORIO_PLUGIN=$(usex opencolorio ON OFF)
		-DPXR_BUILD_EMBREE_PLUGIN=$(usex embree ON OFF)
		-DPXR_BUILD_ALEMBIC_PLUGIN=OFF
		-DPXR_BUILD_DRACO_PLUGIN=OFF
		-DPXR_ENABLE_OPENVDB_SUPPORT=$(usex openvdb ON OFF)
		-DPXR_ENABLE_MATERIALX_SUPPORT=OFF
		-DPXR_ENABLE_PTEX_SUPPORT=$(usex ptex ON OFF)
	)

	cmake_src_configure
}

src_install() {
	cmake_src_install

	# Upstream installs pxrConfig.cmake to the install prefix root,
	# cmake targets to /usr/cmake, and plugins to /usr/plugin.
	# Move everything to the standard Gentoo locations.

	# pxrConfig.cmake at /usr/pxrConfig.cmake (CMAKE_INSTALL_PREFIX=/usr)
	if [[ -f "${ED}/usr/pxrConfig.cmake" ]]; then
		mkdir -p "${ED}/usr/share/cmake/pxr" || die
		mv "${ED}/usr/pxrConfig.cmake" "${ED}/usr/share/cmake/pxr/pxrConfig.cmake" || die
	fi

	# cmake/ dir at /usr/cmake (pxrTargets.cmake etc.)
	if [[ -d "${ED}/usr/cmake" ]]; then
		mkdir -p "${ED}/usr/share/cmake/pxr/cmake" || die
		mv "${ED}/usr/cmake/"* "${ED}/usr/share/cmake/pxr/cmake/" || die
		rmdir "${ED}/usr/cmake" || die
	fi

	# /usr/plugin -> /usr/$(get_libdir)/usd (common convention)
	if [[ -d "${ED}/usr/plugin" ]]; then
		mkdir -p "${ED}/usr/$(get_libdir)/usd" || die
		mv "${ED}/usr/plugin/"* "${ED}/usr/$(get_libdir)/usd/" || die
		rmdir "${ED}/usr/plugin" || die
	fi

	# OpenUSD cmake scripts install some files (e.g. Python modules)
	# to lib/ even with CMAKE_INSTALL_LIBDIR=lib64. Move everything
	# to the correct multilib path.
	local libdir_target="${ED}/usr/$(get_libdir)"
	if [[ -d "${ED}/usr/lib" && "${ED}/usr/lib" != "${libdir_target}" ]]; then
		mkdir -p "${libdir_target}" || die
		cp -a "${ED}/usr/lib/." "${libdir_target}/" || die
		rm -rf "${ED}/usr/lib" || die
	fi

	# Patch pxrConfig.cmake to fix paths after relocation.
	# PXR_CMAKE_DIR is computed from CMAKE_CURRENT_LIST_FILE, so after
	# moving from /usr/pxrConfig.cmake to /usr/share/cmake/pxr/pxrConfig.cmake
	# the relative paths break. Fix them here.
	if [[ -f "${ED}/usr/share/cmake/pxr/pxrConfig.cmake" ]]; then
		# Targets were moved into cmake/ subdirectory, so keep the
		# original include("${PXR_CMAKE_DIR}/cmake/pxrTargets.cmake") path.
		# PXR_INCLUDE_DIRS must point to /usr/include instead of
		# /usr/share/cmake/pxr/include.
		sed -i \
			-e 's|set(PXR_INCLUDE_DIRS "${PXR_CMAKE_DIR}/include")|set(PXR_INCLUDE_DIRS "/usr/include")|' \
			"${ED}/usr/share/cmake/pxr/pxrConfig.cmake" || die

		# When ptex support is built, hdSt's INTERFACE_LINK_LIBRARIES
		# references Ptex::Ptex_dynamic. Ensure downstream packages
		# find Ptex before pxrTargets.cmake is included.
		if use ptex; then
			sed -i \
				-e '/include("${PXR_CMAKE_DIR}\/cmake\/pxrTargets.cmake")/i \    find_dependency(Ptex)' \
				"${ED}/usr/share/cmake/pxr/pxrConfig.cmake" || die
		fi
	fi

	# pxrTargets.cmake computes _IMPORT_PREFIX relative to its own
	# location. After relocation from /usr/cmake/ to
	# /usr/share/cmake/pxr/cmake/, _IMPORT_PREFIX becomes
	# /usr/share/cmake/pxr instead of /usr. Fix it so imported
	# library paths resolve correctly.
	if [[ -f "${ED}/usr/share/cmake/pxr/cmake/pxrTargets.cmake" ]]; then
		sed -i \
			-e '/get_filename_component(_IMPORT_PREFIX/d' \
			-e '1a set(_IMPORT_PREFIX "/usr")' \
			"${ED}/usr/share/cmake/pxr/cmake/pxrTargets.cmake" || die
	fi
}
