# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

DESCRIPTION="Python C extension wrapping libvalkey for Valkey protocol parsing"
HOMEPAGE="https://github.com/valkey-io/libvalkey-py"
SRC_URI="https://github.com/valkey-io/libvalkey-py/archive/v${PV}.tar.gz -> ${P}.gh.tar.gz"

S="${WORKDIR}/libvalkey-py-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="test"
RESTRICT="!test? ( test )"

DEPEND="dev-libs/libvalkey:="
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/${P}-system-libvalkey.patch"
)

distutils_enable_tests pytest