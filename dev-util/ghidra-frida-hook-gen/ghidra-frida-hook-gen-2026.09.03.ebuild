# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"

inherit ghidra-extension

DESCRIPTION="Ghidra extension generating Frida hook code from the GUI"
HOMEPAGE="https://github.com/CENSUS/ghidra-frida-hook-gen"
SRC_URI="https://github.com/CENSUS/ghidra-frida-hook-gen/archive/refs/tags/v2026.09.03.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/ghidra-frida-hook-gen-2026.09.03"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="~amd64"
