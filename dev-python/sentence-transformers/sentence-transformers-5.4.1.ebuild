# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Multilingual text embeddings using state-of-the-art transformer models"
HOMEPAGE="
	https://www.sbert.net/
	https://github.com/UKPLab/sentence-transformers
	https://pypi.org/project/sentence-transformers/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="onnx"

RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/transformers-4.41.0[${PYTHON_SINGLE_USEDEP}]
	<sci-ml/transformers-6[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-0.23.0[${PYTHON_SINGLE_USEDEP}]
	onnx? ( sci-ml/onnxruntime[${PYTHON_SINGLE_USEDEP}] )
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.20.0[${PYTHON_USEDEP}]
		>=dev-python/scikit-learn-0.22.0[${PYTHON_USEDEP}]
		>=dev-python/scipy-1.0.0[${PYTHON_USEDEP}]
		>=dev-python/typing-extensions-4.5.0[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.0[${PYTHON_USEDEP}]
	')
"

RESTRICT="test"