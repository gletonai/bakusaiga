# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

PYPI_VERIFY_REPO="libvalkey-py"

inherit distutils-r1 pypi

DESCRIPTION="Python C extension wrapping libvalkey for Valkey protocol parsing"
HOMEPAGE="https://github.com/valkey-io/libvalkey-py"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="dev-libs/libvalkey:="

distutils_enable_tests pytest
