# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"
GRADLE_SLOT="9.7.0"

# Harvested from one online build's Gradle cache; see scripts/bump-ghidra.md
GRADLE_DEPS="
	org.yaml:snakeyaml:2.2:snakeyaml-2.2.jar
	org.yaml:snakeyaml:2.2:snakeyaml-2.2.pom
"

inherit gradle ghidra-extension

DESCRIPTION="Ghidra loaders for retro computers and consoles, driven by YAML machine descriptors"
HOMEPAGE="https://github.com/CBongo/ghidra-retro-machines"
# Upstream publishes no releases and no tags, so this pins main as of 2026-10-10.
SRC_URI="
	https://github.com/CBongo/ghidra-retro-machines/archive/06f6e2c41c95cad5dc754f59b8693d5eeffe8a09.tar.gz -> ${P}.tar.gz
	${GRADLE_DEP_URIS}
"
S="${WORKDIR}/ghidra-retro-machines-06f6e2c41c95cad5dc754f59b8693d5eeffe8a09"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
