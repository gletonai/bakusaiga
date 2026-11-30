# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake cuda desktop

DESCRIPTION="GPU-accelerated Mandelbrot set renderer using CUDA and Vulkan"
HOMEPAGE="https://github.com/gletonai/mandel"
SRC_URI="https://github.com/gletonai/mandel/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-qt/qtbase:6[gui,vulkan,widgets]
	dev-util/nvidia-cuda-toolkit
	media-libs/vulkan-loader
"

DEPEND="
	${RDEPEND}
"

BDEPEND="
	dev-util/xxd
	media-libs/shaderc
"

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

src_install() {
	# CMakeLists.txt doesn't have an install target, install manually
	dobin "${BUILD_DIR}/mandel"

	newicon "${FILESDIR}/mandel.png" "mandel.png"
	make_desktop_entry mandel "Mandel" mandel "Graphics;Education;Science;"
}

pkg_postinst() {
	elog "Mandel has been installed successfully!"
	elog "This package requires NVIDIA GPU with CUDA support to run."
	elog ""
	elog "To run:"
	elog "  mandel"
}
