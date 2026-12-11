# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop

# MTEngineSDL 3.18 commit used by the RetroDebugger v1.0.0 build (2026-06-04)
MTE_COMMIT="e7b27eeac5840e05eb0bb0a3b8a0323b8b54bae5"
# Engine submodules pinned by MTEngineSDL at the commits above
LLAMA_COMMIT="3bd9aa1f9250cd15f5371f3622d73d954b68a747"
FTXUI_COMMIT="b1527cb6966679da256409e577a0d44ae322b2e3"

DESCRIPTION="Multiplatform debugger APIs host for retro computers"
HOMEPAGE="https://github.com/slajerek/RetroDebugger"
SRC_URI="
	https://github.com/slajerek/RetroDebugger/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/slajerek/MTEngineSDL/archive/${MTE_COMMIT}.tar.gz -> MTEngineSDL-${MTE_COMMIT:0:7}.tar.gz
	https://github.com/ggml-org/llama.cpp/archive/${LLAMA_COMMIT}.tar.gz -> llama.cpp-${LLAMA_COMMIT:0:7}.tar.gz
	https://github.com/ArthurSonzogni/FTXUI/archive/${FTXUI_COMMIT}.tar.gz -> ftxui-${FTXUI_COMMIT:0:7}.tar.gz
"
S="${WORKDIR}/RetroDebugger-${PV}"

LICENSE="all-rights-reserved MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	media-libs/alsa-lib
	media-libs/freetype
	media-libs/glew:=
	media-libs/libsdl2
	net-libs/usockets
	virtual/zlib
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
	"${FILESDIR}/retrodebugger-0.64.76-fix-build.patch"
	"${FILESDIR}/retrodebugger-0.64.76-cstdint.patch"
)

src_unpack() {
	default

	# Rename MTEngineSDL checkout so RetroDebugger CMakeLists.txt
	# finds it at ../MTEngineSDL (hardcoded by upstream).
	mv "${WORKDIR}/MTEngineSDL-${MTE_COMMIT}" \
		"${WORKDIR}/MTEngineSDL" || die

	# Place the engine's pinned submodules where its CMake expects them.
	mkdir -p "${WORKDIR}/MTEngineSDL/other/lib" || die
	mv "${WORKDIR}/llama.cpp-${LLAMA_COMMIT}" \
		"${WORKDIR}/MTEngineSDL/other/lib/llama.cpp" || die
	mv "${WORKDIR}/FTXUI-${FTXUI_COMMIT}" \
		"${WORKDIR}/MTEngineSDL/other/lib/ftxui" || die
}

src_prepare() {
	# TextEditor.h ships with CRLF endings, which patch(1) cannot match: it strips
	# CRs from the patch but not from the file.
	sed -i 's/\r$//' "${S}/src/Tools/TextEditor/TextEditor.h" || die

	cmake_src_prepare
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
	# RetroDebugger builds with mbedTLS disabled (it sets MT_ENABLE_MBEDTLS 0 in
	# C64URestClient.cpp); disabling it also avoids the mbedtls submodule.
	cmake -DMT_ENABLE_MBEDTLS=OFF "${WORKDIR}/MTEngineSDL" || die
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
