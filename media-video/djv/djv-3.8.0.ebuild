# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

inherit cmake desktop

DESCRIPTION="Open-source high bit-depth image sequence player for film, VFX and animation"
HOMEPAGE="https://github.com/grizzlypeak3d/DJV"
SRC_URI="https://github.com/grizzlypeak3d/DJV/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/DJV-${PV}"

LICENSE="BSD"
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
"

REQUIRED_USE="
	^^ ( sdl2 sdl3 )
"

RDEPEND="
	virtual/zlib
	>=media-libs/feather-tk-0.20[sdl2?,sdl3?]
	>=media-libs/tlrender-0.29.0[ffmpeg?,openexr?,openimageio?,opencolorio?,openusd?,programs?]
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
"

src_prepare() {
	cmake_src_prepare

	# The docs install script edits the pages under CMAKE_INSTALL_PREFIX
	# without honouring DESTDIR, so it writes into /usr during an emerge.
	eapply "${FILESDIR}"/djv-3.7.5-docs-destdir.patch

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
}

src_configure() {
	local mycmakeargs=(
		-DDJV_PACKAGE_DEPS=OFF
		-DDJV_PROGRAMS=$(usex programs ON OFF)
		-DDJV_TLRENDER_PACKAGE=ON
		-DDJV_MACOS_PACKAGE=OFF
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
		-DCMAKE_CXX_STANDARD=20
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

	# Upstream installs etc/Linux/djv.desktop itself; only the icons that
	# entry refers to are missing.
	newicon -s scalable "${S}/etc/Icons/DJV_Icon.svg" djv.svg
	local size
	for size in 16 32 64 128 256 512 1024; do
		newicon -s "${size}" "${S}/etc/Icons/DJV_Icon_${size}.png" djv.png
	done
}
