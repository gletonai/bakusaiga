# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE ARTEMIS mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/ARTEMIS/kernels/spk/art002_rec_260402_260410_jsc_bet_revf.bsp
	https://naif.jpl.nasa.gov/pub/naif/ARTEMIS/kernels/spk/art002_rec_260402_260410_jsc_bet_revf.cmt
	https://naif.jpl.nasa.gov/pub/naif/ARTEMIS/kernels/spk/art002_rec_260402_260410_jsc_bet_revf_gapfill.bsp
	https://naif.jpl.nasa.gov/pub/naif/ARTEMIS/kernels/spk/art002_rec_260402_260410_jsc_bet_revf_gapfill.cmt
"

S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

RDEPEND="sci-astronomy/spice-kernels sci-astronomy/spice-kernels-common"

src_unpack() {
	:;
}

src_install() {
	insinto /usr/share/spice/kernels
	doins \
		"${DISTDIR}"/art002_rec_260402_260410_jsc_bet_revf.bsp \
		"${DISTDIR}"/art002_rec_260402_260410_jsc_bet_revf.cmt \
		"${DISTDIR}"/art002_rec_260402_260410_jsc_bet_revf_gapfill.bsp \
		"${DISTDIR}"/art002_rec_260402_260410_jsc_bet_revf_gapfill.cmt
}
