# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.2"

inherit ghidra-extension

DESCRIPTION="Loader for Linear Executable (LE/LX) files: OS/2 LX, DOS/4 LE, DOS/16 LE, VxD"
HOMEPAGE="https://github.com/yetmorecode/ghidra-lx-loader"
SRC_URI="https://github.com/yetmorecode/ghidra-lx-loader/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/ghidra-lx-loader-12.0.1"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

# Ghidra 12.2 removed ghidra.app.util.bin.format.Writeable; the loader's
# DOSHeader still implements it for writing a header back to disk.
PATCHES=(
	"${FILESDIR}/ghidra-lx-loader-12.0.1-ghidra-12.2-no-writeable.patch"
)
