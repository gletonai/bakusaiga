# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
inherit python-any-r1

DESCRIPTION="Open-source multi-channel AI assistant and agent gateway"
HOMEPAGE="https://openclaw.ai/ https://github.com/openclaw/openclaw"
SRC_URI="https://registry.npmjs.org/openclaw/-/openclaw-${PV}.tgz"
S="${WORKDIR}/package"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="network-sandbox test"

RDEPEND="
	|| (
		>=net-libs/nodejs-24.16.0:0/24[npm]
		>=net-libs/nodejs-26.1.0:0/26[npm]
	)
"

BDEPEND="
	${RDEPEND}
	${PYTHON_DEPS}
	dev-libs/libffi
	sys-devel/gcc
	virtual/pkgconfig
"

src_compile() {
	# OpenClaw ships pre-built JavaScript in dist/ but the package still
	# declares runtime dependencies on native npm packages (koffi, tree-sitter,
	# sqlite-vec, playwright-core, etc.).  npm is used here to resolve and
	# build those dependencies.  Network access is required and declared via
	# RESTRICT="network-sandbox".
	npm install \
		--omit=dev \
		--no-audit \
		--no-fund \
		--no-package-lock \
		|| die "npm install failed"
}

src_install() {
	# npm install already ran the postinstall lifecycle in src_compile, which
	# prunes stale dist files and removes the pending-lifecycle marker.  Keep
	# the guard absent in case it was recreated.
	rm -f .openclaw-lifecycle-pending || die

	insinto /opt/${PN}
	doins -r .

	fperms +x /opt/${PN}/openclaw.mjs

	# npm's .bin wrapper scripts must remain executable.
	if [[ -d node_modules/.bin ]]; then
		find "${ED}/opt/${PN}/node_modules/.bin" -type f -exec chmod 0755 {} + || die
	fi

	dosym -r /opt/${PN}/openclaw.mjs /usr/bin/openclaw

	einstalldocs
}
