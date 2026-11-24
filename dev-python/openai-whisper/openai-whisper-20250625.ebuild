# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Robust Speech Recognition via Large-Scale Weak Supervision"
HOMEPAGE="https://github.com/openai/whisper https://pypi.org/project/openai-whisper"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# whisper/timing.py imports numba unconditionally, so it is a hard dependency;
# only ::science ships dev-python/numba and dev-python/llvmlite.
RDEPEND="
	>=sci-ml/pytorch-2.0.0[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.21.0[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.60.0[${PYTHON_USEDEP}]
		>=dev-python/more-itertools-9.0.0[${PYTHON_USEDEP}]
		>=dev-python/tiktoken-0.3.1[${PYTHON_USEDEP}]
		>=dev-python/ffmpeg-python-0.2.0[${PYTHON_USEDEP}]
		dev-python/numba[${PYTHON_USEDEP}]
	')
	>=media-video/ffmpeg-4.4
"
DEPEND="
	${RDEPEND}
	test? (
		$(python_gen_cond_dep '
			dev-python/pytest[${PYTHON_USEDEP}]
		')
	)
"

distutils_enable_tests pytest
