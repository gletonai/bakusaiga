# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=pdm-backend
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Signatures for Python code — extract, analyze, and transform API signatures"
HOMEPAGE="https://mkdocstrings.github.io/griffe/ https://pypi.org/project/griffe/"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/colorama[${PYTHON_USEDEP}]
"
