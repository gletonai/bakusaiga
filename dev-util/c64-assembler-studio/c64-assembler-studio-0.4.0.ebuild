# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop

DESCRIPTION="Cross-platform IDE for C64 assembler with Kick Assembler"
HOMEPAGE="https://github.com/MihaMarkic/C64-Assembler-Studio"
SRC_URI="https://github.com/MihaMarkic/C64-Assembler-Studio/releases/download/${PV}/C64AssemblerStudio_selfcontained_${PV//./_}_linux_x64.zip -> ${P}.zip"

S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=virtual/jre-1.8:*"
BDEPEND="app-arch/unzip"

# The bundled .NET tracing provider links the legacy liblttng-ust.so.0
# soname (renamed to .so.1 in lttng-ust>=2.13); it is dlopen'd only for
# diagnostics tracing, so exclude it from the soname QA check.
REQUIRES_EXCLUDE="liblttng-ust.so.0"

src_install() {
	insinto /opt/${PN}
	doins -r ./*
	fperms 0755 /opt/${PN}/C64AssemblerStudio
	dosym ../../opt/${PN}/C64AssemblerStudio /usr/bin/${PN}

	newicon -s 256 "${FILESDIR}/c64-assembler-studio.png" c64-assembler-studio.png
	make_desktop_entry "${PN}" "C64 Assembler Studio" c64-assembler-studio "Development;IDE;"
}
