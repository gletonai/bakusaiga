# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit desktop distutils-r1

DESCRIPTION="Python/TkInter application for reading and displaying MP4/MOV box structures"
HOMEPAGE="https://github.com/essential61/mp4analyser"
SRC_URI="https://github.com/essential61/mp4analyser/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="doc"

RDEPEND="
	|| (
		dev-lang/python:3.14[tk]
		dev-lang/python:3.13[tk]
	)
"

# Prevent distutils-r1 from auto-installing README.md
DOCS=()

PATCHES=(
	"${FILESDIR}/fix-tree-selection.patch"
)

src_prepare() {
	# Provide pyproject.toml since upstream tag tarball lacks it
	cp "${FILESDIR}/pyproject.toml" pyproject.toml || die
	distutils-r1_src_prepare
}

python_install_all() {
	distutils-r1_python_install_all

	# Install the main script as /usr/bin/mp4analyser
	# (prepend shebang since upstream omits it)
	sed -e '1i#!/usr/bin/env python3' "${S}/mp4analyser.py" > "${T}/mp4analyser" || die
	dobin "${T}/mp4analyser"

	# Install .desktop entry
	domenu "${FILESDIR}/mp4analyser.desktop"

	if use doc; then
		dodoc "${S}/README.md"
		dodoc -r "${S}/images"
	fi
}
