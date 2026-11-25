# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 systemd

DESCRIPTION="MCP server for full Calibre ebook library management via AI agents"
HOMEPAGE="https://github.com/FaceDeer/calibre_full_mcp_server"

# Upstream publishes no releases, so this is a pinned snapshot of the default
# branch; the 9999 live ebuild tracks it and stays unkeyworded.
COMMIT="f46192bf7f87ef34b36124877220e403fd452eeb"
SRC_URI="https://github.com/FaceDeer/calibre_full_mcp_server/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/calibre_full_mcp_server-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

IUSE="+sse"

RDEPEND="
	acct-group/calibre
	acct-user/calibre
	app-text/calibre
	sse? ( net-libs/nodejs )
	$(python_gen_cond_dep '
		<dev-python/mcp-2[${PYTHON_USEDEP}]
		dev-python/python-dateutil[${PYTHON_USEDEP}]
		dev-python/nltk[nltk_data_tokenizers,${PYTHON_USEDEP}]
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
	eapply "${FILESDIR}/calibre-full-mcp-9999-env-config.patch"

	# upstream installs a top-level "src" package, which shadows all
	# implicit-namespace "src" packages (perfetto's, during qtwebengine builds)
	mv src calibre_full_mcp || die
	sed -i \
		-e 's/"src\./"calibre_full_mcp./g' \
		-e 's/\["src"\]/["calibre_full_mcp"]/g' \
		pyproject.toml || die
}

python_install_all() {
	distutils-r1_python_install_all

	insinto /etc/calibre-mcp
	newins "${FILESDIR}/calibre-mcp-config.example" config.json.example

	newinitd "${FILESDIR}/calibre-full-mcp.initd" calibre-full-mcp
	newconfd "${FILESDIR}/calibre-full-mcp.confd" calibre-full-mcp
	systemd_dounit "${FILESDIR}/calibre-full-mcp.service"

	keepdir /var/log/calibre-mcp
	fowners calibre:calibre /var/log/calibre-mcp
}

pkg_postinst() {
	einfo ""
	einfo "Calibre Full MCP Server installed."
	einfo ""
	einfo "Before starting:"
	einfo "  1. cp /etc/calibre-mcp/config.json.example /etc/calibre-mcp/config.json"
	einfo "     and edit to point at your calibre library path"
	einfo "  2. rc-update add calibre-full-mcp default && rc-service calibre-full-mcp start"
	einfo ""
	einfo "For claude-code integration, add to managed-settings.json:"
	einfo '  "mcpServers": { "calibre": { "command": "calibre-full-mcp" } }'
	einfo ""
}
