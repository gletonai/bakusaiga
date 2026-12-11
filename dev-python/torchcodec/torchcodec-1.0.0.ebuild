# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_SINGLE_IMPL=1
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
DISTUTILS_USE_PEP517=scikit-build-core
DISTUTILS_EXT=1

inherit distutils-r1 multiprocessing

DESCRIPTION="A library for decoding and encoding video and audio into PyTorch tensors"
HOMEPAGE="https://github.com/pytorch/torchcodec"
SRC_URI="https://github.com/pytorch/torchcodec/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.gh.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="cuda"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
	')
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	media-video/ffmpeg
	media-libs/libwebp
"

DEPEND="
	${RDEPEND}
"

BDEPEND="
	$(python_gen_cond_dep '
		dev-python/pybind11[${PYTHON_USEDEP}]
		dev-python/scikit-build-core[${PYTHON_USEDEP}]
	')
	dev-build/cmake
	virtual/pkgconfig
"

PATCHES=(
	"${FILESDIR}/torchcodec-0.16.0-use-system-ffmpeg.patch"
	"${FILESDIR}/torchcodec-0.16.0-find-webp.patch"
)

src_compile() {
	export BUILD_AGAINST_ALL_FFMPEG_FROM_S3=0
	export I_CONFIRM_THIS_IS_NOT_A_LICENSE_VIOLATION=1
	export MAX_JOBS="$(makeopts_jobs)"
	export BUILD_VERSION="${PV}"

	# AVIF has no system-lib fallback: torchcodec only knows how to fetch a
	# prebuilt decode-only libavif from its S3 bucket, which network-sandbox
	# blocks. HEIC links system libheif, which this ebuild does not declare as
	# a dependency, so disable it too rather than link an undeclared library.
	# Both decoders then raise a clear error at runtime when called.
	export TORCHCODEC_BUILD_AVIF=OFF
	export TORCHCODEC_BUILD_HEIC=OFF

	distutils-r1_src_compile
}
