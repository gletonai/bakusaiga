# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=no
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Fast kernel library for ComfyUI"
HOMEPAGE="https://github.com/Comfy-Org/comfy-kitchen https://pypi.org/project/comfy-kitchen/"
SRC_URI="https://files.pythonhosted.org/packages/d6/04/7c4827bad63531b7194cdb4372146850fd27e9dfdc3d389198c619869c23/comfy_kitchen-0.2.43-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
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
