# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd udev

DESCRIPTION="Open source interface for iCUE LINK Hub and other Corsair AIOs, Hubs for Linux"
HOMEPAGE="https://github.com/jurkovic-nikola/OpenLinkHub"

LICENSE="GPL-3 MIT Apache-2.0 BSD-2"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="strip network-sandbox"

EGO_SUM=(
	"github.com/godbus/dbus/v5 v5.1.0 h1:4KLkAxT3aOY8Li4FRJe/KvhoNFFxo0m6fNuFUO8QJUk="
	"github.com/godbus/dbus/v5 v5.1.0/go.mod h1:xhWf0FNVPg57R7Z0UbKHbJfkEywrmjJnf7w5xrFpKfA="
	"github.com/golang/freetype v0.0.0-20170609003504-e2365dfdc4a0 h1:DACJavvAHhabrF08vX0COfcOBJRhZ8lUbR+ZWIs0Y5g="
	"github.com/golang/freetype v0.0.0-20170609003504-e2365dfdc4a0/go.mod h1:E/TSTwGwJL78qG/PmXZO1EjYhfJinVAhrmmHX6Z8B9k="
	"github.com/sstallion/go-hid v0.14.1 h1:shbZlKqv5fr1KnxwqtLEPGkOoA6OSUWTx9TblegATvc="
	"github.com/sstallion/go-hid v0.14.1/go.mod h1:fPKp4rqx0xuoTV94gwKojsPG++KNKhxuU88goGuGM7I="
	"golang.org/x/image v0.38.0 h1:5l+q+Y9JDC7mBOMjo4/aPhMDcxEptsX+Tt3GgRQRPuE="
	"golang.org/x/image v0.38.0/go.mod h1:/3f6vaXC+6CEanU4KJxbcUZyEePbyKbaLoDOe4ehFYY="
	"golang.org/x/sys v0.32.0 h1:s77OFDvIQeibCmezSnk/q6iAfkdiQaJi4VzroCFrN20="
	"golang.org/x/sys v0.32.0/go.mod h1:BJP2sWEmIv4KK5OTEluFJCKSidICx8ciO85XgH3Ak8k="
	"golang.org/x/sys v0.42.0 h1:omrd2nAlyT5ESRdCLYdm3+fMfNFE/+Rf4bDIQImRJeo="
	"golang.org/x/sys v0.42.0/go.mod h1:4GL1E5IUh+htKOUEOaiffhrAeqysfVGipDYzABqnCmw="
	"golang.org/x/text v0.35.0 h1:JOVx6vVDFokkpaq1AEptVzLTpDe9KGpj5tR4/X+ybL8="
	"golang.org/x/text v0.35.0/go.mod h1:khi/HExzZJ2pGnjenulevKNX1W67CUy0AsXcNubPGCA="
)
go-module_set_globals

SRC_URI="https://github.com/jurkovic-nikola/OpenLinkHub/archive/${PV}.tar.gz -> ${P}.tar.gz
	${EGO_SUM_SRC_URI}"

DEPEND="virtual/libudev"
RDEPEND="acct-group/openlinkhub
	acct-user/openlinkhub
	virtual/libudev
	virtual/udev
	sys-apps/usbutils
	media-video/pipewire"
BDEPEND="virtual/pkgconfig"

PATCHES=(
	"${FILESDIR}"/path-fixes.patch
)

src_prepare() {
	default
	sed -i -e "s|ExecStart=/opt/OpenLinkHub/OpenLinkHub|ExecStart=/usr/bin/OpenLinkHub|" \
		-e "s|WorkingDirectory=/opt/OpenLinkHub|WorkingDirectory=/var/lib/openlinkhub|" \
		-e "s|After=sleep.target|After=sleep.target systemd-udevd.service|" \
		OpenLinkHub.service || die
}

src_compile() {
	CGO_CFLAGS_ALLOW='-fno-strict-overflow' ego build .
}

src_install() {
	dobin OpenLinkHub

	# Static web assets resolved via WorkingDirectory
	insinto /var/lib/openlinkhub
	doins -r static web

	# Database and config in /etc per FHS, protected on reinstall
	insinto /etc/OpenLinkHub
	doins -r database
	newins "${FILESDIR}"/config.json config.json

	# Log directory
	keepdir /var/log/openlinkhub

	fperms 750 /var/lib/openlinkhub
	fowners openlinkhub:openlinkhub /var/lib/openlinkhub
	fowners -R openlinkhub:openlinkhub /etc/OpenLinkHub
	fowners openlinkhub:openlinkhub /var/log/openlinkhub

	dodoc README.md CHANGELOG.md

	udev_dorules 99-openlinkhub.rules
	newinitd "${FILESDIR}"/OpenLinkHub.initd OpenLinkHub
	systemd_dounit OpenLinkHub.service
}

pkg_postinst() {
	udev_reload

	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "Restart the service or replug Corsair devices after first install"
		elog "so udev rules take effect:"
		elog "  rc-service OpenLinkHub restart"
	fi
}

pkg_postrm() {
	udev_reload
}
