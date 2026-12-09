# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop

DESCRIPTION="A hard-vacuum sandbox"
HOMEPAGE="https://github.com/gletonai/gravbattle"
# The upstream repository is private. Release archives are published in the
# public gletonai/distfiles repository, one tag per version.
SRC_URI="https://github.com/gletonai/distfiles/releases/download/${P}/${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-libs/jolt-5.7.0[double-precision]
	>=media-libs/libsdl3-3.2.0
	media-libs/vulkan-loader
"
DEPEND="${RDEPEND}
	dev-util/vulkan-headers
	media-libs/glm
"
BDEPEND="
	media-libs/shaderc
	virtual/pkgconfig
"

src_configure() {
	# Never let CMake fall back to FetchContent: Portage builds have no
	# network access, and the dependency above guarantees a system Jolt.
	local mycmakeargs=(
		-DGRAVBATTLE_USE_SYSTEM_JOLT=ON
	)

	cmake_src_configure
}

src_test() {
	cmake_src_test
}

src_install() {
	# Upstream ships no install target: the SPIR-V shaders and generated
	# tables are embedded into the executable at build time.
	dobin "${BUILD_DIR}/gravbattle"

	dodoc README.md NOTICE

	make_desktop_entry gravbattle "gravbattle" applications-games "Game;Simulation;"
}
