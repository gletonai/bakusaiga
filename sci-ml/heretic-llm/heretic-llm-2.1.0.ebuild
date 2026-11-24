# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
# ::guru's langdetect and questionary are python3_{13..14} only, so the
# 3.12 branch upstream declares cannot resolve on Gentoo.
PYTHON_COMPAT=( python3_{13..14} )
DISTUTILS_SINGLE_IMPL=1
inherit distutils-r1

DESCRIPTION="Fully automatic censorship removal for language models"
HOMEPAGE="
	https://github.com/p-e-w/heretic
	https://pypi.org/project/heretic-llm/
"
SRC_URI="https://github.com/p-e-w/heretic/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.gh.tar.gz"
S="${WORKDIR}/heretic-${PV}"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda doc"

RDEPEND="
	>=sci-ml/accelerate-1.15.0[${PYTHON_SINGLE_USEDEP}]
	sci-ml/bitsandbytes[cuda?,${PYTHON_SINGLE_USEDEP}]
	sci-ml/datasets[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/huggingface_hub-1.33.0[${PYTHON_SINGLE_USEDEP}]
	sci-ml/kernels[${PYTHON_SINGLE_USEDEP}]
	dev-python/lm-eval[${PYTHON_SINGLE_USEDEP}]
	dev-python/optuna[${PYTHON_SINGLE_USEDEP}]
	sci-ml/peft[${PYTHON_SINGLE_USEDEP}]
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	sci-ml/torchvision[${PYTHON_SINGLE_USEDEP}]
	sci-ml/transformers[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/immutabledict[${PYTHON_USEDEP}]
		dev-python/langdetect[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/psutil[${PYTHON_USEDEP}]
		dev-python/py-cpuinfo[${PYTHON_USEDEP}]
		dev-python/pydantic-settings[${PYTHON_USEDEP}]
		dev-python/questionary[${PYTHON_USEDEP}]
		dev-python/rich[${PYTHON_USEDEP}]
		dev-python/tomli-w[${PYTHON_USEDEP}]
		dev-python/tqdm[${PYTHON_USEDEP}]
	')
"

DEPEND="
	cuda? ( dev-util/nvidia-cuda-toolkit )
"

BDEPEND="
	$(python_gen_cond_dep '
		dev-python/uv-build[${PYTHON_USEDEP}]
	')
"

src_install() {
	distutils-r1_src_install
	if use doc; then
		dodoc README.md
	fi
}
