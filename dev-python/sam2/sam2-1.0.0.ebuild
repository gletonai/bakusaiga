# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
DISTUTILS_EXT=1

inherit distutils-r1

DESCRIPTION="SAM 2: Segment Anything in Images and Videos"
HOMEPAGE="https://github.com/facebookresearch/sam2"

COMMIT_SHA="2b90b9f5ceec907a1c18123530e92e794ad901a4"
SRC_URI="https://github.com/facebookresearch/sam2/archive/${COMMIT_SHA}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

IUSE="cuda huggingface notebooks"

RDEPEND="
	>=sci-ml/pytorch-2.5.1[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchvision-0.20.1[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.24.4[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.66.1[${PYTHON_USEDEP}]
		>=dev-python/hydra-core-1.3.2[${PYTHON_USEDEP}]
		>=dev-python/iopath-0.1.10[${PYTHON_USEDEP}]
		~dev-python/antlr4-python3-runtime-4.9.3[${PYTHON_USEDEP}]
		>=dev-python/pillow-9.4.0[${PYTHON_USEDEP}]
	')
	huggingface? (
		$(python_gen_cond_dep '>=dev-python/huggingface-hub-0.30.0[${PYTHON_USEDEP}]')
	)
	notebooks? (
		media-libs/opencv[python]
		$(python_gen_cond_dep '
			dev-python/matplotlib[${PYTHON_USEDEP}]
			dev-python/jupyter[${PYTHON_USEDEP}]
		')
	)
"
DEPEND="${RDEPEND}
	$(python_gen_cond_dep '
		dev-python/setuptools[${PYTHON_USEDEP}]
	')
	cuda? ( dev-util/nvidia-cuda-toolkit )
"
BDEPEND="${DISTUTILS_DEPS}"

S="${WORKDIR}/sam2-${COMMIT_SHA}"

src_configure() {
	if use cuda; then
		export SAM2_BUILD_CUDA=1
		export SAM2_BUILD_ALLOW_ERRORS=0
	else
		export SAM2_BUILD_CUDA=0
		export SAM2_BUILD_ALLOW_ERRORS=1
	fi
	distutils-r1_src_configure
}

python_install_all() {
	distutils-r1_python_install_all

	keepdir /usr/share/sam2/checkpoints
	fperms 755 /usr/share/sam2/checkpoints
}

pkg_postinst() {
	einfo "SAM 2 has been installed."
	einfo ""
	einfo "To download model checkpoints, use:"
	einfo "  cd /usr/share/sam2/checkpoints"
	einfo "  python -c 'from sam2.build_sam import build_sam2; build_sam2()'"
	einfo "  (or download manually from https://github.com/facebookresearch/sam2#model-checkpoints)"
	einfo ""
	if ! use cuda; then
		einfo "Note: Built without CUDA support. Some post-processing features may be limited."
		einfo "      Rebuild with USE=cuda for full functionality."
	fi
}