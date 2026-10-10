# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 pypi

DESCRIPTION="Symbol recovery for Unity IL2CPP binaries, driven through headless Ghidra"
HOMEPAGE="https://github.com/TeamRocketIst/il2cpp-ghidrah https://pypi.org/project/il2cpp-ghidrah/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RDEPEND=">=dev-util/ghidra-12.0"

pkg_postinst() {
	elog "il2cpp-ghidrah drives Ghidra headless and needs two things this overlay does"
	elog "not provide: the TurboHeader Ghidra extension (>= 1.3.9) installed under"
	elog "Ghidra/Extensions, and Il2CppDumper and Cpp2IL available on PATH."
}
