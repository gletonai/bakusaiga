# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE trans-Neptunian object satellite SPK kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20000617_jpl082_20230601.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20000617_jpl082_20230601.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20050000_jpl043_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20050000_jpl043_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20090482_jpl043_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20090482_jpl043_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20120347_jpl025_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20120347_jpl025_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20136199_jpl080_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20136199_jpl080_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20469705_jpl009_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20469705_jpl009_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20612095_jpl006_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20612095_jpl006_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20612687_jpl008_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_20612687_jpl008_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_53031823_jpl010_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_53031823_jpl010_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_53092511_jpl005_20220908.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001_53092511_jpl005_20220908.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001b_20136108_jpl110_20221014.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/tno/tnosat_v001b_20136108_jpl110_20221014.cmt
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
		"${DISTDIR}"/tnosat_v001_20000617_jpl082_20230601.bsp \
		"${DISTDIR}"/tnosat_v001_20000617_jpl082_20230601.cmt \
		"${DISTDIR}"/tnosat_v001_20050000_jpl043_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_20050000_jpl043_20220908.cmt \
		"${DISTDIR}"/tnosat_v001_20090482_jpl043_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_20090482_jpl043_20220908.cmt \
		"${DISTDIR}"/tnosat_v001_20120347_jpl025_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_20120347_jpl025_20220908.cmt \
		"${DISTDIR}"/tnosat_v001_20136199_jpl080_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_20136199_jpl080_20220908.cmt \
		"${DISTDIR}"/tnosat_v001_20469705_jpl009_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_20469705_jpl009_20220908.cmt \
		"${DISTDIR}"/tnosat_v001_20612095_jpl006_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_20612095_jpl006_20220908.cmt \
		"${DISTDIR}"/tnosat_v001_20612687_jpl008_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_20612687_jpl008_20220908.cmt \
		"${DISTDIR}"/tnosat_v001_53031823_jpl010_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_53031823_jpl010_20220908.cmt \
		"${DISTDIR}"/tnosat_v001_53092511_jpl005_20220908.bsp \
		"${DISTDIR}"/tnosat_v001_53092511_jpl005_20220908.cmt \
		"${DISTDIR}"/tnosat_v001b_20136108_jpl110_20221014.bsp \
		"${DISTDIR}"/tnosat_v001b_20136108_jpl110_20221014.cmt
}
