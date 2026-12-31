# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE LUNARORBITER mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/spk/lo1_ssd_lp150q.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/spk/lo2_ssd_lp150q.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/spk/lo3_ssd_lp150q.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/spk/lo4_ssd_lp150q.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/spk/lo4_ssd_lp150q_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/spk/lo5_ssd_lp150q.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/sclk/lo1_fict.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/sclk/lo2_fict.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/sclk/lo3_fict.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/sclk/lo4_fict.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/sclk/lo5_fict.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUNARORBITER/kernels/fk/lo_naif_ids.tf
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
		"${DISTDIR}"/lo1_ssd_lp150q.bsp \
		"${DISTDIR}"/lo2_ssd_lp150q.bsp \
		"${DISTDIR}"/lo3_ssd_lp150q.bsp \
		"${DISTDIR}"/lo4_ssd_lp150q.bsp \
		"${DISTDIR}"/lo4_ssd_lp150q_v2.bsp \
		"${DISTDIR}"/lo5_ssd_lp150q.bsp \
		"${DISTDIR}"/lo1_fict.tsc \
		"${DISTDIR}"/lo2_fict.tsc \
		"${DISTDIR}"/lo3_fict.tsc \
		"${DISTDIR}"/lo4_fict.tsc \
		"${DISTDIR}"/lo5_fict.tsc \
		"${DISTDIR}"/lo_naif_ids.tf
}
