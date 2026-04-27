# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Tiny eventing, crypto and networking for WebSockets"
HOMEPAGE="https://github.com/uNetworking/uSockets"
SRC_URI="https://github.com/uNetworking/uSockets/archive/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/uSockets-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

IUSE="static-libs"

RDEPEND="
	dev-libs/openssl:=
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
"

src_prepare() {
	cp "${FILESDIR}/CMakeLists.txt" "${S}/CMakeLists.txt" || die
	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=$(usex static-libs OFF ON)
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	if use static-libs; then
		# Already installed by cmake when BUILD_SHARED_LIBS=OFF
		:;
	fi
}
