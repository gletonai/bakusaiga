# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"
GHIDRA_EXT_USE="bsim"

inherit ghidra-extension

DESCRIPTION="Ghidra extension for analysing Golang binaries"
HOMEPAGE="https://github.com/mooncat-greenpy/Ghidra_GolangAnalyzerExtension"
SRC_URI="https://github.com/mooncat-greenpy/Ghidra_GolangAnalyzerExtension/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/Ghidra_GolangAnalyzerExtension-1.4.0/GolangAnalyzerExtension"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
