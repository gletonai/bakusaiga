# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1

DESCRIPTION="Robust Speech Recognition via Large-Scale Weak Supervision"
HOMEPAGE="https://github.com/openai/whisper https://pypi.org/project/openai-whisper"
SRC_URI="https://github.com/openai/whisper/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/whisper-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="+numba"

RDEPEND="
	>=dev-python/numpy-1.21.0[${PYTHON_USEDEP}]
	>=sci-ml/pytorch-2.0.0
	>=dev-python/tqdm-4.60.0[${PYTHON_USEDEP}]
	>=dev-python/more-itertools-9.0.0[${PYTHON_USEDEP}]
	>=dev-python/tiktoken-0.3.1[${PYTHON_USEDEP}]
	>=dev-python/ffmpeg-python-0.2.0[${PYTHON_USEDEP}]
	numba? ( dev-python/numba[${PYTHON_USEDEP}] )
	>=media-video/ffmpeg-4.4
"
DEPEND="
	${RDEPEND}
	test? (
		dev-python/pytest[${PYTHON_USEDEP}]
	)
"

# The package name on PyPI is openai-whisper, but the import is 'whisper'
distutils_enable_tests pytest

pkg_postinst() {
	elog "OpenAI Whisper has been installed."
	elog ""
	elog "Usage examples:"
	elog "  whisper audio.mp3 --model tiny"
	elog "  whisper audio.mp3 --model base --language English"
	elog ""
	elog "Available models: tiny, base, small, medium, large-v1, large-v2, large-v3"
	elog "Models are downloaded automatically on first use."
	elog ""
	elog "For faster processing with GPU acceleration, ensure PyTorch is built with CUDA support."
	elog ""
	elog "Optional: Enable USE=numba for faster transcription (requires dev-python/numba)."
}
