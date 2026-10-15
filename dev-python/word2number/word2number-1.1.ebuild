# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Convert numbers to their English word representation"
HOMEPAGE="
	https://github.com/akshaynagpal/w2n
	https://pypi.org/project/word2number/
"
SRC_URI="https://files.pythonhosted.org/packages/4a/29/a31940c848521f0725f0df6b25dca8917f13a2025b0e8fcbe5d0457e45e6/word2number-${PV}.zip"
S="${WORKDIR}/word2number-${PV}"

BDEPEND="app-arch/unzip"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"
