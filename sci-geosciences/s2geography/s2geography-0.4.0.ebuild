# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Geospatial primitives and algorithms on the sphere using s2geometry"
HOMEPAGE="https://github.com/paleolimbot/s2geography"
SRC_URI="https://github.com/paleolimbot/s2geography/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="
	sci-geosciences/s2geometry
	dev-cpp/abseil-cpp
	dev-libs/openssl:=
"
DEPEND="${RDEPEND}"
BDEPEND="test? ( dev-cpp/gtest )"

src_configure() {
	local mycmakeargs=(
		-DS2GEOGRAPHY_BUILD_TESTS=$(usex test)
		-DS2GEOGRAPHY_BUILD_EXAMPLES=OFF
		-DS2GEOGRAPHY_S2_SOURCE=SYSTEM
		-DBUILD_SHARED_LIBS=ON
	)
	cmake_src_configure
}
