# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..13} )
inherit distutils-r1 systemd git-r3

DESCRIPTION="Privacy-respecting metasearch engine"
HOMEPAGE="https://docs.searxng.org/ https://github.com/searxng/searxng"

EGIT_REPO_URI="https://github.com/searxng/searxng.git"

# git-r3 extracts to ${WORKDIR}/${P} by default
S="${WORKDIR}/${P}"

LICENSE="AGPL-3"
SLOT="0"

RESTRICT="test"

IUSE="redis limiter +plugins proxy tor test"

# Core dependencies from requirements.txt / pyproject.toml
RDEPEND="
	acct-user/searxng
	acct-group/searxng
	dev-python/babel[${PYTHON_USEDEP}]
	dev-python/certifi[${PYTHON_USEDEP}]
	dev-python/flask[${PYTHON_USEDEP}]
	dev-python/flask-babel[${PYTHON_USEDEP}]
	dev-python/jinja2[${PYTHON_USEDEP}]
	dev-python/lxml[${PYTHON_USEDEP}]
	dev-python/msgspec[${PYTHON_USEDEP}]
	dev-python/pygments[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	dev-python/python-dateutil[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/requests-oauthlib[${PYTHON_USEDEP}]
	dev-python/httpx[${PYTHON_USEDEP}]
	dev-python/httpx-socks[${PYTHON_USEDEP}]
	dev-python/werkzeug[${PYTHON_USEDEP}]
	dev-python/uvloop[${PYTHON_USEDEP}]
	dev-python/validators[${PYTHON_USEDEP}]
	dev-python/regex[${PYTHON_USEDEP}]
	dev-python/markupsafe[${PYTHON_USEDEP}]
	dev-python/click[${PYTHON_USEDEP}]
	dev-python/itsdangerous[${PYTHON_USEDEP}]
	dev-python/valkey[${PYTHON_USEDEP}]
	dev-python/whitenoise[${PYTHON_USEDEP}]
	limiter? (
		dev-python/flask-limiter[${PYTHON_USEDEP}]
	)
	redis? (
		dev-python/redis[${PYTHON_USEDEP}]
	)
	proxy? (
		dev-python/pysocks[${PYTHON_USEDEP}]
	)
	tor? (
		net-vpn/tor
	)
"

BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
	test? (
		dev-python/pytest[${PYTHON_USEDEP}]
		dev-python/pytest-cov[${PYTHON_USEDEP}]
	)
"

PDEPEND="
	www-servers/uwsgi[${PYTHON_USEDEP},python]
"

src_prepare() {
	distutils-r1_src_prepare

	sed -i '1s|^#!/usr/bin/env python3|#!/usr/bin/python3|' \
		utils/searxng.sh || die

	# Create minimal settings for build time - setup.py reads brand.* URLs
	mkdir -p "${S}/.build-settings" || die
	cat > "${S}/.build-settings/settings.yml" <<'EOF' || die
brand:
  docs_url: https://docs.searxng.org/
  issue_url: https://github.com/searxng/searxng/issues
EOF
}

src_compile() {
	# SearXNG needs a settings file to build - create minimal one in sandbox
	mkdir -p "${T}/etc/searxng" || die
	cat > "${T}/etc/searxng/settings.yml" <<'EOF' || die
use_default_settings: true
brand:
  docs_url: https://docs.searxng.org/
  issue_url: https://github.com/searxng/searxng/issues
EOF

	# Disable /etc/searxng check and use our sandboxed settings
	export SEARXNG_DISABLE_ETC_SETTINGS=1
	export SEARXNG_SETTINGS_PATH="${T}/etc/searxng/settings.yml"
	distutils-r1_src_compile
}


python_install_all() {
	distutils-r1_python_install_all

	keepdir /usr/share/searxng

	# Static and templates are under searx/ subdirectory
	if [[ -d "${S}/searx/static" ]]; then
		cp -r "${S}/searx/static" "${ED}/usr/share/searxng/" || die
	else
		cp -r "${S}/static" "${ED}/usr/share/searxng/" || die
	fi

	if [[ -d "${S}/searx/templates" ]]; then
		cp -r "${S}/searx/templates" "${ED}/usr/share/searxng/" || die
	else
		cp -r "${S}/templates" "${ED}/usr/share/searxng/" || die
	fi

	dodoc AUTHORS.rst CHANGELOG.rst CONTRIBUTING.rst README.rst

	insinto /usr/share/searxng
	doins "${FILESDIR}/settings.yml"
	doins "${FILESDIR}/limiter.toml"

	keepdir /etc/searxng
	fowners searxng:searxng /etc/searxng
	fperms 750 /etc/searxng

	keepdir /var/lib/searxng
	fowners searxng:searxng /var/lib/searxng
	fperms 750 /var/lib/searxng

	keepdir /var/log/searxng
	fowners searxng:searxng /var/log/searxng
	fperms 750 /var/log/searxng

	newinitd "${FILESDIR}/searxng.initd" searxng
	newconfd "${FILESDIR}/searxng.confd" searxng

	systemd_dounit "${FILESDIR}/searxng.service"
}

pkg_postinst() {
	if [[ ! -f /etc/searxng/settings.yml ]]; then
		einfo "Creating default SearXNG configuration..."

		local secret_key=$(openssl rand -hex 32 2>/dev/null || head -c 64 /dev/urandom | xxd -p | head -c 64)

		sed \
			-e "s/{{SECRET_KEY}}/${secret_key}/g" \
			-e "s@{{STATIC_PATH}}@/usr/share/searxng/static@g" \
			-e "s@{{TEMPLATE_PATH}}@/usr/share/searxng/templates@g" \
			"${FILESDIR}/settings.yml" > /etc/searxng/settings.yml || die

		chown searxng:searxng /etc/searxng/settings.yml || die
		chmod 640 /etc/searxng/settings.yml || die

		einfo "Generated secret key in /etc/searxng/settings.yml"
		einfo "Please review and customize settings.yml before starting SearXNG"
	fi

	einfo ""
	einfo "SearXNG has been installed."
	einfo ""
	einfo "To configure:"
	einfo "  1. Edit /etc/searxng/settings.yml"
	einfo "  2. Enable and start the service:"
	einfo "       OpenRC: rc-update add searxng default && rc-service searxng start"
	einfo "       systemd: systemctl enable --now searxng"
	einfo ""
	einfo "SearXNG will listen on http://127.0.0.1:8888 by default"
	einfo "Configure your reverse proxy (nginx/apache) to forward to this port"
	einfo ""
	einfo "Documentation: https://docs.searxng.org/"
}
