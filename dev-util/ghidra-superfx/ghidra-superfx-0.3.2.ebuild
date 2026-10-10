# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Ghidra SLEIGH processor module for the Nintendo SuperFX (GSU) co-processor"
HOMEPAGE="https://github.com/ChekeEdd/ghidra-superfx"
SRC_URI="https://github.com/ChekeEdd/ghidra-superfx/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

# A processor module is data plus a compiled SLEIGH spec; it needs a Ghidra install to
# load, and the shipped superfx.sla is already forward-compatible with 12.1.
RDEPEND="
	~dev-util/ghidra-12.1.4
"

src_prepare() {
	default
	# Upstream ships the version literally so it can be edited by hand, and Ghidra only
	# loads the extension when it matches the installed version.
	sed -i "s/^version=.*/version=12.1.4/" extension.properties || die
}

src_install() {
	insinto /usr/share/ghidra/Ghidra/Extensions/ghidra-superfx
	doins -r extension.properties Module.manifest data LICENSE
}
