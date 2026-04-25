# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..13} )
inherit distutils-r1 git-r3

DESCRIPTION="SAM 2: Segment Anything in Images and Videos"
HOMEPAGE="https://github.com/facebookresearch/sam2"
EGIT_REPO_URI="https://github.com/facebookresearch/sam2.git"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS=""

# CUDA support is optional but recommended for full functionality
IUSE="cuda notebooks"

# SAM 2 requires Python >= 3.10
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# Dependencies from setup.py
RDEPEND="
	${PYTHON_DEPS}
	>=sci-ml/pytorch-2.5.1[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchvision-0.20.1[${PYTHON_SINGLE_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/numpy-1.24.4[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4.66.1[${PYTHON_USEDEP}]
		>=dev-python/hydra-core-1.3.2[${PYTHON_USEDEP}]
		>=dev-python/iopath-0.1.10[${PYTHON_USEDEP}]
		>=dev-python/pillow-9.4.0[${PYTHON_USEDEP}]
	')
	notebooks? (
		media-libs/opencv[python]
		$(python_gen_cond_dep '
			dev-python/matplotlib[${PYTHON_USEDEP}]
			dev-python/jupyter[${PYTHON_USEDEP}]
		')
	)
"

DEPEND="
	${RDEPEND}
	$(python_gen_cond_dep '
		dev-python/setuptools[${PYTHON_USEDEP}]
	')
	cuda? (
		dev-util/nvidia-cuda-toolkit
	)
"

BDEPEND="
	${DISTUTILS_DEPS}
"

src_configure() {
	# Configure CUDA build behavior
	# SAM2_BUILD_CUDA=1 to attempt CUDA extension build
	# SAM2_BUILD_ALLOW_ERRORS=1 to allow build even if CUDA fails
	# (SAM 2 still works without CUDA, just with limited post-processing)
	if use cuda; then
		export SAM2_BUILD_CUDA=1
		export SAM2_BUILD_ALLOW_ERRORS=0
	else
		export SAM2_BUILD_CUDA=0
		export SAM2_BUILD_ALLOW_ERRORS=1
	fi
	distutils-r1_src_configure
}

src_compile() {
	# CUDA compilation happens during the build
	distutils-r1_src_compile
}

pkg_postinst() {
	einfo "SAM 2 (live/git version) has been installed."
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
