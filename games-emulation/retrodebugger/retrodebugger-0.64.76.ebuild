# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop

# MTEngineSDL commit matching RetroDebugger v0.64.76 (2026-02-22)
MTE_COMMIT="ec7210506abc23556baf7f244c817ebdeff5e164"
USOCKETS_PV="0.8.8"

DESCRIPTION="Multiplatform debugger APIs host for retro computers"
HOMEPAGE="https://github.com/slajerek/RetroDebugger"
SRC_URI="
	https://github.com/slajerek/RetroDebugger/archive/${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/slajerek/MTEngineSDL/archive/${MTE_COMMIT}.tar.gz -> MTEngineSDL-${MTE_COMMIT:0:7}.tar.gz
	https://github.com/uNetworking/uSockets/archive/v${USOCKETS_PV}.tar.gz -> uSockets-${USOCKETS_PV}.tar.gz
"
S="${WORKDIR}/RetroDebugger-${PV}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	media-libs/alsa-lib
	media-libs/freetype
	media-libs/glew:=
	media-libs/libsdl2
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

src_unpack() {
	default

	# Rename MTEngineSDL checkout so RetroDebugger CMakeLists.txt
	# finds it at ../MTEngineSDL (hardcoded by upstream).
	mv "${WORKDIR}/MTEngineSDL-${MTE_COMMIT}" \
		"${WORKDIR}/MTEngineSDL" || die
}

src_prepare() {
	cmake_src_prepare

	# src/Tests is missing from include_directories but CTestSuite.h
	# is included by RetroDebuggerAppInit.cpp.
	sed -i \
		-e 's|"${CMAKE_CURRENT_SOURCE_DIR}/platform/Linux/src.Linux" |"${CMAKE_CURRENT_SOURCE_DIR}/platform/Linux/src.Linux"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests"|' \
		"${S}/CMakeLists.txt" || die

	# The Linux CMakeLists.txt also omits all src/Tests/*.cpp sources
	# from add_executable, causing linker errors for CTestSuite etc.
	sed -i \
		-e 's|    "${CMAKE_CURRENT_SOURCE_DIR}/platform/Linux/src.Linux/archdep.c"|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTest.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTestEmulatorStartup.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTestMemoryAccessTiming.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTestOpenAllViews.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTestRunner.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTestStackAnnotation.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTestVicEditorCursor.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTestVicEditorZoom.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Tests/CTestSuite.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/platform/Linux/src.Linux/archdep.c"|' \
		"${S}/CMakeLists.txt" || die

	# RetroDebugger hardcodes sndio in target_link_libraries, but
	# sndio is not universally available and is not a direct dep.
	sed -i \
		-e '/^[[:space:]]*sndio[[:space:]]*$/d' \
		"${S}/CMakeLists.txt" || die

	# Upstream's Linux CMakeLists.txt is missing several src/Views/*.cpp
	# files from add_executable, causing linker errors.
	sed -i \
		-e 's|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/CViewC64KeyMap.cpp"|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/CViewC64KeyMap.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/CViewC64MemoryBank.cpp"|' \
		-e 's|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/VicEditor/CViewC64VicEditor.cpp"|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/VicEditor/CViewC64VicEditor.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/VicEditor/CViewC64IoAccess.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/VicEditor/CViewC64MemoryAccess.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/VicEditor/Layers/CVicEditorLayerIoAccess.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/VicEditor/Layers/CVicEditorLayerMemoryAccess.cpp"|' \
		-e 's|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/AllGraphics/CViewC64AllGraphicsCharsets.cpp"|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/AllGraphics/CViewC64AllGraphicsCharsets.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/C64/AllGraphics/CViewC64AllGraphicsCommonControl.cpp"|' \
		-e 's|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/JukeboxPlaylist/CViewJukeboxPlaylist.cpp"|    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/JukeboxPlaylist/CViewJukeboxPlaylist.cpp"\n    "${CMAKE_CURRENT_SOURCE_DIR}/src/Views/CViewStack.cpp"|' \
		"${S}/CMakeLists.txt" || die

	# CViewC64AllGraphicsCommonControl.cpp references a non-existent
	# CViewC64AllGraphics.h; the class is declared in the adjacent .h.
	sed -i \
		-e 's|"CViewC64AllGraphics.h"|"CViewC64AllGraphicsCommonControl.h"|' \
		"${S}/src/Views/C64/AllGraphics/CViewC64AllGraphicsCommonControl.cpp" || die

	# RetroDebugger's CMakeLists.txt hardcodes "lib" for install
	# destinations.  Patch them to honour multilib.
	find "${S}" -name "CMakeLists.txt" -exec \
		sed -i -e 's|DESTINATION lib|DESTINATION ${CMAKE_INSTALL_LIBDIR}|g' \
			-e 's|DESTINATION "lib|DESTINATION "${CMAKE_INSTALL_LIBDIR}|g' \
			{} + || die
}

src_configure() {
	# Nothing to configure here; each subproject has its own cmake.
	:;
}

src_compile() {
	# --- uSockets ---
	cd "${WORKDIR}/uSockets-${USOCKETS_PV}" || die
	emake

	# Install uSockets.a where MTEngineSDL/RetroDebugger expect it.
	mkdir -p "${WORKDIR}/MTEngineSDL/platform/Linux/libs/" || die
	cp -f uSockets.a "${WORKDIR}/MTEngineSDL/platform/Linux/libs/" || die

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
