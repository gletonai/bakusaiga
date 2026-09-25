# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop multilib xdg

DESCRIPTION="Native system monitor and task manager (proprietary precompiled binary)"
HOMEPAGE="https://tmog.org/"
SRC_URI="https://tmog.org/rtm/downloads/TaskManagerOG-${PV}-linux-x86_64.tar.gz"
S="${WORKDIR}/TaskManagerOG-${PV}-linux-x86_64"

# Proprietary freeware by Plummers' Software LLC; binary-only, so this
# package is intentionally never submitted to the GURU overlay.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="-* ~amd64"

# Binary-only: do not rehost (no redistribution grant) or strip the blob.
RESTRICT="mirror strip"

IUSE="screensaver"

# The upstream binary hard-links libsystemd.so.0 (readelf shows it as a
# direct NEEDED entry), provided by the standalone sys-libs/libsystemd.
RDEPEND="
	dev-qt/qtbase:6
	dev-qt/qtsvg:6
	sys-libs/libsystemd
	screensaver? ( || ( x11-misc/xscreensaver mate-extra/mate-screensaver xfce-extra/xfce4-screensaver ) )
"

src_install() {
	dobin bin/tmog-task-manager

	# Upstream .desktop has a [Desktop Action Summon] block and the
	# reverse-DNS app-id that the metainfo links to, so install it verbatim.
	domenu share/applications/com.tmog.taskmanager.desktop

	insinto /usr/share/metainfo
	doins share/metainfo/com.tmog.taskmanager.metainfo.xml

	local size
	for size in 32x32 48x48 64x64 128x128 256x256 512x512; do
		insinto "/usr/share/icons/hicolor/${size}/apps"
		doins "share/icons/hicolor/${size}/apps/tmog-task-manager.png"
	done

	insinto /usr/share/pixmaps
	doins share/pixmaps/tmog-task-manager.png

	if use screensaver; then
		dobin bin/tmog-screensaver

		# Matches x11-misc/xscreensaver's --with-hackdir
		exeinto "/usr/$(get_libdir)/misc/xscreensaver"
		doexe libexec/xscreensaver/tmog-screensaver

		insinto /usr/share/xscreensaver/config
		doins share/xscreensaver/config/tmog-screensaver.xml

		insinto /usr/share/applications/screensavers
		doins share/applications/screensavers/tmog-screensaver.desktop

		# Hide it from the app launcher menu — it belongs to the screensaver
		# settings, not the launcher.
		sed -i '/^OnlyShowIn=/a NoDisplay=true' \
			"${ED}"/usr/share/applications/screensavers/tmog-screensaver.desktop || die
	fi

	dodoc share/doc/tmog/LICENSE.txt share/doc/tmog/THIRD_PARTY_NOTICES.md
}

pkg_postinst() {
	xdg_pkg_postinst

	if use screensaver; then
		einfo "TMOG screensaver installed. Enable it in xscreensaver-settings,"
		einfo "or in the MATE/XFCE screensaver preferences."
	fi
}
