# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"
GRADLE_SLOT="9.7.0"

# Harvested from one online build's Gradle cache; see scripts/bump-ghidra.md
GRADLE_DEPS="
	at.yawk.lz4:lz4-java:1.10.2:lz4-java-1.10.2.jar
	at.yawk.lz4:lz4-java:1.10.2:lz4-java-1.10.2.module
	at.yawk.lz4:lz4-java:1.10.2:lz4-java-1.10.2.pom
	com.github.luben:zstd-jni:1.5.7-1:zstd-jni-1.5.7-1.jar
	com.github.luben:zstd-jni:1.5.7-1:zstd-jni-1.5.7-1.pom
	commons-primitives:commons-primitives:1.0:commons-primitives-1.0.jar
	commons-primitives:commons-primitives:1.0:commons-primitives-1.0.pom
"

inherit gradle ghidra-extension

DESCRIPTION="Nintendo Switch file format loader for Ghidra"
HOMEPAGE="https://github.com/Adubbz/Ghidra-Switch-Loader"
# upstream tags releases as <version>-<commit>-Ghidra_<ghidra version>; this is
# 1.6.1-c600d05-Ghidra_12.1.2, which is not a valid Gentoo version
SRC_URI="
	https://github.com/Adubbz/Ghidra-Switch-Loader/archive/refs/tags/1.6.1-c600d05-Ghidra_12.1.2.tar.gz -> ${P}.tar.gz
	${GRADLE_DEP_URIS}
"
S="${WORKDIR}/Ghidra-Switch-Loader-1.6.1-c600d05-Ghidra_12.1.2"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64"

# archiveBaseName shells out to git, which a source archive cannot satisfy
PATCHES=( "${FILESDIR}/drop-git-rev-parse.patch" )
