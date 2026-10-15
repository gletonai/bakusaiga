# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
inherit python-any-r1

DESCRIPTION="Kimi Code CLI — Moonshot AI's command-line coding agent (built from source)"
HOMEPAGE="https://github.com/MoonshotAI/kimi-code"

# The monorepo is tagged with the npm package name.  PV matches the version
# segment after the @moonshot-ai/kimi-code@ prefix.
SRC_URI="https://github.com/MoonshotAI/kimi-code/archive/refs/tags/@moonshot-ai/kimi-code@${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/MoonshotAI-kimi-code-a3c66ba"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"

RDEPEND="
	>=net-libs/nodejs-24.15.0:0/24[npm]
"

BDEPEND="
	${RDEPEND}
	${PYTHON_DEPS}
	net-libs/nodejs[corepack(-)]
"

src_prepare() {
	default

	# Fetch workspace dependencies; that needs network, so build with
	# FEATURES="-network-sandbox" - there is no per-ebuild way to lift it.
	# Lifecycle scripts are disabled so pnpm does not touch git hooks or the
	# legacy Python CLI migration.
	# Corepack downloads the pnpm version declared in packageManager.
	npm_config_ignore-scripts=true corepack pnpm install \
		--frozen-lockfile \
		--prefer-offline \
		|| die "pnpm install failed"
}

src_compile() {
	# Build all workspace packages, then the CLI app.  The CLI build emits
	# dist/main.mjs plus dist-web/ and native/ assets.
	corepack pnpm run build:packages || die "package build failed"
	corepack pnpm --filter @moonshot-ai/kimi-code run build || die "CLI build failed"
}

src_install() {
	cd apps/kimi-code || die

	# The postinstall script is only relevant for global installs managed by
	# npm/pnpm directly; skip it in the Portage-managed tree.
	rm -f scripts/postinstall.mjs scripts/postinstall || die

	insinto /opt/${PN}
	doins -r dist dist-web native package.json README.md

	fperms +x /opt/${PN}/dist/main.mjs
	dosym -r /opt/${PN}/dist/main.mjs /usr/bin/kimi

	einstalldocs
}

pkg_postinst() {
	elog "Kimi Code CLI installed as /usr/bin/kimi."
	elog "Run 'kimi' in a project directory to start the agent."
}
