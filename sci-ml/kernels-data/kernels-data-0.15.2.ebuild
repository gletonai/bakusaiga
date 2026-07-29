# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{12..14} )

RUST_MIN_VER="1.85.0"
CRATES="
	aho-corasick@1.1.4
	autocfg@1.5.0
	displaydoc@0.2.5
	either@1.15.0
	eyre@0.6.12
	form_urlencoded@1.2.2
	heck@0.5.0
	icu_collections@2.2.0
	icu_locale_core@2.2.0
	icu_normalizer@2.2.0
	icu_normalizer_data@2.2.0
	icu_properties@2.2.0
	icu_properties_data@2.2.0
	icu_provider@2.2.0
	idna@1.1.0
	idna_adapter@1.2.2
	indenter@0.3.4
	indoc@2.0.7
	itertools@0.13.0
	itoa@1.0.18
	libc@0.2.186
	litemap@0.8.2
	memchr@2.8.0
	memoffset@0.9.1
	num-traits@0.2.19
	once_cell@1.21.4
	ordered-float@2.10.1
	percent-encoding@2.3.2
	portable-atomic@1.13.1
	potential_utf@0.1.5
	proc-macro2@1.0.106
	pyo3@0.26.0
	pyo3-build-config@0.26.0
	pyo3-ffi@0.26.0
	pyo3-macros@0.26.0
	pyo3-macros-backend@0.26.0
	quote@1.0.45
	regex@1.12.3
	regex-automata@0.4.14
	regex-syntax@0.8.10
	rustversion@1.0.22
	serde@1.0.228
	serde-value@0.7.0
	serde_core@1.0.228
	serde_derive@1.0.228
	serde_json@1.0.149
	smallvec@1.15.1
	stable_deref_trait@1.2.1
	syn@2.0.117
	synstructure@0.13.2
	target-lexicon@0.13.5
	thiserror@1.0.69
	thiserror-impl@1.0.69
	tinystr@0.8.3
	unicode-ident@1.0.24
	unindent@0.2.4
	url@2.5.8
	utf8_iter@1.0.4
	writeable@0.6.3
	yoke@0.8.2
	yoke-derive@0.8.2
	zerofrom@0.1.7
	zerofrom-derive@0.1.7
	zerotrie@0.2.4
	zerovec@0.11.6
	zerovec-derive@0.11.3
	zmij@1.0.21
"

inherit cargo distutils-r1 pypi

DESCRIPTION="Kernels data structures (Python bindings)"
HOMEPAGE="
	https://github.com/huggingface/kernels
	https://pypi.org/project/kernels-data/
"
SRC_URI+="
	${CARGO_CRATE_URIS}
"

S="${WORKDIR}/kernels_data-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

QA_FLAGS_IGNORED="usr/lib.*/py.*/site-packages/kernels_data.*.so"
