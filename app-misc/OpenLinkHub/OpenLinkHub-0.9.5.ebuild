# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd udev

DESCRIPTION="Open source interface for iCUE LINK Hub and other Corsair AIOs, Hubs for Linux"
HOMEPAGE="https://github.com/jurkovic-nikola/OpenLinkHub"

SRC_URI="https://github.com/jurkovic-nikola/OpenLinkHub/archive/${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/gletonai/distfiles/releases/download/${P}-deps/${P}-deps.tar.xz"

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
