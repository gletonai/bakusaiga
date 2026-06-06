# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..14} )

inherit distutils-r1 pypi

DESCRIPTION="HTTP/3-ready requests fork with connection multiplexing"
HOMEPAGE="https://github.com/youknowone/niquests https://pypi.org/project/niquests/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/charset-normalizer-2[${PYTHON_USEDEP}]
	>=dev-python/urllib3-future-2.13.903[${PYTHON_USEDEP}]
	>=dev-python/wassima-1.0.1[${PYTHON_USEDEP}]
"
BDEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"