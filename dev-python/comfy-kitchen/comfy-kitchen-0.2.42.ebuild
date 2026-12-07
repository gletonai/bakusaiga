# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=no
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Fast kernel library for ComfyUI"
HOMEPAGE="https://github.com/Comfy-Org/comfy-kitchen https://pypi.org/project/comfy-kitchen/"
SRC_URI="https://files.pythonhosted.org/packages/b7/ad/cab58069ca595e350f786072e0f6e0d0ab980857a9c6faeb9ede3dfafa03/comfy_kitchen-0.2.42-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
S="${WORKDIR}"

LICENSE="Apache-2.0 BSD"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda"

RDEPEND="
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
	cuda? ( dev-util/nvidia-cuda-toolkit:= )
"
BDEPEND="dev-python/installer"

src_unpack() { :; }

python_compile() { :; }

python_install() {
	${EPYTHON} -m installer --destdir="${D}" "${DISTDIR}/${A}" || die
	python_optimize
}
