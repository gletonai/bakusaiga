# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{10..13} )
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
DISTUTILS_EXT=1

inherit distutils-r1 multiprocessing

DESCRIPTION="A library for decoding and encoding video and audio into PyTorch tensors"
HOMEPAGE="https://github.com/pytorch/torchcodec"
SRC_URI="https://github.com/pytorch/torchcodec/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz"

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
"

DEPEND="
	${RDEPEND}
"

BDEPEND="
	dev-build/cmake
"

src_prepare() {
	distutils-r1_src_prepare

	# Set FFmpeg path
	sed -i \
		-e "s|ffmpeg_root, \"lib\"|ffmpeg_root, \"$(get_libdir)\"|" \
		setup.py || die
}

src_compile() {
	export BUILD_AGAINST_ALL_FFMPEG_FROM_S3=0
	export I_CONFIRM_THIS_IS_NOT_A_LICENSE_VIOLATION=1
	export MAX_JOBS="$(makeopts_jobs)"

	distutils-r1_src_compile
}

pkg_postinst() {
	elog "TorchCodec ${PV} has been installed."
	elog "This package provides video/audio decoding into PyTorch tensors."
	elog "It's used by TorchVision 0.26.0+ for video functionality."
}
