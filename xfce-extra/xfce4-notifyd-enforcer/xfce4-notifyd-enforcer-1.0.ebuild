# Copyright 2020 Letonai Gáspár
# Distributed under the terms of the GNU General Public License v2

EAPI=7

DESCRIPTION="Prioritize xfce4-notifyd"

SLOT="0"

BDEPEND="xfce-extra/xfce4-notifyd"
RDEPEND="xfce-extra/xfce4-notifyd"

S="${WORKDIR}"

src_install() {
	dodir /usr/local/share/dbus-1/services
	dosym /usr/share/dbus-1/services/org.xfce.xfce4-notifyd.Notifications.service /usr/local/share/dbus-1/services/org.xfce.xfce4-notifyd.Notifications.service
}
