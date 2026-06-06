# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..14} )

inherit cargo distutils-r1 pypi

DESCRIPTION="Fast tokenizers for modern NLP pipelines, powered by Rust"
HOMEPAGE="https://github.com/huggingface/tokenizers https://pypi.org/project/tokenizers/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/huggingface-hub-0.16.4[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
	dev-python/setuptools-rust[${PYTHON_USEDEP}]
	${RUST_DEPEND}
"