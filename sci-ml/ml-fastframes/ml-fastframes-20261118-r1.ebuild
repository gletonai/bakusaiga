# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Interactive-latency autoregressive video diffusion (FastFrames)"
HOMEPAGE="
	https://github.com/apple-aiml-research/ml-fastframes
	https://apple-aiml-research.github.io/ml-fastframes/
"

COMMIT="a65c59240e01cf1de86197fa771ca09b38cf592a"
SRC_URI="https://github.com/apple-aiml-research/ml-fastframes/archive/${COMMIT}.tar.gz
	-> ${P}.gh.tar.gz"
S="${WORKDIR}/ml-fastframes-${COMMIT}"

LICENSE="Apache-2.0 Apple-Sample-Code"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/einops[${PYTHON_USEDEP}]
		dev-python/ftfy[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		dev-python/regex[${PYTHON_USEDEP}]
		sci-ml/safetensors[${PYTHON_USEDEP}]
	')
	sci-ml/huggingface_hub[${PYTHON_SINGLE_USEDEP}]
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchvision[${PYTHON_SINGLE_USEDEP}]
	sci-ml/transformers[torch,${PYTHON_SINGLE_USEDEP}]
"

PATCHES=(
	"${FILESDIR}/fastframes-add-frames-option.patch"
	"${FILESDIR}/fastframes-use-cpu-text-encoder.patch"
	"${FILESDIR}/fastframes-add-device-option.patch"
)

src_install() {
	distutils-r1_src_install

	python_newscript "${S}/scripts/generate.py" fastframes-generate
	newbin "${FILESDIR}/fastframes-fetch-models" fastframes-fetch-models

	dodoc ACKNOWLEDGEMENTS LICENSE README.md
}

pkg_postinst() {
	elog "Model weights are not distributed with this package. Fetch them with:"
	elog "  fastframes-fetch-models [DIR]"
	elog "FastFrames-S weights are licensed under apple-amlr, Wan2.1's under Apache-2.0."
	elog "The text encoder runs on the CPU to save VRAM; export FASTFRAMES_TEXT_ENCODER=cuda to move it back."
}
