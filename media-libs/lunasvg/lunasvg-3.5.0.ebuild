# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the MIT License

EAPI=8

inherit cmake

DESCRIPTION="SVG rendering and manipulation library in C++"
HOMEPAGE="https://github.com/sammycage/lunasvg"
SRC_URI="https://github.com/sammycage/lunasvg/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

IUSE="+examples"

RDEPEND="
	>=media-libs/plutovg-1.3.0
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
"

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
		-DLUNASVG_BUILD_EXAMPLES=$(usex examples ON OFF)
		-DUSE_SYSTEM_PLUTOVG=ON
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install

	if ! use examples; then
		rm -rf "${D}"/usr/share/doc/${PF}/examples 2>/dev/null || true
	fi
}
