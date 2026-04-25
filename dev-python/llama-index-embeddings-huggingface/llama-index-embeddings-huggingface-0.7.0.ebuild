# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="HuggingFace embeddings integration for LlamaIndex"
HOMEPAGE="https://pypi.org/project/llama-index-embeddings-huggingface/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/sentence-transformers-2.6.1[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/llama-index-core-0.13.0[${PYTHON_SINGLE_USEDEP}]
	<dev-python/llama-index-core-0.15[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/huggingface-hub[${PYTHON_USEDEP}]
	')
"