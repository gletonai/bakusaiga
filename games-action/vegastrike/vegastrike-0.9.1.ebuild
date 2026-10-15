# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12,13,14} )

inherit cmake python-single-r1

# RelWithDebInfo (the cmake.eclass default) makes upstream append -Og -g3,
# silently overriding the user's -O2; Release gives the intended -O3 build.
CMAKE_BUILD_TYPE="Release"

DESCRIPTION="Vega Strike: open-source 3D space flight simulator (engine)"
HOMEPAGE="https://www.vega-strike.org/"
SRC_URI="https://github.com/vegastrike/Vega-Strike-Engine-Source/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/Vega-Strike-Engine-Source-${PV}"
CMAKE_USE_DIR="${S}/engine"

PATCHES=(
	"${FILESDIR}/${P}-aligned-cstdint.patch"
	"${FILESDIR}/${P}-boost-no-system.patch"
	"${FILESDIR}/${P}-window-icon.patch"
)

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	dev-libs/boost[python]
	dev-libs/expat
	games-action/vegastrike-data-vsutcs
	media-libs/freeglut
	media-libs/libjpeg-turbo
	media-libs/libpng
	media-libs/libvorbis
	media-libs/openal
	virtual/zlib
	virtual/opengl
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_configure() {
	export SHORT_SHA="${PV}"
	# cmake.eclass sets BUILD_SHARED_LIBS=ON, which turns the internal
	# vegastrike-engine_com / vegastrike-OPcollide convenience libraries into
	# shared libs; upstream's -fvisibility=hidden then hides their symbols and
	# the final vegastrike-engine link fails. Upstream expects them static.
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=OFF
		-DDATADIR="${EPREFIX}/usr/share/vegastrike"
		-DPython3_EXECUTABLE="${PYTHON}"
		-DINSTALL_GTEST=OFF
		-DUSE_GTEST=OFF
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install

	# Window icon referenced by the window-icon patch; the .desktop launcher and
	# .png icon are installed by vegastrike-data-vsutcs (upstream Assets-Production).
	insinto /usr/share/pixmaps
	doins "${FILESDIR}/${PN}.bmp"
}
