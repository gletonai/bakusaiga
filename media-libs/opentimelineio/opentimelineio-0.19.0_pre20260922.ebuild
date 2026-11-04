# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit cmake python-single-r1

MY_PN="OpenTimelineIO"
OTIO_COMMIT="64bb3cd3d2d1179edbbdbea810c8d96c3a5415dc"
RAPIDJSON_COMMIT="24b5e7a8b27f42fa16b96fc70aade9106cf7102f"

DESCRIPTION="Open Source API and interchange format for editorial timeline information"
HOMEPAGE="
	https://opentimeline.io
	https://github.com/AcademySoftwareFoundation/OpenTimelineIO
"

SRC_URI="
	https://github.com/AcademySoftwareFoundation/OpenTimelineIO/archive/${OTIO_COMMIT}.tar.gz
		-> ${MY_PN}-${OTIO_COMMIT}.tar.gz
	https://github.com/Tencent/rapidjson/archive/${RAPIDJSON_COMMIT}.tar.gz
		-> rapidjson-${RAPIDJSON_COMMIT}.tar.gz
"
S="${WORKDIR}/${MY_PN}-${OTIO_COMMIT}"

LICENSE="Apache-2.0"
SLOT="0/0.19"
KEYWORDS="~amd64"
IUSE="python test"
RESTRICT="!test? ( test )"

REQUIRED_USE="
	python? ( ${PYTHON_REQUIRED_USE} )
"

RDEPEND="
	dev-libs/imath:=
	sys-libs/minizip-ng:=
	python? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep 'dev-python/pybind11[${PYTHON_USEDEP}]')
	)
"
DEPEND="${RDEPEND}"

DOCS=(
	README.md
)

pkg_setup() {
	use python && python-single-r1_pkg_setup
}

src_prepare() {
	mv -T "${WORKDIR}/rapidjson-${RAPIDJSON_COMMIT}" "src/deps/rapidjson" || die

	sed \
		-e "s|\(set(OTIO_RESOLVED_CXX_DYLIB_INSTALL_DIR \"\${CMAKE_INSTALL_PREFIX}/\)lib\")|\1$(get_libdir)\")|" \
		-i CMakeLists.txt || die

	# ::gentoo's minizip-ng exports MINIZIP::minizip-ng, but OTIO links
	# MINIZIP::minizip. Alias the target so either spelling resolves.
	sed -i \
		-e '/find_package(minizip-ng REQUIRED)/a\    if(TARGET MINIZIP::minizip-ng AND NOT TARGET MINIZIP::minizip)\n        add_library(MINIZIP::minizip ALIAS MINIZIP::minizip-ng)\n    endif()' \
		CMakeLists.txt || die

	# minizip-ng's cmake config calls find_dependency() for ZLIBNG and
	# zstd, which don't provide cmake config files under those names.
	# Create compat wrappers (same as media-libs/tlrender).
	local libdir="/usr/$(get_libdir)/cmake"
	mkdir -p "${WORKDIR}/cmake" || die
	cat <<-EOF > "${WORKDIR}/cmake/ZLIBNGConfig.cmake" || die
		include("${libdir}/zlib-ng/zlib-ng-config.cmake")
	EOF
	cat <<-EOF > "${WORKDIR}/cmake/zstdConfig.cmake" || die
		if(NOT TARGET zstd::libzstd)
			add_library(zstd::libzstd SHARED IMPORTED)
			set_target_properties(zstd::libzstd PROPERTIES
				IMPORTED_LOCATION "/usr/$(get_libdir)/libzstd.so"
				INTERFACE_INCLUDE_DIRECTORIES "/usr/include"
			)
		endif()
		set(zstd_FOUND TRUE)
	EOF

	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_TESTING="$(usex test)"
		-DOTIO_AUTOMATIC_SUBMODULES="no"

		-DOTIO_FIND_IMATH="yes"
		-DOTIO_FIND_RAPIDJSON="no"
		-DOTIO_FIND_MINIZIP_NG="yes"
		-DOTIO_FIND_PYBIND11="$(usex python yes no)"
		-DOTIO_SHARED_LIBS="yes"

		-DOTIO_CXX_COVERAGE="no"
		-DOTIO_CXX_EXAMPLES="no"
		-DOTIO_CXX_INSTALL="yes"
		-DOTIO_DEPENDENCIES_INSTALL="no"

		-DOTIO_PYTHON_INSTALL="$(usex python)"
		-DOTIO_INSTALL_COMMANDLINE_TOOLS="no"

		-DZLIBNG_DIR="${WORKDIR}/cmake"
		-Dzstd_DIR="${WORKDIR}/cmake"
	)

	if use python; then
		local sitedir
		sitedir="$("${PYTHON}" -c 'import sysconfig; print(sysconfig.get_path("purelib"))')" || die
		sitedir="${sitedir#"${EPREFIX}/usr/"}"
		mycmakeargs+=(
			-DPython3_EXECUTABLE="${PYTHON}"
			-DOTIO_PYTHON_INSTALL_DIR="${sitedir}"
		)
	fi

	cmake_src_configure
}
