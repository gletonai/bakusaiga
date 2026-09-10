# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake cuda desktop

PATCHES=(
	"${FILESDIR}/${P}-cuda-architectures.patch"
)

DESCRIPTION="GPU-accelerated Mandelbrot set renderer using CUDA and Qt6"
HOMEPAGE="https://bitbucket.org/letonga/mandel"
SRC_URI="https://bitbucket.org/letonga/mandel/get/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-qt/qtbase:6[gui,opengl,widgets]
	dev-qt/qtbase:6=[network]
	dev-util/nvidia-cuda-toolkit
"

DEPEND="
	${RDEPEND}
"

# ImageMagick needed for icon scaling
BDEPEND="
	media-gfx/imagemagick
"

src_unpack() {
	default
	# Bitbucket extracts to letonga-mandel-<hash>, rename to standard ${P}
	mv "${WORKDIR}"/letonga-${PN}-* "${WORKDIR}/${P}" || die "Failed to rename source directory"
}

pkg_pretend() {
	if [[ ! -d /dev/nvidiactl ]]; then
		ewarn "NVIDIA device nodes not found at /dev/nvidiactl"
		ewarn "Make sure the NVIDIA drivers are loaded"
	fi
}

src_prepare() {
	cuda_src_prepare
	cmake_src_prepare
}

src_configure() {
	# Use user-provided CUDA_ARCH or default to a CUDA 13-safe set.
	# (Pascal/Volta are no longer supported for offline compilation by nvcc.)
	local cuda_arch="${CUDA_ARCH:-75;80;86;89;90}"

	local mycmakeargs=(
		-DCMAKE_CUDA_ARCHITECTURES="${cuda_arch}"
	)

	cmake_src_configure
}

src_install() {
	# CMakeLists.txt doesn't have an install target, install manually
	dobin "${BUILD_DIR}/mandel"

	# Install icon at standard sizes
	local size
	for size in 16 32 48 64 128 256; do
		newicon -s ${size} "${S}/Mandel.png" "mandel.png"
	done

	# Create and install .desktop file
	make_desktop_entry mandel "Mandel" mandel "Graphics;Education;Science;"
}

pkg_postinst() {
	elog "Mandel has been installed successfully!"
	elog "This package requires NVIDIA GPU with CUDA support to run."
	elog ""
	elog "To run:"
	elog "  mandel"
}
