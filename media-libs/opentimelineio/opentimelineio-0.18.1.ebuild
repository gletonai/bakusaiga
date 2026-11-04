# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit cmake python-single-r1

MY_PN="OpenTimelineIO"
RAPIDJSON_COMMIT="24b5e7a8b27f42fa16b96fc70aade9106cf7102f"

DESCRIPTION="Open Source API and interchange format for editorial timeline information"
HOMEPAGE="
	https://opentimeline.io
	https://github.com/AcademySoftwareFoundation/OpenTimelineIO
"

SRC_URI="
	https://github.com/AcademySoftwareFoundation/OpenTimelineIO/archive/refs/tags/v${PV}.tar.gz
		-> ${MY_PN}-${PV}.tar.gz
	https://github.com/Tencent/rapidjson/archive/${RAPIDJSON_COMMIT}.tar.gz
		-> rapidjson-${RAPIDJSON_COMMIT}.tar.gz
"
S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="Apache-2.0"
SLOT="0/0.18"
KEYWORDS="~amd64"
IUSE="python test"
RESTRICT="!test? ( test )"

REQUIRED_USE="
	python? ( ${PYTHON_REQUIRED_USE} )
"

RDEPEND="
	dev-libs/imath:=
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

	# Upstream installs the C++ libraries inside the Python package when the
	# bindings are built, where the dynamic linker does not look and C++
	# consumers such as kdenlive fail at runtime. Keep them in the libdir and
	# install only the extension modules into the package.
	sed -i \
		-e 's|"${OTIO_RESOLVED_PYTHON_INSTALL_DIR}/opentimelineio"|"${CMAKE_INSTALL_PREFIX}/lib"|' \
		-e 's|"${OTIO_PYTHON_INSTALL_DIR}/opentimelineio"|"${CMAKE_INSTALL_PREFIX}/lib"|' \
		CMakeLists.txt || die

	sed \
		-e "s|\(set(OTIO_RESOLVED_CXX_DYLIB_INSTALL_DIR \"\${CMAKE_INSTALL_PREFIX}/\)lib\")|\1$(get_libdir)\")|" \
		-i CMakeLists.txt || die

	sed \
		"s|share/opentime|$(get_libdir)/cmake/opentime|g" \
		-i src/opentime{,lineio}/CMakeLists.txt || die

	sed -i \
		-e 's|${OTIO_RESOLVED_CXX_DYLIB_INSTALL_DIR}|${OTIO_RESOLVED_PYTHON_INSTALL_DIR}/opentimelineio|g' \
		src/py-opentimelineio/opentime-bindings/CMakeLists.txt \
		src/py-opentimelineio/opentimelineio-bindings/CMakeLists.txt || die

	# 0.18.1 always builds the pybind11 submodule, which the release tarball
	# does not carry. Use the system copy, as newer releases can be told to.
	sed -i \
		-e 's|^set(DEPS_SUBMODULES pybind11)$|set(DEPS_SUBMODULES)|' \
		-e 's|add_subdirectory(pybind11)|# pybind11 is found at the top level|' \
		src/deps/CMakeLists.txt || die

	# find_package() has to run above both bindings directories for its
	# imported targets to be visible in them.
	sed -i '1i find_package(pybind11 REQUIRED)' \
		src/py-opentimelineio/CMakeLists.txt || die

	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_TESTING="$(usex test)"
		-DOTIO_AUTOMATIC_SUBMODULES="no"

		-DOTIO_FIND_IMATH="yes"
		-DOTIO_FIND_RAPIDJSON="no"
		-DOTIO_SHARED_LIBS="yes"

		-DOTIO_CXX_COVERAGE="no"
		-DOTIO_CXX_EXAMPLES="no"
		-DOTIO_CXX_INSTALL="yes"
		-DOTIO_DEPENDENCIES_INSTALL="no"

		-DOTIO_PYTHON_INSTALL="$(usex python)"
		-DOTIO_INSTALL_COMMANDLINE_TOOLS="no"
	)

	if use python; then
		local sitedir
		sitedir="$("${PYTHON}" -c 'import sysconfig; print(sysconfig.get_path("purelib"))')" || die
		sitedir="${sitedir#"${EPREFIX}/usr/"}"
		mycmakeargs+=(
			-DPython_EXECUTABLE="${PYTHON}"
			-DOTIO_PYTHON_INSTALL_DIR="${sitedir}"
		)
	fi

	cmake_src_configure
}
