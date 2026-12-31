# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE FIDO mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/FIDO/kernels/spk/fido.bsp
	https://naif.jpl.nasa.gov/pub/naif/FIDO/kernels/fk/DSN_topo.tf
	https://naif.jpl.nasa.gov/pub/naif/FIDO/kernels/fk/fido.tf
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
		"${DISTDIR}"/fido.bsp \
		"${DISTDIR}"/DSN_topo.tf \
		"${DISTDIR}"/fido.tf
}
