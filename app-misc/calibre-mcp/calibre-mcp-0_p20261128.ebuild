# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Read-only MCP server for Calibre ebook libraries"
HOMEPAGE="https://github.com/gletonai/calibre-mcp"

# Upstream has not tagged a release yet, so this is a pinned snapshot of the
# default branch; the 9999 live ebuild tracks the branch itself.
COMMIT="24c685be967c120d3294de51fcfd4de1a5cd6501"
SRC_URI="https://github.com/gletonai/calibre-mcp/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/calibre-mcp-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	app-text/calibre
	app-text/poppler
	$(python_gen_cond_dep '
		<dev-python/mcp-2[${PYTHON_USEDEP}]
	')
"
BDEPEND="
	$(python_gen_cond_dep '
		dev-python/hatchling[${PYTHON_USEDEP}]
	')
"

# The test suite needs nothing beyond pytest: no Calibre, no calibredb.
distutils_enable_tests pytest

pkg_postinst() {
	einfo ""
	einfo "calibre-mcp is a stdio MCP server: nothing runs in the background,"
	einfo "and there is no daemon to enable or restart."
	einfo ""
	einfo "Point it at a library with --library or \$CALIBRE_MCP_LIBRARY, or"
	einfo "leave both unset to use the path Calibre itself has saved."
	einfo ""
	einfo "Register it with claude-code:"
	einfo '  claude mcp add -s user calibre-mcp -- calibre-mcp --library "/path/to/Calibre Library"'
	einfo ""
	einfo "Search is delegated to calibredb (app-text/calibre); PDF text needs"
	einfo "pdftotext (app-text/poppler). Both are installed as dependencies."
	einfo ""
}
