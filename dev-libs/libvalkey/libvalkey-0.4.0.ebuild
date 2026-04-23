# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="C client library for Valkey (Redis fork)"
HOMEPAGE="https://github.com/valkey-io/libvalkey"
SRC_URI="https://github.com/valkey-io/libvalkey/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD"
SLOT="0/$(ver_cut 1-2)"
KEYWORDS="~amd64 ~arm64"
IUSE="examples ssl static-libs test"
RESTRICT="!test? ( test )"

DEPEND="ssl? ( dev-libs/openssl:= )"
RDEPEND="${DEPEND}"
BDEPEND="test? ( dev-db/valkey )"

src_configure() {
	local mycmakeargs=(
		-DENABLE_TLS=$(usex ssl)
		-DENABLE_THREADS=ON
		-DDISABLE_TESTS=$(usex test OFF ON)
		-DENABLE_EXAMPLES=OFF
		-DBUILD_SHARED_LIBS=ON
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install

	if ! use static-libs; then
		find "${ED}" -name '*.a' -delete || die
	fi

	local DOCS=( CHANGELOG.md README.md )
	use examples && DOCS+=( examples )
	einstalldocs
}