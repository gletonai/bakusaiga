# Copyright 2023-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CMAKE_MAKEFILE_GENERATOR="emake"
inherit cmake flag-o-matic

DESCRIPTION="Port of OpenAI's Whisper model in C/C++"
HOMEPAGE="https://github.com/ggerganov/whisper.cpp"

if [[ ${PV} == *9999* ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/ggerganov/whisper.cpp.git"
else
	SRC_URI="https://github.com/ggerganov/whisper.cpp/archive/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64 ~arm64"
fi

LICENSE="MIT"
SLOT="0"
IUSE="blas cuda opencl +openmp sdl test vulkan"
RESTRICT="!test? ( test )"

RDEPEND="
	blas? ( sci-libs/openblas )
	cuda? ( dev-util/nvidia-cuda-toolkit )
	opencl? ( virtual/opencl )
	sdl? ( media-libs/libsdl2 )
	vulkan? ( media-libs/vulkan-loader )
"
DEPEND="
	${RDEPEND}
	test? ( dev-cpp/gtest )
"
BDEPEND="
	virtual/pkgconfig
"

S="${WORKDIR}/whisper.cpp-${PV}"

src_configure() {
	local mycmakeargs=(
		-DWHISPER_BUILD_TESTS=$(usex test)
		-DWHISPER_BUILD_EXAMPLES=ON
		-DWHISPER_SDL2=$(usex sdl)
		-DWHISPER_OPENMP=$(usex openmp)
		-DWHISPER_BLAS=$(usex blas)
		-DWHISPER_CUDA=$(usex cuda)
		-DWHISPER_OPENCL=$(usex opencl)
		-DWHISPER_VULKAN=$(usex vulkan)
	)

	# Disable LTO due to possible issues with CUDA
	filter-lto

	cmake_src_configure
}

src_install() {
	cmake_src_install

	# Install binaries
	dobin "${BUILD_DIR}/bin/main"
	dobin "${BUILD_DIR}/bin/stream"
	dobin "${BUILD_DIR}/bin/command"
	dobin "${BUILD_DIR}/bin/quantize"
	dobin "${BUILD_DIR}/bin/server"
	dobin "${BUILD_DIR}/bin/bench"

	# Rename main to whisper-cpp
	mv "${ED}/usr/bin/main" "${ED}/usr/bin/whisper-cpp" || die

	# Install headers
	insinto /usr/include
	doins include/whisper.h

	# Install library
	dolib.so "${BUILD_DIR}/libwhisper.so"

	# Install examples and docs
	dodoc README.md
	insinto /usr/share/doc/${PF}/examples
	doins -r examples/*.py examples/*.sh
}

pkg_postinst() {
	elog "whisper.cpp has been installed as 'whisper-cpp'"
	elog ""
	elog "To download models, install:"
	elog "  app-accessibility/whisper-ggml-models"
	elog ""
	elog "For CUDA support, enable the 'cuda' USE flag"
	elog "For OpenCL (AMD/Intel GPU) support, enable 'opencl'"
	elog "For Vulkan support, enable 'vulkan'"
}
