# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="MCP bridge driving the GhidraMCP extension from MCP clients"
HOMEPAGE="https://github.com/bethington/ghidra-mcp"
# the bridge and the extension are built from one repository; naming the distfile explicitly
# lets both packages share a single download
SRC_URI="https://github.com/bethington/ghidra-mcp/archive/refs/tags/v${PV}.tar.gz -> ghidra-mcp-${PV}.tar.gz"
S="${WORKDIR}/ghidra-mcp-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/mcp-1.28.1[${PYTHON_USEDEP}]
	<dev-python/mcp-2[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2[${PYTHON_USEDEP}]
"

pkg_postinst() {
	elog "The bridge only speaks MCP: it drives a Ghidra instance running the GhidraMCP"
	elog "extension, which this overlay provides as dev-util/ghidra-mcp. The two are not"
	elog "package dependencies, because the bridge can drive an instance on another"
	elog "machine, so install that too if you want it local."
}
