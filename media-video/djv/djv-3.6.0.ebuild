# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

inherit cmake desktop

PATCHES=(
	"${FILESDIR}/djv-3.6.0-system-tlrender.patch"
)

DESCRIPTION="Open-source high bit-depth image sequence player for film, VFX and animation"
HOMEPAGE="https://github.com/grizzlypeak3d/DJV"
SRC_URI="https://github.com/grizzlypeak3d/DJV/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/DJV-${PV}"

LICENSE="BSD-3-Clause"
SLOT="0"
KEYWORDS="~amd64"

IUSE="
	+sdl2
	sdl3
	ffmpeg
	+openexr
	openimageio
	+opencolorio
	openusd
	+programs
	qt6
"

REQUIRED_USE="
	^^ ( sdl2 sdl3 )
"

RDEPEND="
	>=media-libs/feather-tk-0.9[sdl2?,sdl3?]
	>=media-libs/tlrender-0.16[sdl2?,sdl3?,ffmpeg?,openexr?,openimageio?,opencolorio?,openusd?,qt6?,programs?]
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
"

src_prepare() {
	cmake_src_prepare

	# DJV hardcodes "lib" as the library install directory in
	# all CMakeLists.txt and Package.cmake, ignoring CMAKE_INSTALL_LIBDIR.
	# Patch them so targets are generated with correct lib64/ paths.
	find "${S}" -name "CMakeLists.txt" -exec \
		sed -i \
			-e 's|DESTINATION lib|DESTINATION ${CMAKE_INSTALL_LIBDIR}|g' \
			-e 's|DESTINATION "lib|DESTINATION "${CMAKE_INSTALL_LIBDIR}|g' \
			{} + || die

	# Package.cmake also hardcodes DESTINATION lib for bundled libs.
	sed -i \
		-e 's|DESTINATION lib)|DESTINATION ${CMAKE_INSTALL_LIBDIR})|g' \
		"${S}/cmake/Modules/Package.cmake" || die

	# DJV's Package.cmake installs upstream license copies to
	# etc/DJV/Legal which becomes /usr/etc on Gentoo. Redirect
	# to a standard doc path instead.
	sed -i \
		-e 's|set(DEST etc/DJV/Legal)|set(DEST share/doc/djv)|g' \
		"${S}/cmake/Modules/Package.cmake" || die
}

src_configure() {
	local mycmakeargs=(
		-DDJV_MACOS_PACKAGE=OFF
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install

	# Safety net: if any hardcoded lib/ path was missed, move
	# the files to the correct multilib path.
	local libdir_target="${ED}/usr/$(get_libdir)"
	if [[ -d "${ED}/usr/lib" && "${ED}/usr/lib" != "${libdir_target}" ]]; then
		mkdir -p "${libdir_target}" || die
		cp -a "${ED}/usr/lib/." "${libdir_target}/" || die
		rm -rf "${ED}/usr/lib" || die
	fi

	# Install desktop entry so DJV appears in application menus.
	make_desktop_entry djv DJV djv Graphics

	# Install icons for the desktop entry.
	newicon -s scalable "${S}/etc/Icons/DJV_Icon.svg" djv.svg
	local size
	for size in 16 32 64 128 256 512; do
		newicon -s "${size}" "${S}/etc/Icons/DJV_Icon_${size}.png" djv.png
	done
}
