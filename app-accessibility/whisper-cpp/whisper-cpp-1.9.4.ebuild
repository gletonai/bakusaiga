# Copyright 2023-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Vendored from: GURU overlay

EAPI=8

inherit cmake

MyPN="whisper.cpp"

PATCHES=(
	"${FILESDIR}/${P}-bundled-ggml-no-collision.patch"
	"${FILESDIR}/whisper-cpp-1.9.1-system-ggml-skip-talk-llama.patch"
)
MyP="${MyPN}-${PV}"

DESCRIPTION="Port of OpenAI's Whisper model in C/C++"
HOMEPAGE="https://github.com/ggml-org/whisper.cpp"
SRC_URI="https://github.com/ggml-org/whisper.cpp/archive/refs/tags/v${PV}.tar.gz -> ${MyP}.tar.gz"

S="${WORKDIR}/${MyP}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="blas cuda +examples ffmpeg hip opencl sdl2 system-ggml vulkan"

DEPEND="
	blas? ( sci-libs/openblas )
	cuda? ( dev-util/nvidia-cuda-toolkit:= )
	ffmpeg? ( media-video/ffmpeg:= )
	hip? ( sci-libs/hipBLAS:= )
	opencl? ( virtual/opencl )
	sdl2? ( media-libs/libsdl2:= )
	system-ggml? (
		sci-ml/ggml:=[backend-dl,blas?,cuda?,hip?,opencl?,vulkan?]
	)
	vulkan? ( dev-util/vulkan-headers )
"
RDEPEND="
	blas? ( sci-libs/openblas )
	cuda? ( dev-util/nvidia-cuda-toolkit:= )
	ffmpeg? ( media-video/ffmpeg:= )
	hip? ( sci-libs/hipBLAS:= )
	opencl? ( dev-libs/opencl-icd-loader )
	sdl2? ( media-libs/libsdl2:= )
	system-ggml? (
		sci-ml/ggml:=[backend-dl,blas?,cuda?,hip?,opencl?,vulkan?]
	)
	vulkan? ( media-libs/vulkan-loader )
"
BDEPEND="
	vulkan? ( media-libs/shaderc )
"

src_configure() {
	# When using bundled ggml it is built static and linked into libwhisper,
	# so it must be position-independent to satisfy the shared-library link.
	local mycmakeargs=(
		-DWHISPER_BUILD_EXAMPLES=$(usex examples)
		-DWHISPER_BUILD_TESTS=OFF
		-DWHISPER_USE_SYSTEM_GGML=$(usex system-ggml)
		-DWHISPER_FFMPEG=$(usex ffmpeg)
		-DWHISPER_SDL2=$(usex sdl2)
	)

	if use system-ggml; then
		# Backends are provided at runtime by sci-ml/ggml via backend_dl.
		# Do not pass GGML_* backend flags to the bundled (skipped) ggml build.
		mycmakeargs+=(
			-DGGML_BLAS=OFF
			-DGGML_CUDA=OFF
			-DGGML_HIP=OFF
			-DGGML_OPENCL=OFF
			-DGGML_VULKAN=OFF
		)
	else
		mycmakeargs+=(
			-DCMAKE_POSITION_INDEPENDENT_CODE=ON
			-DGGML_BLAS=$(usex blas)
			-DGGML_CUDA=$(usex cuda)
			-DGGML_HIP=$(usex hip)
			-DGGML_OPENCL=$(usex opencl)
			-DGGML_VULKAN=$(usex vulkan)
		)
		use blas && mycmakeargs+=( -DGGML_BLAS_VENDOR=OpenBLAS )
	fi

	cmake_src_configure
}

src_install() {
	cmake_src_install

	if use examples; then
		newinitd "${FILESDIR}/${PN}.init" "${PN}"
		newconfd "${FILESDIR}/${PN}.confd" "${PN}"
	fi
}
