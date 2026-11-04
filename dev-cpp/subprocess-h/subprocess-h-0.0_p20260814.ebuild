# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Single-header C++ library for creating subprocesses"
HOMEPAGE="https://github.com/sheredom/subprocess.h"
SRC_URI="https://github.com/sheredom/subprocess.h/archive/0d76f78ff8b56d1240ffe6571d689c5e26299527.tar.gz
	-> ${P}.tar.gz"
S="${WORKDIR}/subprocess.h-0d76f78ff8b56d1240ffe6571d689c5e26299527"

LICENSE="Unlicense"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	insinto /usr/include
	doins subprocess.h
}
