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

# rizin's plugin API is not stable across minor series, and cutter is coupled to it the
# same way: rz-ghidra v0.9.x pairs with rizin 0.9.x, and its Cutter plugin only builds
# against the matching cutter. ::gentoo's stable cutter 2.4.1 declares
# >=dev-util/rizin-0.8.1:= with no upper bound and so fails to compile against the rizin
# pinned here, so require 2.5, the first version to ask for 0.9. USE=cutter therefore
# needs cutter-2.5.0 unmasked in package.accept_keywords.
RDEPEND="
	=dev-util/rizin-$(ver_cut 1-2)*:=
	dev-libs/pugixml
	virtual/zlib:=
	cutter? (
		dev-qt/qtbase:6[gui,widgets]
		>=dev-util/cutter-2.5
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
