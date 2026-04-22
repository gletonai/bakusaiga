# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )
inherit distutils-r1

DESCRIPTION="Python client for Valkey (Redis fork)"
HOMEPAGE="https://github.com/valkey-io/valkey-py"
SRC_URI="https://github.com/valkey-io/valkey-py/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="libvalkey ocsp"

RDEPEND="
	dev-python/async-timeout[${PYTHON_USEDEP}]
	libvalkey? ( >=dev-python/libvalkey-4.0.1[${PYTHON_USEDEP}] )
	ocsp? (
		>=dev-python/cryptography-43.0.0[${PYTHON_USEDEP}]
		>=dev-python/pyopenssl-23.2.1[${PYTHON_USEDEP}]
		>=dev-python/requests-2.31.0[${PYTHON_USEDEP}]
	)
"

BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
	dev-python/setuptools-scm[${PYTHON_USEDEP}]
"

S="${WORKDIR}/valkey-py-${PV}"

distutils_enable_tests pytest