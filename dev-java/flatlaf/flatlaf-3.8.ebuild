# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="FlatLaf, a modern flat look and feel for Java Swing"
HOMEPAGE="https://www.formdev.com/flatlaf/"
# The distfile is named as eclass/gradle.eclass renames Maven artifacts, so that
# dev-util/ghidra fetches these very bytes once and shares them from DISTDIR.
SRC_URI="https://repo1.maven.org/maven2/com/formdev/flatlaf/${PV}/flatlaf-${PV}.jar
	-> com.formdev-flatlaf-${PV}.jar"

S="${WORKDIR}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
RDEPEND="|| ( virtual/jre:* virtual/jdk:* )"

src_unpack() {
	# the distfile is the jar itself; unpacking it would extract the archive
	:
}

src_install() {
	insinto "/usr/share/flatlaf"
	newins "${DISTDIR}/com.formdev-flatlaf-${PV}.jar" "flatlaf-${PV}.jar"
}
