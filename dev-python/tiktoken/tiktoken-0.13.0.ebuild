# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Vendored from: GURU overlay

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

RUST_MIN_VER="1.85.0"
CRATES="
	aho-corasick@1.1.4
	bit-set@0.8.0
	bit-vec@0.8.0
	bstr@1.12.1
	fancy-regex@0.17.0
	heck@0.5.0
	libc@0.2.186
	memchr@2.8.1
	once_cell@1.21.4
	portable-atomic@1.13.1
	proc-macro2@1.0.106
	pyo3-build-config@0.28.3
	pyo3-ffi@0.28.3
	pyo3-macros-backend@0.28.3
	pyo3-macros@0.28.3
	pyo3@0.28.3
	quote@1.0.45
	regex-automata@0.4.14
	regex-syntax@0.8.10
	regex@1.12.3
	rustc-hash@2.1.2
	serde@1.0.228
	serde_core@1.0.228
	serde_derive@1.0.228
	syn@2.0.117
	target-lexicon@0.13.5
	unicode-ident@1.0.24
"

inherit cargo distutils-r1 pypi

DESCRIPTION="A fast BPE tokeniser for use with OpenAI's models"
HOMEPAGE="
	https://github.com/openai/tiktoken
	https://pypi.org/project/tiktoken/
"
TTE_TAG=2026.03.26.0
TTE_BASE_URI="https://github.com/falbrechtskirchinger/overlay-assets/releases/download"
SRC_URI+="
	https://static.crates.io/crates/aho-corasick/aho-corasick-1.1.4.crate
	https://static.crates.io/crates/bit-set/bit-set-0.8.0.crate
	https://static.crates.io/crates/bit-vec/bit-vec-0.8.0.crate
	https://static.crates.io/crates/bstr/bstr-1.12.1.crate
	https://static.crates.io/crates/fancy-regex/fancy-regex-0.17.0.crate
	https://static.crates.io/crates/heck/heck-0.5.0.crate
	https://static.crates.io/crates/libc/libc-0.2.186.crate
	https://static.crates.io/crates/memchr/memchr-2.8.1.crate
	https://static.crates.io/crates/once_cell/once_cell-1.21.4.crate
	https://static.crates.io/crates/portable-atomic/portable-atomic-1.13.1.crate
	https://static.crates.io/crates/proc-macro2/proc-macro2-1.0.106.crate
	https://static.crates.io/crates/pyo3-build-config/pyo3-build-config-0.28.3.crate
	https://static.crates.io/crates/pyo3-ffi/pyo3-ffi-0.28.3.crate
	https://static.crates.io/crates/pyo3-macros-backend/pyo3-macros-backend-0.28.3.crate
	https://static.crates.io/crates/pyo3-macros/pyo3-macros-0.28.3.crate
	https://static.crates.io/crates/pyo3/pyo3-0.28.3.crate
	https://static.crates.io/crates/quote/quote-1.0.45.crate
	https://static.crates.io/crates/regex-automata/regex-automata-0.4.14.crate
	https://static.crates.io/crates/regex-syntax/regex-syntax-0.8.10.crate
	https://static.crates.io/crates/regex/regex-1.12.3.crate
	https://static.crates.io/crates/rustc-hash/rustc-hash-2.1.2.crate
	https://static.crates.io/crates/serde/serde-1.0.228.crate
	https://static.crates.io/crates/serde_core/serde_core-1.0.228.crate
	https://static.crates.io/crates/serde_derive/serde_derive-1.0.228.crate
	https://static.crates.io/crates/syn/syn-2.0.117.crate
	https://static.crates.io/crates/target-lexicon/target-lexicon-0.13.5.crate
	https://static.crates.io/crates/unicode-ident/unicode-ident-1.0.24.crate
	test? (
		${TTE_BASE_URI}/v${TTE_TAG}/tiktoken-encodings-v${TTE_TAG%.*}.tar.xz
	)
"
# The encodings cache (tiktoken-encodings-*.tar.xz) holds files named after
# the SHA-1 of their URL. It can be generated from the source directory via:
# grep -Eo 'https://openaipublic.blob[^"]+' tiktoken_ext/openai_public.py | \
# sort -u | while read u; do h=$(echo -n "$u" | sha1sum | awk '{print $1}'); \
# wget -O "$h" "$u" ; done
# Include the license file from the source repo:
# https://github.com/openai/tiktoken/issues/92

LICENSE="MIT"
# Dependent crate licenses
LICENSE+=" Apache-2.0-with-LLVM-exceptions MIT Unicode-3.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="blobfile"

RDEPEND="
	dev-python/regex[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	blobfile? ( dev-python/blobfile[${PYTHON_USEDEP}] )
"
BDEPEND="
	dev-python/setuptools-rust[${PYTHON_USEDEP}]
	test? (
		dev-python/blobfile[${PYTHON_USEDEP}]
	)
"

PATCHES=(
	# test_encoding.py::test_hyp_roundtrip throws ValueError for special tokens
	"${FILESDIR}/tiktoken-0.12.0-special-token-roundtrip.patch"
)

EPYTEST_PLUGINS=(
	hypothesis
	pytest-{asyncio,timeout}
)
distutils_enable_tests pytest

python_test() {
	local -x PATH=${BUILD_DIR}/install/usr/bin:${PATH}
	local -x TIKTOKEN_CACHE_DIR="${WORKDIR}/tiktoken-encodings"

	rm -rf tiktoken || die

	epytest
}
