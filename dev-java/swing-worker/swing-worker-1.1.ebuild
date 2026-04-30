# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit java-pkg-2

DESCRIPTION="SwingWorker backport for Java 5 (org.jdesktop.swingworker)"
HOMEPAGE="https://mvnrepository.com/artifact/org.jdesktop/swing-worker"

# No upstream source tarball available; install binary JAR from Maven Central.
SRC_URI="https://repo1.maven.org/maven2/org/jdesktop/swing-worker/${PV}/swing-worker-${PV}.jar"

S="${WORKDIR}"

LICENSE="LGPL-2.1"
SLOT="1"
KEYWORDS="~amd64"

RDEPEND="
	>=virtual/jre-1.8:*
"

src_unpack() {
	cp "${DISTDIR}/swing-worker-${PV}.jar" "${S}/" || die
}

src_compile() {
	:
}

src_install() {
	java-pkg_newjar "swing-worker-${PV}.jar" "swing-worker.jar"
}
