# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Resample and coadd astronomical FITS images"
HOMEPAGE="https://www.astromatic.net/software/swarp"
SRC_URI="https://github.com/astromatic/swarp/archive/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="cfitsio doc threads"

RDEPEND="cfitsio? ( sci-libs/cfitsio )"
DEPEND="${RDEPEND}"

PATCHES=( "${FILESDIR}/${P}-c23-prototype.patch" )

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf \
		$(use_with cfitsio) \
		$(use_enable threads)
}

src_install() {
	default
	use doc && dodoc -r doc/.
}
