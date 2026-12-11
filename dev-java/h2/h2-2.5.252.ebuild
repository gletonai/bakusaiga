# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Java SQL database, embedded and server modes"
HOMEPAGE="https://h2database.com/"
# The distfile is named as eclass/gradle.eclass renames Maven artifacts, so that
# dev-util/ghidra fetches these very bytes once and shares them from DISTDIR.
SRC_URI="https://repo1.maven.org/maven2/com/h2database/h2/${PV}/h2-${PV}.jar
	-> com.h2database-h2-${PV}.jar"

S="${WORKDIR}"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="~amd64"
RDEPEND="|| ( virtual/jre:* virtual/jdk:* )"

src_unpack() {
	# the distfile is the jar itself; unpacking it would extract the archive
	:
}

src_install() {
	insinto "/usr/share/h2"
	newins "${DISTDIR}/com.h2database-h2-${PV}.jar" "h2-${PV}.jar"
}
