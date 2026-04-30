# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop

# Upstream has no releases; using latest master snapshot.
COMMIT="b1c4651bf857458fd4fb163a9237d1dc47617d9f"

DESCRIPTION="Native Linux companion app for the Commodore 64 Ultimate device"
HOMEPAGE="https://github.com/nicklargent/c64-ultimate-toolbox-linux"
SRC_URI="https://github.com/nicklargent/c64-ultimate-toolbox-linux/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/c64-ultimate-toolbox-linux-${COMMIT}"

# Original macOS app is MPL-2.0; this Linux port currently lacks a LICENSE
# file in the repository but is a direct derivative.
LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-qt/qtbase:6[gui,network,opengl,widgets]
	dev-qt/qtmultimedia:6
	virtual/opengl
"
DEPEND="${RDEPEND}"

src_install() {
	# Upstream CMakeLists.txt does not define an install target.
	dobin "${BUILD_DIR}/c64-ultimate-toolbox"

	newicon -s 256 "${FILESDIR}/c64-ultimate-toolbox.png" "c64-ultimate-toolbox.png"
	make_desktop_entry c64-ultimate-toolbox "C64 Ultimate Toolbox" c64-ultimate-toolbox "Game;Emulator;"
}
