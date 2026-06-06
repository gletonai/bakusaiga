# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Faster Whisper transcription with CTranslate2"
HOMEPAGE="https://github.com/SYSTRAN/faster-whisper https://pypi.org/project/faster-whisper/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	$(python_gen_cond_dep '
		>=dev-python/ctranslate2-4.0[${PYTHON_USEDEP}]
		>=dev-python/av-11[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
	')
	>=sci-ml/onnxruntime-1.14[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-0.21[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/tokenizers-0.13[${PYTHON_SINGLE_USEDEP}]
"
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
"