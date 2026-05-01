# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit python-r1

DESCRIPTION="Library for programmatic access to and manipulation of MPEG-4 container files"
HOMEPAGE="https://github.com/SteveMarshall/mp4-quicktime"
SRC_URI="https://github.com/SteveMarshall/mp4-quicktime/archive/f677417ab0bc05f1bff759e8d609af155d70efd0.tar.gz -> ${P}.tar.gz"

LICENSE="PSF-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="doc"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="${PYTHON_DEPS}"
DEPEND="${RDEPEND}"

S="${WORKDIR}/mp4-quicktime-f677417ab0bc05f1bff759e8d609af155d70efd0"

DOCS=( README.markdown )

src_install() {
	python_foreach_impl python_domodule atom.py mp4file.py
	python_foreach_impl python_doscript test.py
	python_foreach_impl python_doexe atomtest.py

	if use doc; then
		dodoc README.markdown
	fi
}
