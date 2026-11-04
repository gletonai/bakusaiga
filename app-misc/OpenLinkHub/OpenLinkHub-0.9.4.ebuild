# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd udev

DESCRIPTION="Open source interface for iCUE LINK Hub and other Corsair AIOs, Hubs for Linux"
HOMEPAGE="https://github.com/jurkovic-nikola/OpenLinkHub"

EGO_SUM=(
	"github.com/godbus/dbus/v5 v5.1.0 h1:4KLkAxT3aOY8Li4FRJe/KvhoNFFxo0m6fNuFUO8QJUk="
	"github.com/godbus/dbus/v5 v5.1.0/go.mod h1:xhWf0FNVPg57R7Z0UbKHbJfkEywrmjJnf7w5xrFpKfA="
	"github.com/golang/freetype v0.0.0-20170609003504-e2365dfdc4a0 h1:DACJavvAHhabrF08vX0COfcOBJRhZ8lUbR+ZWIs0Y5g="
	"github.com/golang/freetype v0.0.0-20170609003504-e2365dfdc4a0/go.mod h1:E/TSTwGwJL78qG/PmXZO1EjYhfJinVAhrmmHX6Z8B9k="
	"github.com/sstallion/go-hid v0.14.1 h1:shbZlKqv5fr1KnxwqtLEPGkOoA6OSUWTx9TblegATvc="
	"github.com/sstallion/go-hid v0.14.1/go.mod h1:fPKp4rqx0xuoTV94gwKojsPG++KNKhxuU88goGuGM7I="
	"golang.org/x/crypto v0.58.0 h1:COkYLr4k7nDI4r6QtMML2AfzeIswWHAJthLS6K/M/54="
	"golang.org/x/crypto v0.58.0/go.mod h1:Xh+kl5A+M0gMiWDytH2Hhr5Z7WbNCpv/eB/EFgfSk+w="
	"golang.org/x/image v0.47.0 h1:za/8gVz++PPZqmZJBNSISICN5Rrj5zixP/8K++fgmqo="
	"golang.org/x/image v0.47.0/go.mod h1:IkN5o4A7vq55vXN8FWjjnhg9Rs2GOtffqsSi9mWAKYE="
	"golang.org/x/sys v0.49.0 h1:XbzkgYJHdqh/8m2Uu0W/dQv8nktxx4BFHp1M0gROTXA="
	"golang.org/x/sys v0.49.0/go.mod h1:hNLxWAXmnKAxqDtdwIYC4bM9oQPEecfsnNMuSxOs3og="
	"golang.org/x/text v0.43.0 h1:1QivrlhwAsnMOcqgOdl9my7s9OyZl8O5/UGUTJVXoWc="
	"golang.org/x/text v0.43.0/go.mod h1:hbSIYA/amXcRXTFSZqh8tWHEoqRvvbKPJ2uz/KU+a+s="
)
go-module_set_globals

SRC_URI="https://github.com/jurkovic-nikola/OpenLinkHub/archive/${PV}.tar.gz -> ${P}.tar.gz
	${EGO_SUM_SRC_URI}"

LICENSE="GPL-3 MIT Apache-2.0 BSD-2"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="strip"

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
