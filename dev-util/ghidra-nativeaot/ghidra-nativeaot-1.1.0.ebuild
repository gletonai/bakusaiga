# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"

inherit ghidra-extension

DESCRIPTION="Ghidra analyzers for binaries compiled with .NET NativeAOT"
HOMEPAGE="https://github.com/Washi1337/ghidra-nativeaot"
SRC_URI="https://github.com/Washi1337/ghidra-nativeaot/archive/refs/tags/v1.1.0.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/ghidra-nativeaot-1.1.0"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
