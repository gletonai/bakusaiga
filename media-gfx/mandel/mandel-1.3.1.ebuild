# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop

DESCRIPTION="GPU-accelerated Mandelbrot set renderer using CUDA and Vulkan"
HOMEPAGE="https://github.com/gletonai/mandel"
SRC_URI="https://github.com/gletonai/mandel/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda"

RDEPEND="
	dev-qt/qtbase:6[gui,vulkan,widgets]
	media-libs/vulkan-loader
	cuda? ( dev-util/nvidia-cuda-toolkit )
"

DEPEND="
	${RDEPEND}
	dev-util/vulkan-headers
"

BDEPEND="
	dev-util/xxd
	media-libs/shaderc
"

pkg_pretend() {
	if use cuda && [[ ! -d /dev/nvidiactl ]]; then
		ewarn "NVIDIA device nodes not found at /dev/nvidiactl"
		ewarn "Make sure the NVIDIA drivers are loaded"
	fi
}

src_configure() {
	# 1.3.0 adds a portable OpenMP CPU backend. Configure drops it with a
	# warning when the compiler cannot provide OpenMP.
	local backends="VULKAN;CPU"
	use cuda && backends+=";CUDA"

	# Build for every architecture the toolkit supports instead of the build
	# host's cards (the upstream default when CUDAARCHS is unset). Override it
	# in /etc/portage/env/media-gfx/mandel for a narrower build.
	if use cuda; then
		export CUDAARCHS="${CUDAARCHS:-all}"
	fi

	local mycmakeargs=(
		-DMANDEL_BACKENDS="${backends}"
	)

	cmake_src_configure
}

src_install() {
	# Upstream ships no install target
	dobin "${BUILD_DIR}/mandel"

	newicon "${FILESDIR}/mandel.png" "mandel.png"
	make_desktop_entry mandel "Mandel" mandel "Graphics;Education;Science;"
}
