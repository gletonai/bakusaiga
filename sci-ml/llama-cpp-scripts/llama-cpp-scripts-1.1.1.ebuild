# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit python-single-r1

DESCRIPTION="llama.cpp's Hugging Face to GGUF conversion scripts"
HOMEPAGE="https://github.com/ggml-org/llama.cpp"
SRC_URI="https://github.com/ggml-org/llama.cpp/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/llama.cpp-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	${PYTHON_DEPS}
	sci-ml/llama-cpp
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	sci-ml/transformers[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
	')
"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

pkg_setup() {
	python-single-r1_pkg_setup
}

# Scripts only; llama.cpp's stub Makefile intentionally aborts the default
# src_compile, which would otherwise run it.
src_compile() {
	:
}

src_install() {
	insinto /usr/share/llama-cpp-scripts
	doins convert_hf_to_gguf.py
	doins -r conversion gguf-py

	cat > "${T}/llama-convert-hf-to-gguf" <<-EOF || die
		#!/bin/sh
		exec "${EPYTHON}" /usr/share/llama-cpp-scripts/convert_hf_to_gguf.py "\$@"
	EOF
	dobin "${T}/llama-convert-hf-to-gguf"
}

pkg_postinst() {
	elog "Convert a merged Hugging Face checkpoint with:"
	elog "  llama-convert-hf-to-gguf <model-dir> --outfile model.gguf --outtype bf16"
	elog "Quantize the result with llama-quantize (installed with sci-ml/llama-cpp)."
	elog "Models with a SentencePiece tokenizer additionally need PyPI's"
	elog "sentencepiece, which is not packaged in this overlay."
}
