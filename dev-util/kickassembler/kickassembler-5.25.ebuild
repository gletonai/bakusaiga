# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit java-pkg-2

DESCRIPTION="Advanced MOS 65xx assembler with JavaScript-like scripting"
HOMEPAGE="https://www.theweb.dk/KickAssembler/"
# Upstream distributes a single unversioned ZIP; fetched as versioned.
SRC_URI="https://www.theweb.dk/KickAssembler/KickAssembler.zip -> ${P}.zip"

S="${WORKDIR}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
IUSE="doc examples"

RDEPEND="
	>=virtual/jre-1.8:*
"

BDEPEND="app-arch/unzip"

src_unpack() {
	unpack ${P}.zip
}

src_compile() {
	:
}

src_install() {
	java-pkg_dojar KickAss.jar
	java-pkg_dolauncher kickassembler --jar KickAss.jar

	if use doc; then
		dodoc KickAssembler.pdf
	fi

	if use examples; then
		insinto /usr/share/${PN}/examples
		doins -r Examples/*
	fi
}
