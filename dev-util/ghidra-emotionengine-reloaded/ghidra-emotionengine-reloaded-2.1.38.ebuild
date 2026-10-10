# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"

inherit ghidra-extension

DESCRIPTION="Ghidra support for the PlayStation 2 Emotion Engine"
HOMEPAGE="https://github.com/chaoticgd/ghidra-emotionengine-reloaded"
SRC_URI="https://github.com/chaoticgd/ghidra-emotionengine-reloaded/archive/refs/tags/v2.1.38.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/ghidra-emotionengine-reloaded-2.1.38"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
