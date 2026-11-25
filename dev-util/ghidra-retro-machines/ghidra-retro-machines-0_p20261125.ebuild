# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.2"
GRADLE_SLOT="9.7.0"

# Harvested from one online build's Gradle cache; see scripts/bump-ghidra.md
GRADLE_DEPS="
	org.yaml:snakeyaml:2.2:snakeyaml-2.2.jar
	org.yaml:snakeyaml:2.2:snakeyaml-2.2.pom
"

inherit gradle ghidra-extension

DESCRIPTION="Ghidra loaders for retro computers and consoles, driven by YAML descriptors"
HOMEPAGE="https://github.com/CBongo/ghidra-retro-machines"
# Upstream publishes no releases and no tags, so this pins main as of 2026-11-25.
SRC_URI="
	https://github.com/CBongo/ghidra-retro-machines/archive/1b69644854c6155aa86d4a494ea0830f3d8c7cc6.tar.gz -> ${P}.tar.gz
	${GRADLE_DEP_URIS}
"
S="${WORKDIR}/ghidra-retro-machines-1b69644854c6155aa86d4a494ea0830f3d8c7cc6"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

# Upstream applies net.ltgt.errorprone from the Gradle plugin portal. It is a
# build-time QA plugin and cannot resolve from the offline repository, so drop it.
PATCHES=(
	"${FILESDIR}/ghidra-retro-machines-0_p20261125-drop-errorprone.patch"
)
