# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Single-header C++ library for creating subprocesses"
HOMEPAGE="https://github.com/sheredom/subprocess.h"
SRC_URI="https://github.com/sheredom/subprocess.h/archive/dd21826d00b680e4ca0565f447ae4ef313fc4560.tar.gz
	-> ${P}.tar.gz"
S="${WORKDIR}/subprocess.h-dd21826d00b680e4ca0565f447ae4ef313fc4560"

LICENSE="Unlicense"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	insinto /usr/include
	doins subprocess.h
}
