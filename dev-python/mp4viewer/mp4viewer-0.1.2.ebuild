# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="ISO base media file format viewer written in Python"
HOMEPAGE="
	https://github.com/amarghosh/mp4viewer
	https://pypi.org/project/mp4viewer/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="doc gui"

RDEPEND="
	gui? ( dev-python/pygobject[${PYTHON_SINGLE_USEDEP}] )
"

DOCS=( README.md )

PATCHES=(
	"${FILESDIR}/add-entry-point.patch"
)

distutils_enable_tests pytest

python_install_all() {
	distutils-r1_python_install_all
	if use doc; then
		dodoc -r images
	fi
	if use gui; then
		domenu "${FILESDIR}/mp4viewer.desktop"
	fi
}
