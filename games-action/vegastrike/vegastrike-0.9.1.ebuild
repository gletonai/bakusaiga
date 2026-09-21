# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12,13} )

inherit cmake python-single-r1

DESCRIPTION="Vega Strike: open-source 3D space flight simulator (engine)"
HOMEPAGE="https://www.vega-strike.org/"
SRC_URI="https://github.com/vegastrike/Vega-Strike-Engine-Source/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/Vega-Strike-Engine-Source-${PV}"
CMAKE_USE_DIR="${S}/engine"

PATCHES=(
	"${FILESDIR}/${P}-boost-no-system.patch"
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
	sys-libs/zlib
	virtual/opengl
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

pkg_setup() {
	python-single-r1_pkg_setup
}

src_configure() {
	export SHORT_SHA="${PV}"
	local mycmakeargs=(
		-DDATADIR="${EPREFIX}/usr/share/vegastrike"
		-DPython3_EXECUTABLE="${PYTHON}"
		-DINSTALL_GTEST=OFF
		-DUSE_GTEST=OFF
	)
	cmake_src_configure
}
