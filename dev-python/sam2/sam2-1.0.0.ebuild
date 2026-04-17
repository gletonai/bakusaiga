# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..13} )
inherit distutils-r1

DESCRIPTION="SAM 2: Segment Anything in Images and Videos"
HOMEPAGE="https://github.com/facebookresearch/sam2"

# Using a specific commit since no release tags exist
# This is commit from main branch where setup.py has version "1.0"
COMMIT_SHA="2b90b9f5ceec907a1c18123530e92e794ad901a4"
SRC_URI="https://github.com/facebookresearch/sam2/archive/${COMMIT_SHA}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

# CUDA support is optional but recommended for full functionality
IUSE="cuda notebooks +huggingface"

# SAM 2 requires Python >= 3.10
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# Dependencies from setup.py
RDEPEND="
	${PYTHON_DEPS}
	>=sci-ml/pytorch-2.5.1
	>=sci-ml/torchvision-0.20.1
	>=dev-python/numpy-1.24.4[${PYTHON_USEDEP}]
	>=dev-python/tqdm-4.66.1[${PYTHON_USEDEP}]
	>=dev-python/hydra-core-1.3.2
	>=dev-python/iopath-0.1.10
	~dev-python/antlr4-python3-runtime-4.9.3
	>=dev-python/pillow-9.4.0
	huggingface? (
		>=dev-python/huggingface-hub-0.30.0
	)
	notebooks? (
		dev-python/matplotlib[${PYTHON_USEDEP}]
		dev-python/jupyter[${PYTHON_USEDEP}]
		media-libs/opencv[${PYTHON_USEDEP}]
	)
"

DEPEND="
	${RDEPEND}
	dev-python/setuptools[${PYTHON_USEDEP}]
	cuda? (
		dev-util/nvidia-cuda-toolkit
	)
"

BDEPEND="
	${DISTUTILS_DEPS}
"

S="${WORKDIR}/sam2-${COMMIT_SHA}"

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
