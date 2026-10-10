# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="Ghidra decompiler and Sleigh disassembler integration for Rizin"
HOMEPAGE="https://github.com/rizinorg/rz-ghidra"
SRC_URI="https://github.com/rizinorg/rz-ghidra/releases/download/v${PV}/${PN}-src-v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}"

LICENSE="LGPL-3+"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cutter"

# rizin's plugin API is not stable across minor series; rz-ghidra v0.9.x pairs with rizin 0.9.x
RDEPEND="
	=dev-util/rizin-$(ver_cut 1-2)*:=
	dev-libs/pugixml
	virtual/zlib:=
	cutter? (
		dev-qt/qtbase:6[gui,widgets]
		dev-util/cutter
	)
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_configure() {
	append-flags "-mno-crc32"

	local mycmakeargs=(
		-DBUILD_CUTTER_PLUGIN=$(usex cutter)
		-DUSE_SYSTEM_PUGIXML=ON
		-DUSE_SYSTEM_ZLIB=ON
	)

	use cutter && mycmakeargs+=(
		-DCUTTER_INSTALL_PLUGDIR="${EPREFIX}/usr/share/rizin/cutter/plugins/native/"
	)

	cmake_src_configure
}
