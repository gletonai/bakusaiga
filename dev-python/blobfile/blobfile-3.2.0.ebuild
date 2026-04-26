# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Read GCS, ABS and local paths with the same interface"
HOMEPAGE="https://github.com/blobfile/blobfile"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/filelock[${PYTHON_USEDEP}]
	dev-python/lxml[${PYTHON_USEDEP}]
	dev-python/pycryptodomex[${PYTHON_USEDEP}]
	dev-python/urllib3[${PYTHON_USEDEP}]
"

distutils_enable_tests pytest
