# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"

inherit ghidra-extension

DESCRIPTION="Loader for Linear Executable (LE/LX) files: OS/2 LX, DOS/4 LE, DOS/16 LE, VxD"
HOMEPAGE="https://github.com/yetmorecode/ghidra-lx-loader"
SRC_URI="https://github.com/yetmorecode/ghidra-lx-loader/archive/refs/tags/v12.0.1.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/ghidra-lx-loader-12.0.1"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
