# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=no
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="AI model dynamic offloader for ComfyUI"
HOMEPAGE="https://github.com/Comfy-Org/comfy-aimdo https://pypi.org/project/comfy-aimdo/"
SRC_URI="https://files.pythonhosted.org/packages/f8/8f/8cd7192a2ae66d20e88288a35ac097565e8a206140c88af8dbf9bcd0a651/comfy_aimdo-0.6.2-cp39-abi3-manylinux2014_x86_64.manylinux_2_17_x86_64.whl"
S="${WORKDIR}"

LICENSE="GPL-3 GPL-2+ BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=sci-ml/pytorch-2.8.0[${PYTHON_SINGLE_USEDEP}]"
BDEPEND="dev-python/installer"

src_unpack() { :; }

python_compile() { :; }

python_install() {
	${EPYTHON} -m installer --destdir="${D}" "${DISTDIR}/${A}" || die
	python_optimize
}
