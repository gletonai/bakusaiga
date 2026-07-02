# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop xdg flag-o-matic

DESCRIPTION="A modder-friendly OpenGL and Vulkan source port based on the DOOM engine"
HOMEPAGE="https://zdoom.org"
SRC_URI="https://github.com/ZDoom/gzdoom/archive/refs/tags/g${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/${PN}-g${PV}"

LICENSE="Apache-2.0 BSD BZIP2 GPL-3 LGPL-2.1+ LGPL-3 MIT
	non-free? ( Activision ChexQuest3 DOOM-COLLECTORS-EDITION freedist WidePix )"
SLOT="0"
KEYWORDS="~amd64"
IUSE="debug gles2 gtk +non-free openmp +swr telemetry vulkan"

BDEPEND="virtual/pkgconfig"
DEPEND="
	app-arch/bzip2
	media-libs/libsdl2[gles2?,opengl,vulkan?]
	media-libs/libvpx:=
	media-libs/openal
	media-libs/zmusic
	gtk? ( x11-libs/gtk+:3 )"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/${P}-Introduce-the-BUILD_NONFREE-option.patch"
)

src_prepare() {
	rm -rf docs/licenses || die
	rm -rf libraries/{bzip2,jpeg,zlib} || die

	if ! use non-free; then
		rm -rf wadsrc_bm wadsrc_extra wadsrc_widepix || die
	fi

	cmake_src_prepare
}

src_configure() {
	# https://bugs.gentoo.org/858749
	filter-lto
	append-flags -fno-strict-aliasing

	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=OFF
		-DINSTALL_DOCS_PATH="${EPREFIX}/usr/share/doc/${PF}"
		-DINSTALL_PK3_PATH="${EPREFIX}/usr/share/doom"
		-DINSTALL_SOUNDFONT_PATH="${EPREFIX}/usr/share/doom"
		-DDYN_OPENAL=OFF
		-DNO_OPENAL=OFF
		-DNO_GTK="$(usex gtk OFF ON)"
		-DHAVE_GLES2="$(usex gles2 ON OFF)"
		-DHAVE_VULKAN="$(usex vulkan ON OFF)"
		-DNO_OPENMP="$(usex openmp OFF ON)"
		-DZDOOM_ENABLE_SWR="$(usex swr ON OFF)"
		-DSEND_ANON_STATS="$(usex telemetry ON OFF)"
		-DBUILD_NONFREE="$(usex non-free ON OFF)"
	)

	use debug || append-cppflags -DNDEBUG

	cmake_src_configure
}

src_install() {
	newicon src/posix/zdoom.xpm "${PN}.xpm"
	make_desktop_entry "${PN}" "GZDoom" "${PN}" "Game;ActionGame"
	cmake_src_install
}

pkg_postinst() {
	xdg_pkg_postinst

	if ! use non-free; then
		ewarn
		ewarn "GZDoom installed without non-free components."
		ewarn "The non-free game_support.pk3 file is needed to play"
		ewarn "      games natively supported by GZDoom."
		ewarn "A list of games natively supported by GZDoom is available"
		ewarn "on the ZDoom wiki: https://zdoom.org/wiki/IWAD"
		ewarn
	fi
}
