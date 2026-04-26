# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the TOSL-1.0 License (Tomorrow Open Source Technology License 1.0)

EAPI=8

PYTHON_COMPAT=( python3_{11..13} )

inherit cmake python-single-r1

DESCRIPTION="Pixar's Universal Scene Description (USD) — efficient, scalable system for authoring, reading, and streaming time-sampled scene description"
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
	opensubdiv
	ptex
	test
"

REQUIRED_USE="
	python? ( ${PYTHON_REQUIRED_USE} )
	usdview? ( python )
"

RDEPEND="
	dev-cpp/tbb:=
	sys-libs/zlib
	python? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep 'dev-python/jinja2[${PYTHON_USEDEP}]')
	)
	imaging? (
		media-libs/libglvnd
		opensubdiv? ( media-libs/opensubdiv )
		ptex? ( media-libs/ptex )
		opencolorio? ( media-libs/opencolorio )
		openimageio? ( media-libs/openimageio )
		embree? ( media-libs/embree )
		openvdb? ( media-gfx/openvdb )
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

pkg_setup() {
	use python && python-single-r1_pkg_setup
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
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

	# The pxrConfig.cmake is installed to the install prefix root by upstream.
	# Move it to the standard cmake location.
	if [[ -f "${ED}/pxrConfig.cmake" ]]; then
		mkdir -p "${ED}/usr/share/cmake/pxr" || die
		mv "${ED}/pxrConfig.cmake" "${ED}/usr/share/cmake/pxr/" || die
	fi

	# The pxrTargets.cmake export is installed to cmake/ by upstream.
	# Move it to standard location as well.
	if [[ -d "${ED}/cmake" ]]; then
		mkdir -p "${ED}/usr/share/cmake/pxr" || die
		mv "${ED}/cmake/"* "${ED}/usr/share/cmake/pxr/" || die
		rmdir "${ED}/cmake" || die
	fi
}
