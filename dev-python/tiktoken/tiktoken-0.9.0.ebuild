# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1 cargo

DESCRIPTION="Fast BPE tokeniser for use with OpenAI's models"
HOMEPAGE="https://github.com/openai/tiktoken https://pypi.org/project/tiktoken"
SRC_URI="https://github.com/openai/tiktoken/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/regex-2022.1.18[${PYTHON_USEDEP}]
	>=dev-python/requests-2.26.0[${PYTHON_USEDEP}]
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
	>=virtual/rust-1.70
"

# Disable tests that require network access
EPYTEST_DESELECT=(
	tests/test_offline.py::test_offline
)

distutils_enable_tests pytest

pkg_postinst() {
	elog "Tiktoken has been installed."
	elog ""
	elog "This package includes tokenizers for OpenAI models including:"
	elog "  - GPT-2, GPT-3, GPT-4"
	elog "  - Claude (cl100k_base)"
	elog "  - Text embedding models"
	elog ""
	elog "Usage:"
	elog "  import tiktoken"
	elog "  encoding = tiktoken.get_encoding('cl100k_base')"
	elog "  tokens = encoding.encode('hello world')"
}
