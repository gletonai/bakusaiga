# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the MIT License

EAPI=8

inherit cmake

DESCRIPTION="Tiny 2D vector graphics library in C"
HOMEPAGE="https://github.com/sammycage/plutovg"
SRC_URI="https://github.com/sammycage/plutovg/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	dev-build/cmake
"

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
	)
	cmake_src_configure
}
