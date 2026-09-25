# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson multilib

DESCRIPTION="systemd's libsystemd client library (standalone build for OpenRC)"
HOMEPAGE="https://systemd.io/"
MY_P="systemd-${PV}"
SRC_URI="https://github.com/systemd/systemd/archive/refs/tags/v${PV}.tar.gz -> ${MY_P}.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="LGPL-2.1+"
SLOT="0"
KEYWORDS="~amd64"

# Ships the same libsystemd.so.0 as sys-apps/systemd and
# sys-libs/elogind-libsystemd, so the three are mutually exclusive.
RDEPEND="
	!sys-apps/systemd
	!sys-libs/elogind-libsystemd
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-util/gperf
	sys-devel/gettext
	virtual/pkgconfig
"

src_configure() {
	local emesonargs=(
		--auto-features=disabled
		--localstatedir="${EPREFIX}/var"
		-Dmode=release
		-Dlibc=glibc

		# Disable every component except libsystemd (mirrors
		# sys-apps/systemd-utils).
		-Dadm-group=false
		-Danalyze=false
		-Dbacklight=false
		-Dbinfmt=false
		-Dcreate-log-dirs=false
		-Dcoredump=false
		-Ddns-over-tls=false
		-Denvironment-d=false
		-Dhibernate=false
		-Dhostnamed=false
		-Didn=false
		-Dima=false
		-Dinitrd=false
		-Dipe=false
		-Dfirstboot=false
		-Dldconfig=false
		-Dlocaled=false
		-Dlogind=false
		-Dmachined=false
		-Dmountfsd=false
		-Dnetworkd=false
		-Dnsresourced=false
		-Dnss-myhostname=false
		-Dnss-systemd=false
		-Doomd=false
		-Dportabled=false
		-Dpstore=false
		-Dquotacheck=false
		-Drandomseed=false
		-Dresolve=false
		-Drfkill=false
		-Dsmack=false
		-Dstoragetm=false
		-Dsysext=false
		-Dtimedated=false
		-Dtimesyncd=false
		-Dtpm=false
		-Durlify=false
		-Duserdb=false
		-Dutmp=false
		-Dvconsole=false
		-Dwheel-group=false
		-Dxdg-autostart=false

		-Dtests=false
		-Dman=false

		-Dbashcompletiondir=no
		-Ddbus-interfaces-dir=no
		-Drpmmacrosdir=no
		-Dshellprofiledir=no
		-Dsshconfdir=no
		-Dsshdconfdir=no
		-Dsshdprivsepdir=no
		-Dzshcompletiondir=no
	)
	meson_src_configure
}

src_compile() {
	meson_src_compile
}

src_install() {
	meson_install --no-rebuild --destdir "${D}"

	# Keep only the public libsystemd shared library and its symlink chain.
	local libdir="usr/$(get_libdir)"
	local keep="${WORKDIR}/keep"
	mkdir -p "${keep}" || die
	mv "${D}/${libdir}/libsystemd.so"* "${keep}/" || die

	rm -rf "${D:?}"/* || die

	dodir "/${libdir}"
	mv "${keep}/libsystemd.so"* "${D}/${libdir}/" || die

	# Ensure the unversioned .so symlink exists for link-time consumers.
	if [[ ! -e "${D}/${libdir}/libsystemd.so" ]]; then
		dosym libsystemd.so.0 "/usr/$(get_libdir)/libsystemd.so"
	fi
}
