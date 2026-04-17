# Copyright 1999-2017 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=6

inherit user

MY_PN="${PN%-bin}"
MY_PN="${MY_PN//-/_}"

DESCRIPTION="Minecraft: Java Edition Multiplayer Server"
HOMEPAGE="https://minecraft.net/en-us/download/server"
SRC_URI="https://launcher.mojang.com/mc/game/1.12.2/server/886945bfb2b978778c3a0288fd7fab09d315b25f/server.jar"
RESTRICT="mirror"

LICENSE="Mojang"
SLOT="0"
KEYWORDS="amd64 arm x86"
#IUSE="tools"

RDEPEND=">=virtual/jre-1.6"

S="${WORKDIR}"

pkg_setup() {
	enewgroup minecraft || die "Minecraft group creation failed"
	enewuser minecraft -1 -1 "/opt/${PN%-bin}-${PV}" minecraft || die "Minecraft user creation failed"
}

src_unpack() {
	# Don't unpack the Jar file!
	:
}

src_install() {
	local p
	p="/opt/${PN%-bin}-${PV}"
	local v
	v="/var/games/${PN%-bin}-${PV}"

	dodir "${p}"
	dodir "${v}"
	
	insinto "${p}"
	newins "${DISTDIR}"/server.jar "${PN%-bin}.jar"
	insinto "${v}"
	doins "${FILESDIR}"/server.properties
	doins "${FILESDIR}"/eula.txt

	fowners -R minecraft:minecraft "${v}"

	echo "CONFIG_PROTECT=\"${EPREFIX}/${v}\"" > "${T}/90${PN%-bin}"

	newconfd "${FILESDIR}"/"${PN%-bin}".confd "${PN%-bin}"
	newinitd "${FILESDIR}"/"${PN%-bin}".initd "${PN%-bin}"
	sed -i "s|%BIN_DIR%|${p}|g" "${ED}"/etc/{init,conf}.d/"${PN%-bin}" || \
		die "Could not customise init script"
	sed -i "s|%WORK_DIR%|${v}|g" "${ED}"/etc/{init,conf}.d/"${PN%-bin}" || \
		die "Could not customise init script"

	doenvd "${T}/90${PN%-bin}" || die "Could not configure environment"
}
