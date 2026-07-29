# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd

DESCRIPTION="Simple HTTP-based pub-sub notification service"
HOMEPAGE="https://ntfy.sh"

SRC_URI="
	amd64? ( https://github.com/binwiederhier/ntfy/releases/download/v${PV}/ntfy_${PV}_linux_amd64.tar.gz )
	arm64? ( https://github.com/binwiederhier/ntfy/releases/download/v${PV}/ntfy_${PV}_linux_arm64.tar.gz )
"

S="${WORKDIR}/ntfy-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
QA_PREBUILT="usr/bin/ntfy"

RDEPEND="
	acct-group/ntfy
	acct-user/ntfy
"

RESTRICT="bindist mirror strip test"

src_unpack() {
	default
	# Rename arch-specific dir to match our S
	mv "${WORKDIR}"/ntfy_${PV}_linux_* "${S}" || die
}

src_compile() { :; }

src_install() {
	dobin ntfy

	# Install systemd services from the archive
	systemd_dounit server/ntfy.service
	systemd_dounit client/ntfy-client.service

	# Install OpenRC init script
	newinitd "${FILESDIR}/ntfy.initd" ntfy
	newconfd "${FILESDIR}/ntfy.confd" ntfy

	# Install default config files as examples
	insinto /etc/ntfy
	newins server/server.yml server.yml.example
	newins client/client.yml client.yml.example

	# Create required directories
	keepdir /etc/ntfy
	keepdir /var/cache/ntfy
	keepdir /var/lib/ntfy

	# Set ownership
	fowners ntfy:ntfy /etc/ntfy
	fowners ntfy:ntfy /var/cache/ntfy
	fowners ntfy:ntfy /var/lib/ntfy

	# Install documentation
	dodoc README.md LICENSE
}

pkg_postinst() {
	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "Configuration files are installed as examples in /etc/ntfy/"
		elog "  cp /etc/ntfy/server.yml.example /etc/ntfy/server.yml"
		elog "  cp /etc/ntfy/client.yml.example /etc/ntfy/client.yml"
		elog
		elog "To start the server:"
		elog "  rc-service ntfy start        (OpenRC)"
		elog "  systemctl start ntfy          (systemd)"
		elog
		elog "For more information: https://ntfy.sh/docs/"
	fi
}
