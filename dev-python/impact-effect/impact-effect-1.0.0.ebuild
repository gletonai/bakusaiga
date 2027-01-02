# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Python port of the Collins et al. Earth Impact Effects model"
HOMEPAGE="https://pypi.org/project/ImpactEffect/"
SRC_URI="https://files.pythonhosted.org/packages/50/e0/af51d2dc36cfd5b4c424c519037cc3af0e9a29ecbec070be8102b534b0ed/ImpactEffect-1.0.0.tar.gz"
S="ImpactEffect-1.0.0"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
