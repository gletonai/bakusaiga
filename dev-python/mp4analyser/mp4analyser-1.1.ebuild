# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

DESCRIPTION="Python/TkInter application for reading and displaying MP4/MOV box structures"
HOMEPAGE="https://github.com/essential61/mp4analyser"
SRC_URI="https://github.com/essential61/mp4analyser/archive/refs/tags/1.1.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="doc"

RDEPEND="
	dev-lang/python[tk]
"

DOCS=( README.md )

python_install_all() {
	distutils-r1_python_install_all

	# Install the main script as /usr/bin/mp4analyser
	dobin mp4analyser.py

	# Rename to proper launcher name
	mv "${ED}/usr/bin/mp4analyser.py" "${ED}/usr/bin/mp4analyser" || die

	# Install .desktop entry
	domenu "${FILESDIR}/mp4analyser.desktop"

	if use doc; then
		dodoc -r images
	fi
}
