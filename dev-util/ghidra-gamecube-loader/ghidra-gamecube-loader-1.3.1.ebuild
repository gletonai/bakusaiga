# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"
GRADLE_SLOT="9.7.0"

# Harvested from one online build's Gradle cache; see scripts/bump-ghidra.md
GRADLE_DEPS="
	org.lz4:lz4-java:1.5.1:lz4-java-1.5.1.jar
	org.lz4:lz4-java:1.5.1:lz4-java-1.5.1.pom
"

inherit gradle ghidra-extension

DESCRIPTION="Nintendo GameCube binary loader for Ghidra"
HOMEPAGE="https://github.com/Cuyler36/Ghidra-GameCube-Loader"
SRC_URI="
	https://github.com/Cuyler36/Ghidra-GameCube-Loader/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
	${GRADLE_DEP_URIS}
"
S="${WORKDIR}/Ghidra-GameCube-Loader-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

# archiveBaseName shells out to git, which a source archive cannot satisfy
PATCHES=( "${FILESDIR}/drop-git-rev-parse.patch" )
