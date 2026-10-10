# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GHIDRA_EXT_PV="12.1.4"
# this extension ships its own buildExtension Zip task, which writes here rather than dist/
GHIDRA_EXT_DISTDIR="build/distributions"

inherit ghidra-extension

DESCRIPTION="Ghidra extension serving a program to MCP clients such as LLM agents"
HOMEPAGE="https://github.com/bethington/ghidra-mcp"
SRC_URI="https://github.com/bethington/ghidra-mcp/archive/refs/tags/v${PV}.tar.gz -> ghidra-mcp-${PV}.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
