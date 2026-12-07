# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=no
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Simple and tiny yield-based trampoline implementation"
HOMEPAGE="https://gitlab.com/ferreum/trampoline https://pypi.org/project/trampoline/"
SRC_URI="https://files.pythonhosted.org/packages/73/54/d2805324fb746d8da86d3844bee4f55c0cfd6c136de61b713772d44c5bea/${P}-py3-none-any.whl"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="dev-python/installer"

src_unpack() { :; }

python_compile() { :; }

python_install() {
	${EPYTHON} -m installer --destdir="${D}" "${DISTDIR}/${A}" || die
	python_optimize
}
