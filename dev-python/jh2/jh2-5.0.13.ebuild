# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..14} )

inherit distutils-r1 pypi

DESCRIPTION="Pure-Python HTTP/2 framing implementation (h2 bindings)"
HOMEPAGE="https://github.com/python-hyper/jh2 https://pypi.org/project/jh2/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"