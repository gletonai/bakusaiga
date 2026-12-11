# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Jython, a Python 2.7 implementation for the JVM (standalone distribution)"
HOMEPAGE="https://www.jython.org/"
# The distfile is named as eclass/gradle.eclass renames Maven artifacts, so that
# dev-util/ghidra fetches these very bytes once and shares them from DISTDIR
# rather than pulling a second copy under the plain upstream name.
SRC_URI="https://repo1.maven.org/maven2/org/python/${PN}-standalone/${PV}/${PN}-standalone-${PV}.jar
	-> org.python-${PN}-standalone-${PV}.jar"

S="${WORKDIR}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="|| ( virtual/jre:* virtual/jdk:* )"

src_unpack() {
	# the distfile is the jar itself; unpacking it would extract the archive
	:
}

src_install() {
	insinto "/usr/share/${PN}-standalone"
	newins "${DISTDIR}/org.python-${PN}-standalone-${PV}.jar" "${PN}-standalone-${PV}.jar"
}
