# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 systemd

DESCRIPTION="Privacy-respecting metasearch engine"
HOMEPAGE="https://docs.searxng.org/ https://github.com/searxng/searxng"

MY_PN="searxng"
MY_PV="05cd77f71b466b7674658429d834a8db3b26811f"
SRC_URI="https://github.com/searxng/searxng/archive/${MY_PV}.tar.gz -> ${MY_PN}-${MY_PV}.gh.tar.gz"
S="${WORKDIR}/searxng-${MY_PV}"

LICENSE="AGPL-3+"
SLOT="0"
KEYWORDS="~amd64"

IUSE="redis limiter +plugins proxy tor test"
RESTRICT="test"

# SearXNG is a service; single-impl ensures it installs under
# the same Python as gunicorn and other runtime deps.
RDEPEND="
	acct-user/searxng
	acct-group/searxng
	tor? ( net-vpn/tor )
	$(python_gen_cond_dep '
		dev-python/babel[${PYTHON_USEDEP}]
		dev-python/certifi[${PYTHON_USEDEP}]
		dev-python/click[${PYTHON_USEDEP}]
		dev-python/cloudscraper[${PYTHON_USEDEP}]
		dev-python/flask[${PYTHON_USEDEP}]
		dev-python/flask-babel[${PYTHON_USEDEP}]
		dev-python/httpx[${PYTHON_USEDEP}]
		dev-python/httpx-socks[${PYTHON_USEDEP}]
		dev-python/itsdangerous[${PYTHON_USEDEP}]
		dev-python/jinja2[${PYTHON_USEDEP}]
		dev-python/lxml[${PYTHON_USEDEP}]
		dev-python/markupsafe[${PYTHON_USEDEP}]
		dev-python/markdown-it-py[${PYTHON_USEDEP}]
		dev-python/msgspec[${PYTHON_USEDEP}]
		dev-python/pygments[${PYTHON_USEDEP}]
		dev-python/python-dateutil[${PYTHON_USEDEP}]
		dev-python/pyyaml[${PYTHON_USEDEP}]
		dev-python/regex[${PYTHON_USEDEP}]
		dev-python/requests[${PYTHON_USEDEP}]
		dev-python/requests-oauthlib[${PYTHON_USEDEP}]
		dev-python/typer[${PYTHON_USEDEP}]
		dev-python/typing-extensions[${PYTHON_USEDEP}]
		dev-python/uvloop[${PYTHON_USEDEP}]
		dev-python/validators[${PYTHON_USEDEP}]
		dev-python/valkey[${PYTHON_USEDEP}]
		dev-python/werkzeug[${PYTHON_USEDEP}]
		dev-python/whitenoise[${PYTHON_USEDEP}]
		www-servers/gunicorn[${PYTHON_USEDEP}]
		limiter? (
			dev-python/flask-limiter[${PYTHON_USEDEP}]
		)
		redis? (
			dev-python/redis[${PYTHON_USEDEP}]
		)
		proxy? (
			dev-python/pysocks[${PYTHON_USEDEP}]
		)
	')
"

BDEPEND="
	dev-libs/openssl
	$(python_gen_cond_dep '
		dev-python/setuptools[${PYTHON_USEDEP}]
	')
	test? (
		$(python_gen_cond_dep '
			dev-python/pytest[${PYTHON_USEDEP}]
			dev-python/pytest-cov[${PYTHON_USEDEP}]
		')
	)
"

src_prepare() {
	distutils-r1_src_prepare

	sed -i '1s|^#!/usr/bin/env python3|#!/usr/bin/python3|' \
		utils/searxng.sh || die

	mkdir -p "${S}/.build-settings" || die
	printf 'brand:\n  docs_url: https://docs.searxng.org/\n  issue_url: https://github.com/searxng/searxng/issues\n' \
		> "${S}/.build-settings/settings.yml" || die
}

src_compile() {
	mkdir -p "${T}/etc/searxng" || die
	printf 'use_default_settings: true\nbrand:\n  docs_url: https://docs.searxng.org/\n  issue_url: https://github.com/searxng/searxng/issues\n' \
		> "${T}/etc/searxng/settings.yml" || die

	export SEARXNG_DISABLE_ETC_SETTINGS=1
	export SEARXNG_SETTINGS_PATH="${T}/etc/searxng/settings.yml"

	cd "${S}" || die

	# The version freeze step runs git commands to determine the version.
	# Since this snapshot is built from an archive, create a minimal git
	# history matching the upstream commit date.
	git init -q || die
	git config user.email "searxng@localhost" || die
	git config user.name "SearXNG" || die
	git add -A || die
	git commit -q -m "snapshot ${MY_PV}" --date="2026-09-02T14:52:59Z" || die

	"${EPYTHON}" -m searx.version freeze || die "Failed to freeze version"

	distutils-r1_src_compile
}

python_install_all() {
	distutils-r1_python_install_all

	keepdir /usr/share/searxng

	if [[ -d "${S}/searx/static" ]]; then
		insinto /usr/share/searxng
		doins -r "${S}/searx/static"
	else
		insinto /usr/share/searxng
		doins -r "${S}/static"
	fi

	if [[ -d "${S}/searx/templates" ]]; then
		insinto /usr/share/searxng
		doins -r "${S}/searx/templates"
	else
		insinto /usr/share/searxng
		doins -r "${S}/templates"
	fi

	local doc
	for doc in AUTHORS.rst CHANGELOG.rst CONTRIBUTING.rst README.rst; do
		[[ -f "${doc}" ]] && dodoc "${doc}"
	done

	insinto /usr/share/searxng
	doins "${FILESDIR}/limiter.toml"
	newins "${FILESDIR}/settings.yml" settings.yml.example

	if [[ ! -f "${EROOT}/etc/searxng/settings.yml" ]]; then
		insinto /etc/searxng
		newins "${FILESDIR}/settings.yml" settings.yml

		local secret_key=$(openssl rand -hex 32 2>/dev/null || head -c 64 /dev/urandom | xxd -p | head -c 64)
		sed -i "s/{{SECRET_KEY}}/${secret_key}/g" "${ED}/etc/searxng/settings.yml" || die
		sed -i "s@{{STATIC_PATH}}@/usr/share/searxng/static@g" "${ED}/etc/searxng/settings.yml" || die
		sed -i "s@{{TEMPLATE_PATH}}@/usr/share/searxng/templates@g" "${ED}/etc/searxng/settings.yml" || die

		fowners searxng:searxng /etc/searxng/settings.yml
		fperms 640 /etc/searxng/settings.yml
	fi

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

pkg_config() {
	if [[ -f /etc/searxng/settings.yml ]]; then
		local current_key=$(grep "^  secret_key:" /etc/searxng/settings.yml 2>/dev/null |
			grep -o '"[^"]*"' | tail -n 1 | tr -d '"')
		if [[ -z "${current_key}" || "${current_key}" == "{{SECRET_KEY}}" ]]; then
			local new_key=$(openssl rand -hex 32 2>/dev/null || head -c 64 /dev/urandom | xxd -p | head -c 64)
			sed -i "s/{{SECRET_KEY}}/${new_key}/g" /etc/searxng/settings.yml
			einfo "Generated new secret key"
		fi
	fi
}

pkg_postinst() {
	if [[ ! -f /etc/searxng/settings.yml ]]; then
		einfo ""
		einfo "No configuration found. Run: emerge --config =${PF}"
		einfo "Or manually copy from /usr/share/searxng/settings.yml.example"
		einfo ""
	fi

	einfo "SearXNG has been installed."
	einfo ""
	einfo "To start:"
	einfo "  OpenRC: rc-update add searxng default && rc-service searxng start"
	einfo "  systemd: systemctl enable --now searxng"
	einfo ""
	einfo "SearXNG will listen on http://127.0.0.1:8888"

	if [[ ${PV} == *9999 ]]; then
		einfo ""
		einfo "Note: the live 9999 ebuild tracks upstream master and may require"
		einfo "additional runtime dependencies not yet packaged in Gentoo."
		einfo "If startup fails, try the pinned snapshot version instead."
	fi
}
