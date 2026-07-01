# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop

# MTEngineSDL commit matching RetroDebugger v1.0.0 (2026-06-03)
MTE_COMMIT="e7b27eeac5840e05eb0bb0a3b8a0323b8b54bae5"

DESCRIPTION="Multiplatform debugger APIs host for retro computers"
HOMEPAGE="https://github.com/slajerek/RetroDebugger"
SRC_URI="
	https://github.com/slajerek/RetroDebugger/archive/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/slajerek/MTEngineSDL/archive/${MTE_COMMIT}.tar.gz -> MTEngineSDL-${MTE_COMMIT:0:7}.tar.gz
"
S="${WORKDIR}/RetroDebugger-${PV}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-cpp/cpp-httplib:=
	media-libs/alsa-lib
	media-libs/freetype
	media-libs/glew:=
	media-libs/libsdl2
	net-libs/usockets
	sys-libs/zlib
	virtual/opengl
	x11-libs/gtk+:3
	x11-libs/libX11
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
	virtual/pkgconfig
"

PATCHES=(
	"${FILESDIR}/${P}-fix-build.patch"
	"${FILESDIR}/${P}-missing-plugins.patch"
	"${FILESDIR}/${P}-fix-vicetypes.patch"
	"${FILESDIR}/${P}-fix-httplib.patch"
)

src_unpack() {
	default

	# Rename MTEngineSDL checkout so RetroDebugger CMakeLists.txt
	# finds it at ../MTEngineSDL (hardcoded by upstream).
	mv "${WORKDIR}/MTEngineSDL-${MTE_COMMIT}" \
		"${WORKDIR}/MTEngineSDL" || die

	# Patch MTEngineSDL so it builds without the bundled llama.cpp
	# submodule (not needed by RetroDebugger), and stubs out the
	# markdown fonts that are missing from the release tarball.
	pushd "${WORKDIR}/MTEngineSDL" >/dev/null || die
	eapply -p1 "${FILESDIR}/MTEngineSDL-disable-llama.patch"
	eapply -p1 "${FILESDIR}/MTEngineSDL-fix-missing-fonts.patch"
	popd >/dev/null || die
}

src_configure() {
	# Nothing to configure here; each subproject has its own cmake.
	:;
}

src_compile() {
	# --- MTEngineSDL ---
	local mte_build="${WORKDIR}/MTEngineSDL/build"
	mkdir -p "${mte_build}" || die
	cd "${mte_build}" || die
	cmake "${WORKDIR}/MTEngineSDL" || die
	emake MTEngineSDL

	# --- RetroDebugger ---
	local rd_build="${S}/build"
	mkdir -p "${rd_build}" || die
	cd "${rd_build}" || die
	cmake "${S}" || die
	emake retrodebugger
}

src_install() {
	dobin "${S}/build/retrodebugger"

	# Desktop entry with one of the bundled icons.
	make_desktop_entry retrodebugger \
		RetroDebugger \
		retrodebugger \
		Development\;Debugger\;Emulator

	# Install the C64 debugger icon as the default application icon.
	newicon -s 256 \
		"${S}/assets/icons/C64Debugger-icon.png" \
		retrodebugger.png
}
