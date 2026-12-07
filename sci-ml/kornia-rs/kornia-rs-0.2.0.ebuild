# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=no
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Low level computer vision implementations in Rust for Kornia"
HOMEPAGE="https://github.com/kornia/kornia-rs https://pypi.org/project/kornia-rs/"
SRC_URI="
	https://files.pythonhosted.org/packages/1b/01/05a31ef5ed358f9a086626718fb7bafba4a5f60e408ec1bb2309ba307779/kornia_rs-0.2.0-cp312-cp312-manylinux_2_17_x86_64.manylinux2014_x86_64.whl
	https://files.pythonhosted.org/packages/eb/4c/b7f9a36a6fe174069c9a6f2f6debea49e7c992dcbb8a768a217303ef1b49/kornia_rs-0.2.0-cp313-cp313-manylinux_2_17_x86_64.manylinux2014_x86_64.whl
	https://files.pythonhosted.org/packages/99/5b/eda16fb41f2321bbb227e53350bad5d1302100dbadb0386f6b1cdac9075b/kornia_rs-0.2.0-cp314-cp314-manylinux_2_17_x86_64.manylinux2014_x86_64.whl
"
S="${WORKDIR}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=dev-python/numpy-1.21[${PYTHON_USEDEP}]"
BDEPEND="dev-python/installer"

src_unpack() { :; }

python_compile() { :; }

python_install() {
	local py=${EPYTHON#python}
	py=${py/./}
	local wheel="${DISTDIR}/kornia_rs-${PV}-cp${py}-cp${py}-manylinux_2_17_x86_64.manylinux2014_x86_64.whl"
	[[ -f ${wheel} ]] || die "no kornia-rs wheel for ${EPYTHON}"
	${EPYTHON} -m installer --destdir="${D}" "${wheel}" || die
	python_optimize
}
