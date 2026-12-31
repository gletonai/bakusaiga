# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Magellan Venus orbital mission windows"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav_2006/mgn_cycle1_grav.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav_2006/mgn_cycle2_grav.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav_2006/mgn_cycle3_grav.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav_2006/mgn_cycle4_grav.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav_2006/mgn_cycle5_grav.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav_2006/mgn_cycle6_grav.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c1-a.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c1-b.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c1-c.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c1-d.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c2-a.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c2-b.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c2-c.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c3-a.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c3-b.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c3-c.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c6-a.bsp
	https://naif.jpl.nasa.gov/pub/naif/MGN/kernels/spk/jplgrav/mgn_c6-bistatic.bsp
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
		"${DISTDIR}"/mgn_cycle1_grav.bsp \
		"${DISTDIR}"/mgn_cycle2_grav.bsp \
		"${DISTDIR}"/mgn_cycle3_grav.bsp \
		"${DISTDIR}"/mgn_cycle4_grav.bsp \
		"${DISTDIR}"/mgn_cycle5_grav.bsp \
		"${DISTDIR}"/mgn_cycle6_grav.bsp \
		"${DISTDIR}"/mgn_c1-a.bsp \
		"${DISTDIR}"/mgn_c1-b.bsp \
		"${DISTDIR}"/mgn_c1-c.bsp \
		"${DISTDIR}"/mgn_c1-d.bsp \
		"${DISTDIR}"/mgn_c2-a.bsp \
		"${DISTDIR}"/mgn_c2-b.bsp \
		"${DISTDIR}"/mgn_c2-c.bsp \
		"${DISTDIR}"/mgn_c3-a.bsp \
		"${DISTDIR}"/mgn_c3-b.bsp \
		"${DISTDIR}"/mgn_c3-c.bsp \
		"${DISTDIR}"/mgn_c6-a.bsp \
		"${DISTDIR}"/mgn_c6-bistatic.bsp
}
