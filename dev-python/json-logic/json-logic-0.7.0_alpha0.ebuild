# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

MY_PV="0.7.0a0"
DESCRIPTION="Small, extendable logic engine that parses JSON into logic operations"
HOMEPAGE="
	https://github.com/nickvdp/json-logic-py
	https://pypi.org/project/json-logic/
"
SRC_URI="https://files.pythonhosted.org/packages/source/j/json-logic/json_logic-${MY_PV}.tar.gz"
S="${WORKDIR}/json_logic-${MY_PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/six[${PYTHON_USEDEP}]
"

distutils_enable_tests unittest
