# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi systemd

DESCRIPTION="Lightweight Python package to call 100+ LLM APIs in OpenAI format"
HOMEPAGE="
	https://github.com/BerriAI/litellm
	https://docs.litellm.ai
	https://pypi.org/project/litellm/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="anthropic proxy"

RDEPEND="
	acct-user/litellm
	acct-group/litellm
	$(python_gen_cond_dep '
		>=dev-python/aiohttp-3.10[${PYTHON_USEDEP}]
		>=dev-python/click-8[${PYTHON_USEDEP}]
		>=dev-python/fastuuid-0.13.0[${PYTHON_USEDEP}]
		>=dev-python/httpx-0.23[${PYTHON_USEDEP}]
		>=dev-python/importlib-metadata-6.8.0[${PYTHON_USEDEP}]
		>=dev-python/jinja2-3.1.2[${PYTHON_USEDEP}]
		>=dev-python/jsonschema-4.23[${PYTHON_USEDEP}]
		>=dev-python/openai-2.8.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.5[${PYTHON_USEDEP}]
		>=dev-python/python-dotenv-0.2.0[${PYTHON_USEDEP}]
		>=dev-python/tiktoken-0.7.0[${PYTHON_USEDEP}]
		sci-ml/tokenizers[${PYTHON_SINGLE_USEDEP}]
	')
	anthropic? (
		$(python_gen_cond_dep '
			>=dev-python/anthropic-0.40[${PYTHON_USEDEP}]
		')
	)
	proxy? (
		www-servers/gunicorn[${PYTHON_SINGLE_USEDEP}]
		$(python_gen_cond_dep '
			>=dev-python/fastapi-0.120.1[${PYTHON_USEDEP}]
			dev-python/uvicorn[${PYTHON_USEDEP}]
		')
	)
"
# Optional: cloud provider SDKs (litellm supports 100+ but these are optional)
# dev-python/boto3[${PYTHON_USEDEP}]  # AWS Bedrock
# dev-python/google-generativeai[${PYTHON_USEDEP}]  # Google Gemini
# dev-python/cohere[${PYTHON_USEDEP}]  # Cohere
BDEPEND="
	test? (
		$(python_gen_cond_dep '
			dev-python/pytest-asyncio[${PYTHON_USEDEP}]
		')
	)
"

distutils_enable_tests pytest

EPYTEST_DESELECT=(
	# Tests require network access and API keys
	"tests/"
)

python_install_all() {
	distutils-r1_python_install_all

	newinitd "${FILESDIR}/litellm.initd" litellm
	newconfd "${FILESDIR}/litellm.confd" litellm
	systemd_dounit "${FILESDIR}/litellm.service"

	insinto /etc/litellm
	newins "${FILESDIR}/config.yaml" config.yaml.example
	newins "${FILESDIR}/config-openai.yaml" config-openai.yaml.example
	if [[ ! -f "${EROOT}/etc/litellm/config.yaml" ]]; then
		newins "${FILESDIR}/config.yaml" config.yaml
		fowners litellm:litellm /etc/litellm/config.yaml
		fperms 640 /etc/litellm/config.yaml
	fi
}

pkg_preinst() {
	keepdir /var/lib/litellm
	fowners litellm:litellm /var/lib/litellm
	fperms 750 /var/lib/litellm

	keepdir /var/log/litellm
	fowners litellm:litellm /var/log/litellm
	fperms 750 /var/log/litellm
}

pkg_postinst() {
	if [[ ! -f /etc/litellm/config.yaml ]]; then
		einfo ""
		einfo "No LiteLLM configuration found. Copy from:"
		einfo "  cp /etc/litellm/config.yaml.example /etc/litellm/config.yaml"
		einfo "  Edit /etc/litellm/config.yaml to add your API backends."
		einfo ""
	fi

	einfo "LiteLLM proxy has been installed."
	einfo ""
	einfo "To start:"
	einfo "  OpenRC: rc-update add litellm default && rc-service litellm start"
	einfo "  systemd: systemctl enable --now litellm"
	einfo ""
	einfo "LiteLLM proxy will listen on http://0.0.0.0:4000"
	einfo ""
	einfo "To use with Claude Code, point ANTHROPIC_BASE_URL to:"
	einfo "  export ANTHROPIC_BASE_URL=http://127.0.0.1:4000"
}
