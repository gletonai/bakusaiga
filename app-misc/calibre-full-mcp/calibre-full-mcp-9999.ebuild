# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..13} )

inherit distutils-r1 git-r3 systemd

DESCRIPTION="MCP server for full Calibre ebook library management via AI agents"
HOMEPAGE="https://github.com/FaceDeer/calibre_full_mcp_server"

EGIT_REPO_URI="https://github.com/FaceDeer/calibre_full_mcp_server.git"

LICENSE="MIT"
SLOT="0"
KEYWORDS=""

IUSE="+sse"

RDEPEND="
	acct-group/calibre
	acct-user/calibre
	app-text/calibre
	sse? ( net-libs/nodejs )
	$(python_gen_cond_dep '
		dev-python/mcp[${PYTHON_USEDEP}]
		dev-python/python-dateutil[${PYTHON_USEDEP}]
		dev-python/nltk[${PYTHON_USEDEP}]
	')
"
DEPEND="${RDEPEND}"
BDEPEND="
	$(python_gen_cond_dep '
		dev-python/hatchling[${PYTHON_USEDEP}]
	')
"

src_prepare() {
	distutils-r1_src_prepare
}

src_compile() {
	distutils-r1_src_compile
}

python_install_all() {
	distutils-r1_python_install_all

	insinto /etc/calibre-mcp
	newins "${FILESDIR}/calibre-mcp-config.example" config.json.example

	newinitd "${FILESDIR}/calibre-full-mcp.initd" calibre-full-mcp
	newconfd "${FILESDIR}/calibre-full-mcp.confd" calibre-full-mcp
	systemd_dounit "${FILESDIR}/calibre-full-mcp.service"
}

pkg_postinst() {
	einfo ""
	einfo "Calibre Full MCP Server installed."
	einfo ""
	einfo "Before starting:"
	einfo "  1. Prepare NLTK data as the calibre user:"
	einfo '     sudo -u calibre python3 -c "import nltk; nltk.download([\"punkt\",\"punkt_tab\"])"'
	einfo "  2. cp /etc/calibre-mcp/config.json.example /etc/calibre-mcp/config.json"
	einfo "     and edit to point at your calibre library path"
	einfo "  3. rc-update add calibre-full-mcp default && rc-service calibre-full-mcp start"
	einfo ""
	einfo "For claude-code integration, add to managed-settings.json:"
	einfo '  "mcpServers": { "calibre": { "command": "calibre-full-mcp", "args": ["--transport", "sse"] } }'
	einfo ""
}