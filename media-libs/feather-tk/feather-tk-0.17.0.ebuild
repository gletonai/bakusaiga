# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the BSD-3-Clause License

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit cmake python-single-r1

DESCRIPTION="Lightweight C++ toolkit for building professional film, VFX and animation tools"
HOMEPAGE="https://github.com/grizzlypeak3d/feather-tk"
SRC_URI="https://github.com/grizzlypeak3d/feather-tk/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD-3-Clause OFL-1.1"
SLOT="0"
KEYWORDS="~amd64"

IUSE="
	+sdl2
	sdl3
	python
"

REQUIRED_USE="
	^^ ( sdl2 sdl3 )
	python? ( ${PYTHON_REQUIRED_USE} )
"

RDEPEND="
	dev-cpp/nlohmann_json
	media-libs/freetype
	media-libs/libpng:0=
	sys-libs/zlib
	media-libs/lunasvg:=
	media-libs/libglvnd
	sdl2? ( media-libs/libsdl2 )
	sdl3? ( media-libs/libsdl3 )
	python? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep '>=dev-python/nanobind-3.0.1[${PYTHON_USEDEP}]')
	)
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-build/cmake
	virtual/pkgconfig
"

pkg_setup() {
	use python && python-single-r1_pkg_setup
}

src_prepare() {
	cmake_src_prepare

	# SDL3 >= 3.4.0 renamed SDL_TRUE/SDL_FALSE to true/false.
	sed -i \
		-e 's/SDL_TRUE/true/g' \
		-e 's/SDL_FALSE/false/g' \
		"${S}/lib/ftk/GL/Window.cpp" || die

	# feather-tk hardcodes "lib" as the library install directory in
	# all CMakeLists.txt files, ignoring CMAKE_INSTALL_LIBDIR.
	# Patch them so targets are generated with correct lib64/ paths.
	# Some use quotes (DESTINATION "lib/...) and some don't.
	find "${S}" -name "CMakeLists.txt" -exec \
		sed -i \
			-e 's|DESTINATION lib|DESTINATION ${CMAKE_INSTALL_LIBDIR}|g' \
			-e 's|DESTINATION "lib|DESTINATION "${CMAKE_INSTALL_LIBDIR}|g' \
			{} + || die
}

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DCMAKE_INSTALL_LIBDIR=$(get_libdir)
		-Dftk_SDL2=$(usex sdl2 ON OFF)
		-Dftk_SDL3=$(usex sdl3 ON OFF)
		-Dftk_nfd=OFF
		-Dftk_CJK=ON
		-Dftk_PYTHON=$(usex python ON OFF)
		-Dftk_PYTHON_STABLE_ABI=ON
		-Dftk_TESTS=OFF
		-Dftk_EXAMPLES=OFF
	)

	if use python; then
		# nanobind ships its CMake config inside the Python site-packages
		# rather than a standard cmake location; point find_package() at it.
		local nanobind_dir sitedir
		nanobind_dir="$("${PYTHON}" -c 'import nanobind; print(nanobind.cmake_dir())')" || die
		sitedir="$("${PYTHON}" -c 'import sysconfig; print(sysconfig.get_path("purelib"))')" || die
		sitedir="${sitedir#"${EPREFIX}/usr/"}"
		mycmakeargs+=(
			-DPython3_EXECUTABLE="${PYTHON}"
			-Dnanobind_DIR="${nanobind_dir}"
			-Dftk_PYTHON_INSTALL_DIR="${sitedir}/feather_tk"
		)
	fi

	cmake_src_configure
}

src_install() {
	cmake_src_install

	# Safety net: if any CMakeLists.txt was missed and still hardcodes
	# lib/, move only stray libraries to the multilib path; leave Python
	# modules and other non-library files (site-packages, pkgconfig) alone.
	local libdir_target="${ED}/usr/$(get_libdir)"
	if [[ -d "${ED}/usr/lib" && "${ED}/usr/lib" != "${libdir_target}" ]]; then
		local f rel
		while IFS= read -r -d '' f; do
			rel="${f#"${ED}/usr/lib/"}"
			mkdir -p "$(dirname "${libdir_target}/${rel}")" || die
			mv "${f}" "${libdir_target}/${rel}" || die
		done < <(find "${ED}/usr/lib" -type f \( -name '*.so' -o -name '*.so.*' -o -name '*.a' \) ! -path '*/site-packages/*' -print0)
		find "${ED}/usr/lib" -type d -empty -delete 2>/dev/null || true
	fi
}
